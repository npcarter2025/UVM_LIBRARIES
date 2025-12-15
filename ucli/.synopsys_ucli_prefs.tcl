;#
;#   Default UCLI resource file
;#

synopsys::alias abort      synopsys::abort
synopsys::alias alias      synopsys::alias
synopsys::alias assertion  synopsys::assertion
synopsys::alias call       synopsys::call
synopsys::alias cbug       synopsys::cbug
synopsys::alias gdb        cbug::gdb
synopsys::alias change     synopsys::change
synopsys::alias config     synopsys::config
synopsys::alias do         synopsys::do
synopsys::alias drivers    synopsys::drivers
synopsys::alias dump       synopsys::dump
synopsys::alias fanin      synopsys::fanin
synopsys::alias finish     synopsys::finish
synopsys::alias force      synopsys::force
if {[info command find_forces] == ""} {
    synopsys::alias find_forces synopsys::find_forces
}
synopsys::alias get        synopsys::get
synopsys::alias tblog      synopsys::tblog
synopsys::alias msglog      synopsys::msglog
synopsys::alias halt       synopsys::halt
synopsys::alias listing    synopsys::listing
synopsys::alias loads      synopsys::loads
synopsys::alias memory     synopsys::memory
synopsys::alias initreg    synopsys::initreg
synopsys::alias next       synopsys::next
synopsys::alias onbreak    synopsys::onbreak
synopsys::alias onerror    synopsys::onerror
synopsys::alias onfail     synopsys::onfail
synopsys::alias pause      synopsys::pause
synopsys::alias release    synopsys::release
synopsys::alias restart    synopsys::restart
synopsys::alias restore    synopsys::restore
synopsys::alias resume     synopsys::resume
synopsys::alias run        synopsys::run
synopsys::alias save       synopsys::save
synopsys::alias scope      synopsys::scope
synopsys::alias senv       synopsys::env
synopsys::alias sexpr      synopsys::sexpr
synopsys::alias show       synopsys::show
synopsys::alias stack      synopsys::stack
synopsys::alias start      synopsys::start
synopsys::alias status     synopsys::status
synopsys::alias step       synopsys::step
synopsys::alias stop       synopsys::stop
synopsys::alias thread     synopsys::thread
synopsys::alias unalias    synopsys::unalias
synopsys::alias ace        synopsys::ace
synopsys::alias virtual    synopsys::virtual
synopsys::alias vbus       synopsys::virtual bus
synopsys::alias coverage   synopsys::coverage
synopsys::alias tcheck     synopsys::tcheck
synopsys::alias xprop      synopsys::xprop
synopsys::alias report_violations      synopsys::report_violations
synopsys::alias power      synopsys::power
synopsys::alias saif       synopsys::saif
synopsys::alias lp_show    synopsys::lp_show
synopsys::alias search     synopsys::search
synopsys::alias report_timing synopsys::report_timing
synopsys::alias dumplist   synopsys::dumplist
synopsys::alias writelist  synopsys::writelist
synopsys::alias checkpoint synopsys::checkpoint
synopsys::alias loaddl     synopsys::loaddl
synopsys::alias constraints synopsys::constraints
synopsys::alias cshow      synopsys::constraints show
synopsys::alias cdisable   synopsys::constraints disable
synopsys::alias cenable    synopsys::constraints enable
synopsys::alias cadd       synopsys::constraints add
synopsys::alias cdelete    synopsys::constraints delete
synopsys::alias cchange    synopsys::constraints change
synopsys::alias csave      synopsys::constraints savechange
synopsys::alias cdump      synopsys::constraints dumpdist
synopsys::alias cextract   synopsys::constraints extract
synopsys::alias ctimeout   synopsys::constraints settimeout
synopsys::alias cgettimeout   synopsys::constraints gettimeout
synopsys::alias start_verdi synopsys::start_verdi
synopsys::alias detach_sim synopsys::detach_sim
synopsys::alias dtl_load   synopsys::dtl_load

;#
;# Setting the "auto_noexec" variable tells tcl not to run unix
;# commands when it gets an unknown command.  You can still use
;# "exec <unix-cmd>" from the command prompt, or you can remove
;# this setting with your $HOME/.synopsys_ucli_prefs.tcl file.
;#
set auto_noexec 1

return ""
