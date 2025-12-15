set UTF_PATH "$env(VCS_HOME)/etc/unizfe/utf"

if { [file isdirectory $UTF_PATH] != 1 } {
    #make it work in dev builds as well.
    set UTF_PATH "$env(VCS_HOME)/radify-src/unizfe/utf"
}

source "$UTF_PATH/empty_vcs.tcl"
