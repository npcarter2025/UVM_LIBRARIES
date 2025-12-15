#
#    Copyright (c) 2011 Synopsys
#
#    File:    help.tcl
#    Summary: This package extends the Synopsys help package,
#             adding routines that AEs and customers can use
#             to document their own packages and commands.
#
#    Commands supported by this file:
#
#      help
#      helpdoc
#      help::setPrompt
#      help::getPrompt
#      help::register      -- deprecated
#

package require Tcl 8.3
package require register
package require synUtils

package provide help 2.0

;# -----------------------------------------------------------
;# Public routines (documented)
;# -----------------------------------------------------------

;# Note: proc "help" is defined in files:
;#   DVE/Prod/NoGui/noGuiUcliLoad.tcl
;#   DVE/auxx/gui/dve/ucliLoadCci.tcl

proc helpdoc { args } {
    synopsys::helpdoc $args
}

;# -----------------------------------------------------------
;# Namespace help
;# -----------------------------------------------------------

namespace eval help {
    variable _Var
    variable _Help
    variable _ThirdParty ""    ;# list of pli third party commands.
    variable _substString {}

    variable _SectionNames { brief usage description examples register options }
    variable _OptionNames  { subst hidden noindent noheaders }

    variable _maxLength 0      ;# length of longest command name
    variable _prompt           ;# default prompt used by 'examples'
    set _prompt "cmd\% "

    ;#
    ;# _Help is an array of pages: the key to each page is a
    ;# comma separated name, eg, _Help("Root,help)"
    ;#
    ;# Pages can nest inside other pages. This is represented by
    ;# a hierarchical key, for example, the key "Root,Tcl,append"
    ;# points to the page "help Tcl append".
    ;#
    set _Help(Root) { brief {root} options {} }

    set _debug 0
}

;# -----------------------------------------------------------
;# Public routines (undocumented)
;# -----------------------------------------------------------

proc help::register { cmd infoR } {
    synopsys::helpdoc [list set $cmd register $infoR]
}

proc help::getPrompt {} {
    variable _prompt
    return $_prompt
}

proc help::setPrompt {setPrompt} {
    variable _prompt
    set _prompt $setPrompt
    return $_prompt
}

;# -----------------------------------------------------------
;# Private routines
;# -----------------------------------------------------------

namespace eval synopsys {}

;#--------------------------------------------------------------
;#
proc synopsys::help { args } {

    register::preExists "synopsys::help" [list $args]

    # Parse command and options
    eval help::_parseHelpOptions $args

    # Issue 'help' request
    set iclRtn [string trim [help::_issueHelpRequest]]

    register::postExists "synopsys::help" $iclRtn [list $args]

    return $iclRtn

} ;# synopsys::help

;#--------------------------------------------------------------
;#
proc synopsys::helpdoc { args } {

    register::preExists "synopsys::helpdoc" $args

    if { [llength $args] == 0 || [lindex $args 0] == "-help" } {
        return [help -full]
    }

    # Parse command and options
    help::_parseHelpdocOptions $args

    # Process helpdoc request
    set iclRtn [help::_issueHelpdocRequest]

    register::postExists "synopsys::helpdoc" $iclRtn $args

    return $iclRtn
} ;# synopsys::helpdoc

;#--------------------------------------------------------------
;#
proc help::_parseHelpOptions { args } {
    variable _Var
    variable _Help

    array unset _Var

    set type    "listing"
    set pattern ""

    set argerr 0
    set arglen [llength $args]

    for { set i 0 } { $i < $arglen } { incr i } {
        set arg [lindex $args $i]
        switch -glob -- $arg {
            -a* {
                if { [synUtils::matches "-apropos" $arg] } {
                    set type apropos
                } else { set argerr 1 }
            }
            -b* {
                if { [synUtils::matches "-brief" $arg] } {
                    set type brief
                } else { set argerr 1 }
            }
            -d* {
                if { [synUtils::matches "-description" $arg] } {
                    set type description
                } else { set argerr 1 }
            }
            -e* {
                if { [synUtils::matches "-examples" $arg] } {
                    set type examples
                } else { set argerr 1 }
            }
            -f* {
                if { [synUtils::matches "-full" $arg] } {
                    set type full
                } else { set argerr 1 }
            }
            -h* {
                if { [synUtils::matches "-help" $arg] } {
                    set type full
                } else { set argerr 1 }
            }
            -i* {
                if { [synUtils::matches "-info" $arg] } {
                    set type info
                } else { set argerr 1 }
            }
            -s* {
                if { [synUtils::matches "-short" $arg] } {
                    set type short
                } else { set argerr 1 }
            }
            -t* {
                if { [synUtils::matches "-text" $arg] } {
                    set type text
                } else { set argerr 1 }
            }
            -u* {
                if { [synUtils::matches "-usage" $arg] } {
                    set type usage
                } else { set argerr 1 }
            }
            -v* {
                if { [synUtils::matches "-verbose" $arg] } {
                    set type full
                } else { set argerr 1 }
            }
            -* { set argerr 1 }
            default {
                lappend pattern $arg
            }
        }
        if { $argerr } {
            error "bad option \"$arg\": enter 'help -full' for usage"
        }
    }

    set _Var(pattern)  $pattern
    set _Var(type)     $type

} ;# help::_parseHelpOptions

;#--------------------------------------------------------------
;# Build a list of matching keys.
;# Glob-style matching is supported, eg, "help s*" will
;# match all the commands that start with "s".
;#
proc help::_scanHelpDB { key matches children } {
    variable _Help
    upvar $matches ref_matches
    upvar $children ref_children

    set ref_matches 0
    set ref_children 0
    set keys {}

    set pattern [lindex [split $key ,] end]

    if { $pattern == "Root" } {
        ;# command was "help" with no arguments
        set ref_matches 1
        set ref_children [llength [array names _Help]]
        return "Root"
    }

    ;#
    ;# Scan alias list for names that match the help <pattern>
    ;#
    set commands {}
    foreach name [interp aliases {}] {
        if { [string match $pattern $name] } {
            ;# Get the command this alias points to.
            ;# Add to the list if not already there.
            set command [_findCommand $name]
            if { [lsearch -exact $commands $command] == -1 } {
                lappend commands $command
            }
        }
    }

    ;#
    ;# Scan the help database for matching names (at any level.)
    ;# This list will later be filtered to only include matches
    ;# at the correct hierarchical level.
    ;#
    foreach name [array names _Help] {
        set match 0
        set tail [lindex [split $name ,] end]
        if { [string match $pattern $tail] } {
            set match 1
        }
        if { !$match } {
            foreach cmd $commands {
                if { [string match $cmd $tail] } {
                    set match 1
                }
            }
        }
        if { $match } {
            incr ref_matches
            incr ref_children [llength [array names _Help "$key,*"]]
            lappend keys $name
        }
    }

    return $keys
} ;# help::_scanHelpDB

;#--------------------------------------------------------------
;#
proc help::_makeKey { pattern } {

    return [join [concat Root $pattern] ,]

} ;# help::_makeKey

;#--------------------------------------------------------------
;#
proc help::_issueHelpRequest { } {
    variable _Var
    variable _Help

    set type    $_Var(type)
    set pattern $_Var(pattern)

    if { $type == "apropos" } {
        return [_getAproposListing $pattern]
    }

    set key     [_makeKey $pattern]
    set keys    [_scanHelpDB $key matches children]

    if { $help::_debug } {
        puts "type     = $type"
        puts "pattern  = $pattern"
        puts "key      = $key"
        puts "matches  = $matches"
        puts "children = $children"
        puts "keys     = [_getCommaString $keys and 5]"
    }

    if { $matches == 0 } {
        return ""
    }

    if { $matches == 1 && $children == 0 } {
        if { $type == "listing" } {
            ;# "help <cmd>" defaults to "help <cmd> -info"
            set type info
        }

    } elseif { $matches > 1 && $type == "text" } {
        ;# "help <pattern> -text" ... use list format
        set type listing
    }

    if { $type == "listing" } {
        ;# display using list format ... one line per command
        set msg [_getBriefListing $matches $children $key]

    } else {
        ;# display verbose help for each matching command
        if { [llength $keys] == 1 } {
            set msg [_getHelpPage $keys $type]

        } else {
            ;# multiple matches
            set msg ""
            set rpattern [split $key ,]
            set depth_needed [llength $rpattern]
            foreach key $keys {
                set depth [llength [split $key ,]]
                if { $depth == $depth_needed &&
                    [_hiddenPage $key] == 0 &&
                    [_patternMatch $rpattern [split $key ,]] } {
                    append msg [_getHelpPage $key $type] "\n"
                }
            }
        }
    }
    return [string trim $msg]
} ;# help::_issueHelpRequest

;#--------------------------------------------------------------
;#
proc help::_hiddenPage { key } {
    variable _Help

    array unset page
    array set page $_Help($key)

    return [_hasPageOption hidden $page(options)]
} ;# help::_hiddenPage

;#--------------------------------------------------------------
;#
proc help::_getHelpPage { key type } {
    variable _Help

    if { $key == "Root" } {
        ;# "help -short|-text|-info|-full"
        append key "," "help"
    }

    ;# Get the sections for this page
    array unset page
    array set page $_Help($key)

    ;# handle registered callbacks here
    if { [info exists page(register)] } {
        set msg ""
        if { $type == "short" } {
            append msg [string trim [$page(register) text]]
        } else {
            append msg [_formatCommandName $key]
            append msg [string trim [$page(register) $type]]
        }
        return $msg
    }

    ;# The 'short' type is needed for unified DVE help
    if { $type == "short" } {
        set msg [_formatSection $key brief 0]
        return [string trim $msg]
    }

    ;# Check to see if just one section requested
    foreach t { brief usage description examples } {
        if { $t == $type } {
            if { [info exists page($type)] } {
                set msg [_formatSection $key $type]
            } else {
                set msg ""
            }
            return [string trimright $msg]
        }
    }

    ;#
    ;# Build a combined help page
    ;#

    set msg [_formatSection $key brief]\n
    if { $type == "text" } {
        return [string trimright $msg]
    }

    set header [expr [_hasPageOption noheaders $page(options)] == 0]

    if { [info exists page(usage)] } {
        if { $header } {
            append msg "Usage:\n"
        }
        append msg [_formatSection $key usage] "\n"
    }
    if { $type == "info" } {
        return [string trimright $msg]
    }

    if { [info exists page(description)] } {
        if { $header } {
            append msg "\nDescription:\n"
        }
        append msg [_formatSection $key description] "\n"
    }

    if { [info exists page(examples)] } {
        if { $header } {
            append msg "\nExamples:\n"
        }
        append msg [_formatSection $key examples] "\n"
    }

    return [string trimright $msg]
} ;# help::_getHelpPage

;#--------------------------------------------------------------
;#
proc help::_patternMatch { pattern names } {

    set len [llength $pattern]

    ;# verify that all names (except the last one) matches it's pattern
    for { set i 0 } { $i < $len - 1 } { incr i } {
        set ipattern [lindex $pattern $i]
        set iname    [lindex $names $i]
        if { ! [string match $ipattern $iname] } {
            return 0
        }
    }

    ;# for the last name, compare against it's alias
    set ptail [lindex $pattern end]
    set ntail [lindex $names end]
    set alias [_findAlias $ntail]

    if { [string match $ptail $alias] } {
        return 1
    }

    return 0
} ;# help::_patternMatch

;#--------------------------------------------------------------
;# Search all pages for text matching pattern
;#
proc help::_getAproposListing { pattern } {
    variable _Help

    set msg ""

    ;# for all pages ...
    foreach key [array names _Help] {
        if { [_hiddenPage $key] } {
            continue
        }
        ;# search the brief text for a match
        set text [_formatBrief $key]
        if { [string first $pattern $text] != -1 } {
            append msg $text "\n"
        }
    }

    ;# sort results
    set msg [join [lsort -dictionary [split $msg "\n"]] "\n"]

    return [string trim $msg]
} ;# help::_getAproposListing


;#--------------------------------------------------------------
;#
proc help::_getBriefListing { matches children key } {
    variable _Help

    set pattern [split $key ,]

    if { $matches == 1 } {
        ;# this is a package with sub-commands ... list those
        lappend pattern "*"

    }

    ;# Use depth_needed to speed up the search,
    ;# so we only run _patternMatch on keys that
    ;# have the same length as our pattern.
    ;#
    set depth_needed [llength $pattern]

    array set alias_map {}

    foreach name [array names _Help] {
        set depth [llength [split $name ,]]

        if { $depth == $depth_needed &&
            [_hiddenPage $name] == 0 &&
            [_patternMatch $pattern [split $name ,]] } {

            set ntail [lindex [split $name ,] end]
            set alias [_findAlias $ntail]

            set alias_map($alias) $name
        }
    }

    set msg ""

    foreach alias [lsort -dictionary [array names alias_map]] {
        set key $alias_map($alias)
        append msg [_formatBrief $key] "\n"
    }

    set msg [string trimright $msg]
    append msg [help::_thirdPartyHelpText]

    return [string trim $msg]
} ;# help::_getBriefListing

;#--------------------------------------------------------------
;# Help for pli user defined commands.
;#
proc help::_thirdPartyHelp { cmd } {
    variable _ThirdParty

    set action [lindex $cmd 0]
    set name   [lindex $cmd 1]

    if { $action == "proc" } {
        append _ThirdParty "$name "

    } elseif { $action == "rename" } {
        set var ""
        foreach w $_ThirdParty {
            if { $name != $w } {
                append var "$w "
            }
        }
        set _ThirdParty $var
    }
} ;# help::_thirdPartyHelp

;#--------------------------------------------------------------
;#
proc help::_thirdPartyHelpText { } {
    variable _ThirdParty

    set msg ""

    if { [string length $_ThirdParty] } {
        append msg "\n\nUser Defined Commands:\n"
        set cnt 0
        foreach w $_ThirdParty {
            if { $cnt > 70 } {
                set cnt 0
                append msg "\n"
            }
            append msg "$w, "
            set cnt [expr $cnt + [string length $w]]
        }
    }
    return [string trim $msg ", " ]
} ;# help::_thirdPartyHelpText

;#--------------------------------------------------------------
;#
proc help::_parseHelpdocOptions { args } {
    variable _Var

    array unset _Var

    ;# unpack args
    set args   [lindex $args 0]
    set args   [lindex $args 0]

    set arglen [llength $args]
    set cmd    [lindex $args 0]        ;# set, get, etc.

    if { $cmd != "names" } {
        ;# get the list of page names
        set _Var(names) [string trim [lindex $args 1]]

        if { $_Var(names) == "" } {
            error "missing arg \#2: use \"help helpdoc\" for documentation"
        }
    }

    switch -- $cmd {
        set {
            ;# helpdoc set <names> <page>
            ;# helpdoc set <names> <secname> <text>
            switch $arglen {
                3 {
                    set _Var(cmd)         "setpage"
                    set _Var(page)        [lindex $args 2]
                    _validatePageSections $_Var(page)
                }
                4 {
                    set _Var(cmd)         "setsec"
                    set _Var(secname)     [lindex $args 2]
                    set _Var(text)        [lindex $args 3]
                    _validateSectionName  $_Var(secname) $_Var(text)
                }
                default {
                    error "wrong \# args: should be helpdoc set {<name-list>} \[<secname>\] {<text>}"
                }
            }
        }
        get {
            ;# helpdoc get <name-list>
            ;# helpdoc get <name-list> <secname>
            switch $arglen {
                2 {
                    set _Var(cmd)         "getpage"
                }
                3 {
                    set _Var(cmd)         "getsec"
                    set _Var(secname)     [lindex $args 2]
                    _validateSectionName  $_Var(secname)
                }
                default {
                    error "wrong \# args: should be helpdoc get {<name-list>} \[<secname>\]"
                }
            }
        }
        append {
            ;# helpdoc append <name-list> <secname> <text>
            switch $arglen {
                4 {
                    set _Var(cmd)         "append"
                    set _Var(secname)     [lindex $args 2]
                    set _Var(text)        [lindex $args 3]
                    _validateSectionName  $_Var(secname) $_Var(text)
                }
                default {
                    error "wrong \# args: should be helpdoc append {<name-list>} <secname> {<text>}"
                }
            }
        }
        delete {
            ;# helpdoc delete <name-list>
            ;# helpdoc delete <name-list> <secname>
            switch $arglen {
                2 {
                    set _Var(cmd)         "delpage"
                }
                3 {
                    set _Var(cmd)         "delsec"
                    set _Var(secname)     [lindex $args 2]
                    _validateSectionName  $_Var(secname)
                }
                default {
                    error "wrong \# args: should be helpdoc delete {<name-list>} \[<secname>\]"
                }
            }
        }
        names {
            ;# helpdoc names
            switch $arglen {
                1 {
                    set _Var(cmd)         "names"
                    set _Var(names)       {dummy}
                }
                default {
                    error "wrong \# args: should be helpdoc names"
                }
            }
        }
        default {
            error "bad option \"$cmd\": must be set, get, append, delete or names"
        }
    }

    return {}
} ;# help::_parseHelpdocOptions

;#--------------------------------------------------------------
;#
proc help::_issueHelpdocRequest {} {
    variable _Var
    variable _Help
    variable _maxLength

    set key [_makeKey $_Var(names)]

    switch -- $_Var(cmd) {
        setpage {
            set _Help($key) $_Var(page)
            _validateHelpPage
        }
        setsec {
            _validateHelpPage
            array set page $_Help($key)
            set secname $_Var(secname)
            set page($secname) $_Var(text)
            set _Help($key) [array get page]
        }
        getpage {
            if { [info exists _Help($key)] } {
                return $_Help($key)
            }
            return {}
        }
        getsec {
            if { [info exists _Help($key)] } {
                array set page $_Help($key)
                set secname $_Var(secname)
                if { [info exist page($secname)] } {
                    return $page($secname)
                }
            }
            return {}
        }
        append {
            _validateHelpPage
            array set page $_Help($key)
            set secname $_Var(secname)
            if { $secname == "options" } {
                lappend page($secname) $_Var(text)
            } else {
                append page($secname) $_Var(text)
            }
            set _Help($key) [array get page]
        }
        delpage {
            if { [info exists _Help($key)] } {
                foreach subkey [array names _Help "$key,*"] {
                    array unset _Help $subkey
                }
                array unset _Help $key
            }
        }
        delsec {
            if { [info exists _Help($key)] } {
                array set page $_Help($key)
                set secname $_Var(secname)
                array unset page $secname
                set _Help($key) [array get page]
                _validateHelpPage
            }
        }
        names {
            set page_names {}
            foreach key [array names _Help "Root,*"] {
                ;# discard the "Root" prefix
                set tail [lrange [split $key ,] 1 end]
                lappend page_names $tail
            }
            return $page_names
        }
    }
    return {}
} ;# help::_issueHelpdocRequest

;#--------------------------------------------------------------
;# Make sure hier path to name exists (build if needed).
;# Record length of longest name found (for formatting).
;#
proc help::_validateHelpPage {} {
    variable _Var
    variable _Help
    variable _maxLength

    set names $_Var(names)

    set key Root
    foreach name $names {
        append key , $name

        ;# add the 'brief' and 'options' sections to all pages
        ;# so help doesn't have to check for their existence.

        if { ! [info exists _Help($key)] } {
            array unset page
            array set page { brief {} options {} }
            set _Help($key) [array get page]

        } else {
            array unset page
            array set page $_Help($key)
            if { ! [info exists page(brief)] } {
                set page(brief) {}
                set _Help($key) [array get page]
            }
            if { ! [info exists page(options)] } {
                set page(options) {}
                set _Help($key) [array get page]
            }
        }

        ;# record the length of the longest name

        set len [string length $name]
        if { $len > $_maxLength } {
            set _maxLength $len
        }
    }
} ;# help::_validateHelpPage

;#--------------------------------------------------------------
;#
proc help::_validateSectionName { name args } {
    variable _SectionNames
    variable _OptionNames

    if { [lsearch -exact $_SectionNames $name] < 0 } {
        set msg "$name must be one of "
        append msg [_getCommaString $_SectionNames "or"]
        error $msg
    }

    ;# if this is the "options" section, validate it's values
    if { $name == "options" } {
        if { [llength $args] == 1 } {
            set args [lindex $args 0]   ;# unwrap list
        }
        foreach option $args {
            if { [lsearch -exact $_OptionNames $option] < 0 } {
                set msg "bad option \"$option\": must be "
                append msg [_getCommaString $_OptionNames "or"]
                error $msg
            }
        }
    }
} ;# help::_validateSectionName

;#--------------------------------------------------------------
;# Create a string of comma separated names, eg,
;#   "set, get, append or delete"
;#
proc help::_getCommaString { alist prep { max 1000 } } {

    set alist [lsort $alist]

    if { [llength $alist] >= $max } {
        set msg [join [lrange $alist 0 $max] ", "]
        append msg ", ..."

    } else {
        set msg [join [lrange $alist 0 end-1] ", "]
        append msg " $prep " [lindex $alist end]
    }

    return [string trim $msg]
} ;# help::_getCommaString

;#--------------------------------------------------------------
;#
proc help::_validatePageSections { page } {
    array set ar $page
    foreach name [array names ar] {
        _validateSectionName $name $ar($name)
    }
} ;# help::_validatePageSections

;#--------------------------------------------------------------
;# Return alias if one exists, else the original cmd
;#
proc help::_findAlias { cmd } {
    foreach alias [interp aliases {}] {
        if [string match $cmd [interp alias {} $alias]] {
            return $alias
        }
    }
    return $cmd
} ;# help::_findAlias

;#--------------------------------------------------------------
;# Return command if one exists, else the original alias
;#
proc help::_findCommand { alias } {
    ;# follow alias trail to it's end definition
    while { 1 } {
        set value [interp alias {} $alias]
        if { $value == "" } {
            break
        } else {
            set alias [lindex $value 0]
        }
    }
    return $alias
} ;# help::_findCommand

;#--------------------------------------------------------------
;#
proc help::_hasPageOption { name options } {

    if { [llength $options] == 1 } {
        set options [lindex $options 0]   ;# unwrap list
    }
    return [expr [lsearch -exact $options $name] > -1]
} ;# help::_hasPageOption

;#--------------------------------------------------------------
;#
proc help::_formatBrief { key } {
    variable _Help

    array unset page
    array set page $_Help($key)

    set msg ""

    if { [info exists page(register)] } {
        append msg [_formatCommandName $key]
        append msg [string trim [$page(register) text]]

    } else {
        append msg [_formatSection $key brief]
    }

    return $msg
} ;# help::_formatBrief

;#--------------------------------------------------------------
;# Add the correct amount of trailing spaces to the cmd name
;# so text following it will line up.
;#
proc help::_formatCommandName { key } {
    variable _maxLength

    set cmd [lindex [split $key ,] end]
    set cmd [_findAlias $cmd]
    set blanks [expr $_maxLength - [string length $cmd]]
    for { set i -2 } { $i < $blanks } { incr i } {
        append cmd " "
    }
    return $cmd
} ;# help::_formatCommandName

;#--------------------------------------------------------------
;#
proc help::_runSubst { text } {
    variable _substString

    ;# Store section text where we can access it from root ::
    set _substString $text

    catch { uplevel \#0 { subst $help::_substString } } newtext

    return $newtext
} ;# help::_runSubst

;#--------------------------------------------------------------
;# Clean up help text so we get consistent indenting
;#
proc help::_formatSection { key sectype { command 1 } } {
    variable _Help

    array unset page
    array set page $_Help($key)

    if { [_hasPageOption subst $page(options)] } {
        ;# run subst command on section text
        set section [_runSubst $page($sectype)]
    } else {
        set section $page($sectype)
    }

    set text ""

    switch $sectype {
        brief {
            if { $command } {
                append text [_formatCommandName $key]
            }
            append text [string trim $section]
        }
        description -
        examples -
        usage {
            ;# Remove first new-line (if any)
            regsub {^\n} $section {} section

            if { [_hasPageOption noindent $page(options)] } {
                set text $section

            } else {
                ;# Adjust all lines to have the same indent level
                set indent "    "   ;# four space indent

                ;# Find the line with the smallest indent
                set len 100
                foreach ln [split $section "\n"] {
                    ;# Skip empty lines
                    if { [regexp {^\s*$} $ln] } {
                        continue
                    }
                    regexp {^(\s*)} $ln white
                    if { [string length $white] < $len } {
                        set len [string length $white]
                    }
                }

                ;# Now adjust all lines to have the same indent
                set from "^"
                for {set i 0} {$i < $len} {incr i} {
                    append from " "
                }
                regsub -all -lineanchor $from $section $indent text

                ;# remove trailing whitespace
                regsub -all -lineanchor { +$} $text {} text
            }
        }
    }

    return [string trimright $text]
} ;# help::_formatSection

;#--------------------------------------------------------------
;#
proc help::regression_test {} {

    ;# delete all pages so we have a known set to test
    foreach page [helpdoc names] {
        if { $page != "help" } {
            helpdoc delete $page
        }
    }

    ;# add our test pages
    array set pages {
        cars { miata explorer accord camry }
        cats { persian manx bengal cymric }
        countries { cuba canada peru france germany }
        sharks { tiger mako blue sand }
    }
    foreach page [array names pages] {
        helpdoc set $page "brief { Help for $page } usage { $page ... }"
        foreach subpage $pages($page) {
            helpdoc set "$page $subpage" "brief { Help for $subpage $page } usage { $subpage ... }"
        }
    }

    proc test: { args } {
        puts "Running: $args"
        catch { eval $args } msg
        puts $msg
    }

    test: help

    foreach line [split [help] "\n"] {
        set name [lindex $line 0]
        test: help $name
    }

    test: help me
    test: help -foo
    test: help cars -bar

    test: help -text
    test: help -info
    test: help -help
    test: help help

    test: help *
    test: help ca*
    test: help s* -info
    test: help cars
    test: help cars -info
    test: help miata
    test: help tiger -text
    test: help tiger -info

    test: help ca -apropos

    test: help cars accord
    test: help c* m*
    test: help c* m* -info

    test: help tiger
    test: helpdoc append {sharks tiger} usage { don't get bit }
    test: help tiger

    test: help blue
    test: helpdoc delete {sharks blue} usage
    test: help blue

    test: helpdoc delete cars
    test: help miata

    test: helpdoc set {cars miata} brief { I'm back }
    test: help miata

} ;# help::regression_test

;# -----------------------------------------------------------
;#  This routine is called by DVE to see if help is
;#  available for cmd.  Return "" if no match found.
;#
proc help::_findMatch { pattern } {

    if { [lsearch -glob $pattern "-*"] != -1 } {
        ;# use the help command to validate flags
        return [eval synopsys::help $pattern]

    } else {
        ;# scan DB to see if there's a match
        _scanHelpDB [_makeKey $pattern] matches children
        if { $matches } {
            return $matches
        }
        return ""
    }
} ;# help::_findMatch

;# -----------------------------------------------------------
;# Man/help for 'help' (page is hidden in listings)
;# -----------------------------------------------------------

proc help::_ucliFlag {} {
    if { [ucliGUI::guiActive] } {
        return "-ucli "
    }
    return ""
}

helpdoc set {help} {
    brief { Display command help }
    usage {
        help [help::_ucliFlag]\[<patterns>\] \[<option>\]
    }
    description {
        help              ;# one line description of each command
        help <cmd>        ;# usage information for <cmd>
        help <pattern>    ;# one line desc of cmds matching pattern
        help <cmd> <option>
          where <option> is one of:
            -text         ;# one line description for <cmd>
            -info         ;# short usage information for <cmd>
            -full         ;# full usage information with examples
            -apropos      ;# scan one-line descriptions for matching text

            -brief        ;# brief string for <cmd>
            -usage        ;# usage string for <cmd>
            -description  ;# description string for <cmd>
            -examples     ;# examples string for <cmd>
    }
    examples {
        % help [help::_ucliFlag]r*
        release                  Release a variable from the value assigned using 'force'
        restore                  Restore simulation state saved in a file
        run                      Advance the tool and stop
        ...

        % package require tcldoc
        % help [help::_ucliFlag]Tcl c*
        catch                    Evaluate script and trap exceptional returns
        cd                       Change working directory
        clock                    Obtain and manipulate time
        ...

        % package require tcldoc
        % help [help::_ucliFlag]stack -apropos
        stack                    Display thread information or move the call stack
        status                   Display the macro file stack
        uplevel                  Execute a script in a different stack frame
        ...
    }
    options { subst hidden }
}

;# -----------------------------------------------------------
;# Man/help for 'Tcl' (stub page)
;# -----------------------------------------------------------

helpdoc set {Tcl} {
    brief { Help for Tcl built-in commands }
    usage {
        Use "package require tcldoc" to load documentation for the
        Tcl built-in commands.

        Note: You can add "package require tcldoc" to the file
        ".synopsys_ucli_prefs.tcl" in the local or $HOME directory
        to automatically load Tcl documentation on every startup.
    }
}

;# -----------------------------------------------------------
;# Man/help for 'helpdoc'
;# -----------------------------------------------------------

helpdoc set {helpdoc} {
    brief { Modify or extend the ucli help pages }
    usage {
        helpdoc names                                 - Return a list of all page names
        helpdoc set    <page-hier> <page-doc>         - Set multiple page sections at once
        helpdoc set    <page-hier> <sec-name> <text>  - Set/replace a single section
        helpdoc get    <page-hier>                    - Get all sections from a page
        helpdoc get    <page-hier> <sec-name>         - Get one section
        helpdoc append <page-hier> <sec-name> <text>  - Append to an existing section
        helpdoc delete <page-hier>                    - Delete page and all pages under it
        helpdoc delete <page-hier> <sec-name>         - Delete one section of a page
    }
    description {
        ;# Help pages can be nested hierarchically:
        <page-hier> = { [parent-page-names] page-name }

        ;# A page consists of one or more sections of text:
        <page-doc> = {
            <sec-name> <text>
        }

        ;# Section names:
        <sec-name> = {
            brief        - a one-line description of the package or command
            usage        - short usage information for the command
            description  - full usage info for the package or command
            examples     - command examples
            options      - zero or more <options>
        }

        ;# Options control how the page is displayed:
        <options> = {
            subst        - run Tcl subst command on page text
            hidden       - page won't show up in brief listing
            noindent     - suppress formatting of the page text
            noheaders    - suppress section headers
        }
    }
    examples {
        ;#
        ;# Document the top-level scope command:
        ;#
        helpdoc set {scope} {
            brief { Get or change the current scope }
            usage {
                scope                  ;# get the current scope
                scope [nid]            ;# change the current scope
                    where <nid> is a nested identifier (hierarchical path name)
                scope [-active]        ;# change the current scope to the 'active' scope
                scope [-up [integer]]  ;# move up one or N levels
            }
            examples {
                cmd% scope           ;# obtain the current scope
                apex
                ...
            }
        }

        ;#
        ;# Add documention for command 'pwd' under the Tcl parent page:
        ;#
        helpdoc set {Tcl pwd} {
            brief { Return the absolute path of the current working directory }
            usage {
                pwd
            }
            description {
                Returns the absolute path name of the current working directory.
                Sometimes it is useful to change to a known directory when running some
                external command ...
            }
        }

        ;#
        ;# Hide the pwd help page:
        ;# (The page is still accessable though "help pwd"
        ;# but it's name won't appear in brief listings.)
        ;#
        helpdoc append {Tcl pwd} options hidden

        ;#
        ;# Delete all help pages:
        ;#
        foreach page_name [helpdoc names] {
            helpdoc delete $page_name
        }

        ;#
        ;# Create help for a new package
        ;#
        helpdoc set Partlist {
            brief { Commands to generate a partlist }
        }
        helpdoc set {Partlist listparts} {
            brief { Display parts list }
            usage {
                listparts [<filename>]  - display to screen or file
            }
        }
        helpdoc set {Partlist genparts} {
            brief { Generate parts list }
            usage {
                genparts
            }
        }

        cmd% help Partlist
        genparts                 Generate parts list
        listparts                Display parts list

        cmd% help listparts
        listparts                Display parts list
        Usage:
            listparts [<filename>]  - display to screen or file
    }
}
