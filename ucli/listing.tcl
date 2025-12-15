#
#    Copyright (c) 2004 Synopsys...
#
#    File:    listing.tcl
#
#    Author:  Leigh Brady

package require Tcl 8.3

package provide listing 1.0

;#
;#  Extend the 'synopsys' package to support 'listing'
;#
namespace eval synopsys {

    ;#
    ;# Syntax:
    ;#   listing [-nodisplay] [-active|-current] [<nlines>]
    ;#   listing [-nodisplay] [-up|-down] [<nlines>]
    ;#   listing [-nodisplay] [-file <name>] -line <lineno> [<nlines>]
    ;#
    proc listing { args } {
        variable ::listing::last
        variable ::listing::enabled
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "listing" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::listing]
        }

        set file [synEnv::getValue file]
        set line [synEnv::getValue line]

        if { $file == "" || $line == 0 } {
            if [string equal [synEnv::getValue scope] ""] {
                error "No tool running; use \"start <toolname> <cmd-line-args>\""
            }
        }

        set file $last(file)
        set line $last(line)
        set point $last(point)
        set nlines -1
        set up 0
        set down 0
        set current 0
        set active 0
        set set 0
        set needline 0
        set gotline 0

        set arglen [llength $args]

        for {set i 0} {$i < $arglen} {incr i} {
            set arg [lindex $args $i]

            if [synUtils::matches "-up" $arg] {
                set up 1

            } elseif [synUtils::matches "-down" $arg] {
                set down 1

            } elseif [synUtils::matches "-enable" $arg] {
                # internal use only
                set enabled 1
                return

            } elseif [synUtils::matches "-disable" $arg] {
                # internal use only
                set enabled 0
                return

            } elseif [synUtils::matches "-active" $arg] {
                set active 1

            } elseif [synUtils::matches "-current" $arg] {
                set current 1

            } elseif [synUtils::matches "-nodisplay" $arg] {
                set set 1

            } elseif [synUtils::matches "-line" $arg] {
                if { [incr i] >= $arglen } {
                    error "missing <lineno> arg"
                }
                set line [lindex $args $i]
                if { ! [regexp -- {^[1-9][0-9]*$} $line] } {
                    error "bad arg \"$line\"; <lineno> must be integer value"
                }
                set point -1
                set gotline 1

            } elseif [synUtils::matches "-file" $arg] {
                if { [incr i] >= $arglen } {
                    error "missing <file> arg"
                }
                set file [lindex $args $i]
                if { ! [file exists $file] } {
                    error "can't find file \"$file\""
                }
                set point -1
                set needline 1

            } elseif { $nlines == -1 && [regexp -- {^[1-9][0-9]*$} $arg] } {
                ;# nlines must be > 0
                set nlines $arg

            } else {
                error "bad arg \"$arg\"; [help synopsys::listing]"
            }
        }

        if { $active && $current } {
            error "bad args; use -active or -current, not both"
        }
        if { $up && $down } {
            error "bad args; use -up or -down, not both"
        }
        if { $needline && ! $gotline } {
            error "bad args; must use -line with -file option"
        }

        if { $nlines == -1 } {
            set nlines $last(nlines)
        }
        if { $current } {
            set file [synEnv::getValue file]
            set line [synEnv::getValue line]
            set point $line
        }
        if { $active } {
            set file [synEnv::getValue activeFile]
            set line [synEnv::getValue activeLine]
            set point $line
        }

        set topline 0
        if { $down } {
            set topline [::expr $line + $nlines]
            set line [::expr $line + ($nlines * 2) + 1]
        } elseif { $up } {
            set topline [::expr $line - ( $nlines * 3 ) - 2]
            set line [::expr $line - ( $nlines * 2 ) - 1]
            if { $line <= 0 } {
                set line [::expr $nlines - 1]
            }
        } else {
            set topline [::expr $line - $nlines - 1]
        }
        if { $topline <= 0 } {
            set topline 0
        }

        if { $file == "" || $line == 0 } {
            error "listing cmd is not enabled; please recompile with -debug_all"
        }

        # When -file option is not set
        if { !$needline } {
            # If in +learn+pli, add cap "lcb" to all module.
            # There will be "acc=lcb:*" in pli_learn.tab
            ucliCore::PLILearnCheck lcb ;
        }

        ;# puts "file $file, l $line, p $point, nl $nlines, tl $topline, s $set"

        set last(file) $file
        set last(line) $line
        set last(nlines) $nlines
        set last(point) $point

        if { $set } {
            return          ;# no display
        }

        return [listing::showLines $file $point $nlines $topline]
    }
}


;# -----------------------------------------------------------
;#  Listing namespace
;# -----------------------------------------------------------

namespace eval listing {

    # debug variables
    variable _lTrace 1

    variable lineCache

    set enabled 1
    variable last
    set last(line) 0
    set last(file) ""
    set last(nlines) 5
    set last(point) 0

    proc _init { } { }
    _init
}

;# -----------------------------------------------------------
;#  Listing procedures
;# -----------------------------------------------------------

proc listing::reset_last {name1 name2 op} {
    variable last
    variable ::synopsys::env
    set last(file) $env(file)
    set last(line) $env(line)
    set last(point) $env(line)
}
trace variable synopsys::env(line) w listing::reset_last

proc listing::save {} {
    variable last
    ;# Note: $last(file) can be empty (when -debug_all is not given)
    return "[list $last(file)] $last(line) $last(point) $last(nlines)"
}

proc listing::restore { file line point nlines } {
    variable last
    set last(file) $file
    set last(line) $line
    set last(point) $point
    set last(nlines) $nlines
    resetLineCache
}

proc listing::resetLineCache {} {
    variable lineCache
    array unset lineCache
}

proc listing::showLines { fileName lineNumber nlines {fromline -1}} {
    variable _lTrace
    variable lineCache

    ;# puts "file=$fileName, line=$lineNumber, nlines=$nlines from=$fromline"

    if { $fileName == "" || $fileName == "<protected>" || $lineNumber == 0 } { return }

    set filename [synUtils::resolveSourceFilename $fileName]

    ;# check to see if we previously loaded this line
    if { $nlines == 0 && [info exists lineCache($filename,$lineNumber)] } {
        return "$lineNumber : $lineCache($filename,$lineNumber)"
    }

    # verify that the file exists and is a file (not a directory)
    if { ! [ _verifyFileExists $filename ] } {
        error "$lineNumber : $fileName: file not found"
    }

    if { [catch { set ipf [open $filename "r" ] } result] } {
        error "Failed to open '$filename'; '$result'"
    }

    ;# check and handle Compressed File
    set org_trans [fconfigure $ipf -translation]
    fconfigure $ipf -translation binary
    if { [catch {read $ipf 2} data] == 0 && \
                [catch {binary scan $data  H4 val} result] == 0 && \
                $result == 1 && [expr 0x$val==0x1F8B] == 1} {
        close $ipf
        if { [catch {synUtils::sendTool2 _icl_compressedFileLine \
                    $filename $lineNumber $nlines $fromline} result] } {
            error $result
        }
        if {$nlines == 0} {
            set lineCache($filename,$lineNumber) $result
            return "$lineNumber : $result"
        }
        return $result
    }

    fconfigure $ipf -translation $org_trans
    seek $ipf 0

    set text ""

    if {$nlines == 0 || $nlines == -1} {
        set fromline [::expr $lineNumber - 1]
        set toline $lineNumber
    } else {
        append text "File: $filename\n"
        if { $fromline == -1 } {
            set fromline [_max_of 0 [::expr $lineNumber - [::expr $nlines+1]]]
        }
        set toline [::expr $fromline + ( $nlines * 2 ) + 1]
    }

    # read and discard until 'fromline' in the file
    for {set i 0} {$i < $fromline} {incr i } {
        if { [catch { gets $ipf }] } {
            catch { close $ipf }
            error "Internal: \[gets\] failed on '$filename' line '$i'"
        }
    }

    ;# check EOF here (instead of in above for loop)
    if [eof $ipf] {
        close $ipf
        return
    }
    if { $nlines == -1 } { set text "\n" }

    while { [gets $ipf line] >= 0 } {
        incr i

        if { $i == $lineNumber } {
            if { $nlines == 0 } {
                # output only the one line
                close $ipf
                set lineCache($filename,$lineNumber) $line
                return "$i : $line"
            } elseif { $nlines == -1 } {
                set lineCache($filename,$lineNumber) $line
                append text "$i : $line\n"
            } else {
                append text "$i:=>$line\n"
            }
        } elseif { $nlines == -1 } {
            append text "$i : $line\n"
        } else {
            append text "$i:  $line\n"
        }
        if { $nlines == -1 } {
            if { [regexp {.*;[ ]*$} $line] == 1} {
                close $ipf
                return $text
            }
            continue
        }

        if { $i >= $toline } {
            break
        }
    }

    close $ipf

    return $text
}

;#  -------------------------------------------------------
;#  -------------------------------------------------------
;#              Internal Private Routines
;#  -------------------------------------------------------
;#  -------------------------------------------------------

proc listing::_verifyFileExists { filename } {

    # does the file exist?
    if { ! [file exists $filename] } {
        return 0
    }

    # is the file a file (or directory)?
    if { ! [file isfile $filename] } {
        return 0
    }
    return 1
}


#  Verify that the file/line combination can be resolved
proc listing::_getFileLine {} {
    return [ concat $fileName $lineNumber ]
}


proc listing::_max_of { a b } {
    if { $a > $b } {
        return $a
    } else {
        return $b
    }
}


;#
;#  Display line about to be executed within the tool
;#   e.g. the active point of tool
;#
proc listing::showCurrentLocation { {useActive 1} } {
    variable ::listing::enabled
    if {$enabled==0} {
        return
    }

    if {$useActive} {
        # probably shouldn't use 'synopsys::env' directly but
        #  instead 'synEnv::getValue name'
        # get active file
        if [ info exists synopsys::env(activeFile) ]  {
            set file $synopsys::env(activeFile)
        } else { return }

        # get active line
        if [ info exists synopsys::env(activeLine) ]  {
            set line $synopsys::env(activeLine)
        } else { return }
    } else {
        set file [synEnv::getValue file]
        set line [synEnv::getValue line]
    }

    set nlines [synEnv::getValue linesCurrentLocation]
    if { $nlines=="" } { set nlines 0 }
    set srcloc [synUtils::resolveSourceFilename $file]

    set text [listing::showLines $srcloc $line $nlines]
    if {[string length $text]} { return "[file tail $srcloc], $text" }
    return
}


# Print out the current execution location (if listing is enabled).
proc listing::printCurrentLocation {} {
    if { [catch { set text [listing::showCurrentLocation] } err_msg ] } {
        puts $err_msg
    } else {
        if {[string length $text]} {
            puts "$text"
        }    
    }
}


;#-------------------------------------------------------------------
;#  Man/help for 'listing'
;#-------------------------------------------------------------------

helpdoc set {synopsys::listing} {
    brief { Display source text }
    usage {
        listing [-nodisplay] [-active|-current] [-up|-down] [<nlines>]
        listing [-nodisplay] [-file <fname>] -line <lineno> [<nlines>]
    }
    description {
        <nlines>
        Display N lines above and below the listing point.  This number is
        sticky, if supplied subsequent calls will use that value.  The default
        is 5 lines.

        -enable
        Enable listing commands and automatic listing by step command (default).

        -disable
        Disable listing commands, as well as automatic listing by step command.

        -active | -current
        Set the listing point to the "active" point (where the simulation
        has stoppped), or to the "current" point (where scope is set to)
        and display the text.  If "config followactivescope" is enabled,
        then -active is the same as -current.

        -up | -down
        Moves the listing point up or down a page (2 * <nlines>) and display it.

        -file <fname> -line <lineno>
        Moves the listing point to the specified file/line and displays it.
        The '-file <fname>' part is optional.

        -nodisplay
        Set the listing point or <nlines> value, but don't display any text.
    }
    examples {
        cmd% listing -nodisplay 10  # set nlines to 10
        cmd% scope addr4            # change to addr4 scope
        cmd% listing                # display addr4 source
        cmd% alias ld listing -down # create -down alias
        cmd% alias lu listing -up   # create -up alias
        cmd% ld                     # display lines below addr4 point
        cmd% run 10
        cmd% listing -active        # display where simulation stopped
        cmd% listing -current       # display addr4 point
    }
}
