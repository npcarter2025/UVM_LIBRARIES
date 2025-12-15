## \file
# reset proc unknown functionality

rename unknown {}
rename original_unknown unknown

foreach cmd $commandsList {
    rename "original_$cmd" $cmd
}
