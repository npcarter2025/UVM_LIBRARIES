class if_name_port_wrapper extends vmm_object;
   virtual if_name iport;

   function new(string name,virtual if_name iport);
     super.new(null, name);
     this.iport = iport;
   endfunction
endclass
