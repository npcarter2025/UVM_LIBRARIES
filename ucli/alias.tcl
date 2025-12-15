#
#    Copyright (c) 2004 Synopsys...
#
#
#    File:    alias.tcl
#    Summary: Synopsys alias package
#             Routines associated with aliasing 'synopsys' commands
#             For example:
#                     synopsys::alias step synopsys::step
#
#    Enhancements needed:
#         - add ability to unalias
#         - show list of current aliases
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide alias 1.0

if { $::tcl_version >= 8.5 && [info commands alias] != "" } {
    ;# TCL8.5 has alias command in CCI, and 'alias' is used in CLE flow
    ;# when 'TAB' is pressed to try getting matched commands.
    ;# Updating synopsys::alias to support this feature
    rename alias _synopsys_cci_alias
    rename unalias _synopsys_cci_unalias
}

;#
;#  Extend the 'synopsys' package to support 'alias' and 'unalias'
;#
namespace eval synopsys {

    #
    #  Provide an alias command
    #   Allows the customer to assign their own cmd names,
    #   and display existing aliases.
    #   Example:
    #             synopsys::alias step synopsys::step
    #
    proc alias { {name ""} args } {
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "alias" ]
        if {$validState != "OK" } {
            return -code error $validState
        }
        if { [string equal "" $name] } {      ;# display all aliases
            if { [info commands _synopsys_cci_alias] != "" } {
                return [_synopsys_cci_alias]
            }

            set alist ""

            ;# find longest name, so columns line up
            set len 16
            foreach alias [interp aliases {}] {
                if { [string length $alias] > $len } {
                    set len [string length $alias]
                }
            }

            foreach alias [lsort [interp aliases {}]] {
                append alist [format "%-${len}s %s\n" $alias [interp alias {} $alias]]
            }
            return [string trim $alist]
        } elseif { [synUtils::matches "-help" $name] } {
            return [help synopsys::alias]
        } elseif { [ llength $args ] == 0 } { ;# display existing definition
            return [interp alias {} $name]
        } else {                              ;# create or update alias
            if { [info commands _synopsys_cci_alias] != "" } {
                _synopsys_cci_alias $name $args
            }
            return [eval [list interp alias {} $name {}] $args]
        }
    }

    #
    #  Provide an unalias command
    #
    proc unalias { args } {
        if { [llength $args] == 0 ||
            [synUtils::matches "-help" [lindex $args 0]] } {
            return [help synopsys::unalias]
        }
        ;# search for aliases that match the specified pattern(s)
        foreach pattern $args {
            foreach a [interp aliases {}] {
                if { [string match $pattern $a] } {
                    interp alias {} $a {}
                    if { [info commands _synopsys_cci_unalias] != "" } {
                        _synopsys_cci_unalias $a
                    }
                }
            }
        }
    }

}


;# -----------------------------------------------------------
;#  Alias namespace
;# -----------------------------------------------------------

namespace eval alias {

    # debug variables
    variable _aTrace 0
}

;# -----------------------------------------------------------
;#  Alias initialization routines
;# -----------------------------------------------------------
proc alias::_init { } {
}

namespace eval alias { _init }   ;# force initial settings


;# -----------------------------------------------------------
;#  Alias procedures
;# -----------------------------------------------------------

;#-------------------------------------------------------------------
;#  Man/help for 'alias'
;#-------------------------------------------------------------------

helpdoc set {synopsys::alias} {
    brief    [alias::_manAliasText]
    usage    [alias::_manAliasBase]
    examples [alias::_manAliasExamples]
    options  { subst }
}

;#  Callable from outside
;#  usage: alias::help_a [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc alias::help_a { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manAliasText ] }
        info { append msg [_manAliasInfo ] }
        full { append msg [_manAliasFull ] }
        examples { append msg [_manAliasExamples ] }
        default { append msg [_manAliasInfo] }
    }
    return $msg
}

proc alias::_manAliasText { } {
    return "Create an alias for a command"
}

;#
;#  Return the valid options for the command '-info'
;#
proc alias::_manAliasInfo { } {
    set msg "[_manAliasText]\n"
    append msg "usage: \n"
    append msg "[_manAliasBase]\n"
    return [string trim $msg]
}

proc alias::_manAliasBase { } {
    set    msg "    alias \[<name> \[<command>\]\]\n"
    append msg "        where <alias> is the new name\n"
    append msg "              <command> is the command string.\n"
    append msg "    use 'alias <name>' to display the current command.\n"
    append msg "    use 'alias' to display all aliases.\n"
    append msg "    use 'unalias <name>' to remove an alias.\n"
    return $msg
}


;#
;#  Full help for alias (help -full alias)
;#
proc alias::_manAliasFull {} {
    set msg "[_manAliasInfo]\n"
    append msg "\nExamples:\n"
    append msg "[_manAliasExamples]"
    return $msg
}


;#
;#  Alias examples
;#
proc alias::_manAliasExamples {} {
    set prompt [help::getPrompt]
    append msg "$prompt" "alias vtvshow show -variable -type -value\n"
    append msg "vtvshow\n"
    append msg "$prompt" "alias vtvshow\n"
    append msg "show -variable -type -value\n"
    append msg "$prompt" "vtvshow\n"
    append msg "result  {BASE {} integer} 0\n"
    append msg "acc  {BASE {} integer} 0\n"
    append msg "i  {BASE {} integer} 16\n"
    append msg "loops  {BASE {} integer} 0\n"
    return $msg
}


;#-------------------------------------------------------------------
;#  Man/help for 'unalias'
;#-------------------------------------------------------------------

helpdoc set {synopsys::unalias} {
    brief    [alias::_manUnaliasText]
    usage    [alias::_manUnaliasBase]
    options  { subst }
}

;#  Callable from outside
;#  usage: alias::help_u [full|info]
;#     where
;#       'text' gives one line description used by 'help'
;#       'info' gives short description
;#       'full' gives long  description
;#       'example' gives example usage
proc alias::help_u { {type text} } {
    set msg ""

    switch -glob -- $type {
        text { append msg  [_manUnaliasText ] }
        info { append msg [_manUnaliasInfo ] }
        full { append msg [_manUnaliasFull ] }
        examples { append msg [_manUnaliasExamples ] }
        default { append msg [_manUnaliasInfo] }
    }
    return $msg
}

proc alias::_manUnaliasText { } {
    return "Remove one or more aliases"
}

;#
;#  Return the valid options for the command '-info'
;#
proc alias::_manUnaliasInfo { } {
    set msg "[_manUnaliasText]\n"
    append msg "usage: \n"
    append msg "[_manUnaliasBase]\n"
    return [string trim $msg]
}

proc alias::_manUnaliasBase { } {
    set    msg "    unalias <pattern> \[<pattern> ...\]\n"
    return $msg
}

;#
;#  Full help for unalias (help -full unalias)
;#
proc alias::_manUnaliasFull {} {
    set msg "[_manUnaliasInfo]\n"
    append msg "[_manUnaliasExamples]"
    return $msg
}

;#
;#  Unalias examples
;#
proc alias::_manUnaliasExamples {} {
}
