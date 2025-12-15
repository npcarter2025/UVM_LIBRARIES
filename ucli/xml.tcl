#
# Copyright (c) 2003 Synopsys...
#
# File:    xml.tcl
# Summary: Synopsys synXml package
#          Routines associated with passing xml strings
#          For example:
#         synopsys::xml "xml_string"  // send an xml formated string to the tool
#
#    Author:  JHD

package require Tcl 8.3

package provide synXml 1.0

;#
;#  Extend the 'synopsys' package to support 'xml'
;#  Passes the entire command (verbatim) to the tool.
;#  Does not modify the tool's response.
;#
namespace eval synopsys {

    proc xml { args } {
        variable env
        # Check whether the command is even valid to run at this stage.
        set validState [ synUtils::validateCmdToRun "xml" ]
        if {$validState != "OK" } {
            return -code error $validState
        }

        if [synUtils::matches "-help" $args] {
            return [help synopsys::xml]
        }

        register::preExists "synopsys::xml" [list $args]

        # send ICL to tool and get tool response
        set iclRtn [ xml::_issueICL $args]

        register::postExists "synopsys::xml" $iclRtn [list $args]

        # return the output as is
        return $iclRtn
    }
}


;# -----------------------------------------------------------
;#  xml namespace
;# -----------------------------------------------------------

namespace eval xml {
    variable Var          ;# array containing args from cmd line
    variable _ICL

    # Fill ICL supported  -- match cmd options with ICL
    array set _ICL {  list    _icl_xml  }

    # debug variables
    variable _stTrace 0
}

;# -----------------------------------------------------------
;#  xml initialization routines
;# -----------------------------------------------------------

namespace eval xml {  }   ;# force initial settings


;#
;#  Issue the correct ICL command given the arguments specified
;#
proc xml::_issueICL args {
    variable _stTrace

    ;# puts "Inside xml::_issueICL.  args=|"
    ;# puts $args
    ;# puts "|\n"

    ;#      set cmd "synUtils::sendTool -active _icl_xml $args"
    ;#      if { [catch {synUtils::_evalHiddenCmd $cmd} rtn ] } {
    ;#          if {$_stTrace} {puts "Failed to execute hidden '$cmd'"}
    ;#          return -code error "Unable to change xml position"
    ;#      }

    set iclRtn [ synUtils::sendTool -active _icl_xml $args]
    return $iclRtn
}


#-----------------------------------------------------------------
#  Man/help for 'xml'
#-----------------------------------------------------------------

helpdoc set {synopsys::xml} {
    usage {
        cmd% synopsys::xml
        Help text for this command is intentionally blank.
    }
    options { hidden }
}
