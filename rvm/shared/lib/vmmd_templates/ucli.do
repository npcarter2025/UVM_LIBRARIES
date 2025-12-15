proc stepIn {} {
   set myfile [step]
   set file [senv file]
   set cmp 0
   set filelist "vmm.sv filelist"
   regexp {(.*)\/(.*)} $file matched sub1 sub2
   foreach item $filelist {
     set cmp [string compare $sub2 $item]
     if (!$cmp) {
       break
     }
      
   }
   while (1) {
      if (!$cmp) {
         set myfile [next]
         set file [senv file]
         set cmp 0
         regexp {(.*)\/(.*)} $file matched sub1 sub2
         foreach item $filelist {
           set cmp [string compare $sub2 $item]
           if (!$cmp) {
             break
           }
            
         }

      } else {
         puts "\n $myfile"
         break;
      }
   }
}

