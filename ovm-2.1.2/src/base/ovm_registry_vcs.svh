/***************************************************************************
 SYNOPSYS CONFIDENTIAL -- This is an unpublished, proprietary work of
 Synopsys, Inc., and is fully protected under copyright and trade secret
 laws. You may not view, use, disclose, copy, or distribute this file or
 any information contained herein except pursuant to a valid written 
 license from Synopsys.
 ***************************************************************************/

//
//Vcs optimized version of ovm_registry.svh
//------------------------------------------ 
//   
`ifndef OVM_REGISTRY_VCS
`define OVM_REGISTRY_VCS
virtual class ovm_component_registry_vcs extends ovm_object_wrapper;

   local static ovm_component_registry_vcs me_shadow[string];

   static function ovm_component_registry_vcs _new_ovm_component_registry_vcs(chandle class_handle);

      _new_ovm_component_registry_vcs = $__vcs_new(class_handle);

   endfunction

   pure virtual function string get_type_name();

   static function string getTName(string Tname);
      return Tname;
   endfunction // getTName

   static function ovm_component_registry_vcs super_get(chandle class_handle, string Tname);
      string type_name, assoc_index;
      
      type_name = $__vcs_class_disname(class_handle); // gets the "display" name of the class
      assoc_index = {type_name, "::", Tname};
      
      if (me_shadow[assoc_index] == null) begin  
         ovm_factory f = ovm_factory::get();
         me_shadow[assoc_index] = _new_ovm_component_registry_vcs(class_handle);
         f.register(me_shadow[assoc_index]);
      end

      return me_shadow[assoc_index];
   endfunction

   static function ovm_component super_create(chandle user_class_handle, 
                                              chandle reg_class_handle, 
                                              string  Tname, string name, 
                                                      ovm_component parent, 
                                              string  contxt="");               
      ovm_object obj;                                                                
      ovm_factory f = ovm_factory::get();                                            
      if (contxt == "" && parent != null)                                            
        contxt = parent.get_full_name();                                             
      obj = f.create_component_by_type(super_get(reg_class_handle, Tname), contxt, name,parent);                                                       
      if (!$__vcs_cast_handle(super_create, obj, user_class_handle)) begin    
         string msg, tmp_str;                                  
         tmp_str = Tname; 
         msg = {"Factory did not return a component of type '", tmp_str ,             
                "'. A component of type '",obj == null ? "null" : obj.get_type_name(),     
                "' was returned instead. Name=",name," Parent=",                           
                parent==null?"null":parent.get_type_name()," contxt=",contxt};             
         ovm_report_fatal("FCTTYP", msg, OVM_NONE);                                   
      end                                                                            
   endfunction                                                                  
   
   static function string _get_full_path(ovm_component parent, string inst_path);
      if (parent != null) begin
         if (inst_path == "")
           inst_path = parent.get_full_name();
         else
           inst_path = {parent.get_full_name(),".",inst_path};
      end
   endfunction // _get_full_path
   
   static function void super_set_type_override_by_type (chandle class_handle, 
                                                         string Tname, 
                                                                ovm_object_wrapper override_type, 
                                                         bit    replace=1);
      factory.set_type_override_by_type(super_get(class_handle, Tname),override_type,replace); // can simplify
   endfunction // super_set_type_override
   
   static function void super_set_inst_override_by_type (chandle class_handle, 
                                                         string Tname, 
                                                                ovm_object_wrapper override_type, 
                                                         string inst_path, 
                                                         ovm_component parent=null);
      factory.set_inst_override_by_type(super_get(class_handle, Tname),override_type,_get_full_path(parent, inst_path));
   endfunction // super_set_inst_override

endclass // ovm_component_registry_vcs

class ovm_component_registry #(type T=ovm_component, string Tname="<unknown>") extends ovm_component_registry_vcs;

   typedef ovm_component_registry #(T,Tname) this_type;

   static string type_name = getTName(Tname);

   local static this_type me = this_type'(super_get($__vcs_class_handle(this_type), Tname));
   
   virtual function string get_type_name();
      return type_name;
   endfunction

   virtual function ovm_component create_component (string name,
                                                    ovm_component parent);   
      T obj;
      obj = new(name, parent);
      return obj;
   endfunction

   static function this_type get();
      $cast(get, super_get($__vcs_class_handle(this_type), Tname));
   endfunction 
   
   static function T create(string name, ovm_component parent, string contxt="");
      $cast(create, super_create($__vcs_class_handle(T), $__vcs_class_handle(this_type), Tname, name, parent, contxt));
   endfunction
   
   static function void set_type_override (ovm_object_wrapper override_type, bit replace=1);
      
      super_set_type_override_by_type($__vcs_class_handle(this_type),Tname, override_type, replace);
      
   endfunction

   static function void set_inst_override(ovm_object_wrapper override_type, string inst_path, ovm_component parent=null);
      
      super_set_inst_override_by_type($__vcs_class_handle(this_type), Tname, override_type, inst_path, parent);
      
   endfunction

endclass // ovm_component_registry


virtual class ovm_object_registry_vcs extends ovm_object_wrapper;

   local static ovm_object_registry_vcs me_shadow[string];

   static function ovm_object_registry_vcs _new_ovm_object_registry_vcs(chandle class_handle);
      _new_ovm_object_registry_vcs = $__vcs_new(class_handle);
   endfunction
   
   pure virtual function string get_type_name();

   static function string getTName(string Tname);
      return Tname;
   endfunction // getTName
   
   static function ovm_object_registry_vcs super_get(chandle class_handle, string Tname);

      string type_name, assoc_index;

      type_name = $__vcs_class_disname(class_handle);
      assoc_index = {type_name, "::", Tname};
      
      if (me_shadow[assoc_index] == null) begin 
         ovm_factory f = ovm_factory::get();
         me_shadow[assoc_index] = _new_ovm_object_registry_vcs(class_handle);
         f.register(me_shadow[assoc_index]);
      end
      
      return me_shadow[assoc_index];
   endfunction

   static function ovm_object super_create(chandle user_class_handle,
                                           chandle reg_class_handle, 
                                           string  Tname, string name, 
                                                   ovm_object parent, 
                                           string  contxt="");               
      ovm_object obj;                                                                
      ovm_factory f = ovm_factory::get();                                            
      if (contxt == "" && parent != null)                                            
        contxt = parent.get_full_name();                                             
      obj = f.create_object_by_type(super_get(reg_class_handle, Tname), contxt, name);                                                       
      if (!$__vcs_cast_handle(super_create, obj, user_class_handle)) begin  
         string msg, tmp_str;
         tmp_str = Tname; 
         msg = {"Factory did not return a component of type '", tmp_str,             
                "'. A component of type '",obj == null ? "null" : obj.get_type_name(),     
                "' was returned instead. Name=",name," Parent=",                           
                parent==null?"null":parent.get_type_name()," contxt=",contxt};             
         ovm_report_fatal("FCTTYP", msg, OVM_NONE);                                   
      end                                                                            
   endfunction                                                                  

   static function string _get_full_path(ovm_component parent, string inst_path);
      if (parent != null) begin
         if (inst_path == "")
           inst_path = parent.get_full_name();
         else
           inst_path = {parent.get_full_name(),".",inst_path};
      end
   endfunction

   static function void super_set_type_override_by_type (chandle class_handle, 
                                                         string Tname, 
                                                                ovm_object_wrapper override_type, 
                                                         bit    replace=1);
      factory.set_type_override_by_type(super_get(class_handle, Tname),override_type,replace); 
   endfunction // super_set_type_override
   
   static function void super_set_inst_override_by_type (chandle class_handle, 
                                                         string Tname, 
                                                                ovm_object_wrapper override_type, 
                                                         string inst_path, 
                                                         ovm_component parent=null);
      factory.set_inst_override_by_type(super_get(class_handle, Tname),override_type,_get_full_path(parent, inst_path));
   endfunction // super_set_inst_override
   
endclass // ovm_object_registry_vcs


class ovm_object_registry #(type T=ovm_object, string Tname="<unknown>") extends ovm_object_registry_vcs;
   
   typedef ovm_object_registry #(T,Tname) this_type;

   static string  type_name = getTName(Tname);

   local static this_type me = this_type'(super_get($__vcs_class_handle(this_type), Tname));
   
   virtual function string get_type_name();
      return type_name;
   endfunction

   virtual function ovm_object create_object(string name="");
      T obj;
      obj = new();
      if (name!="")
        obj.set_name(name);
      return obj;
   endfunction // create_object
   
   static function this_type get();
      $cast(get, super_get($__vcs_class_handle(this_type), Tname));
   endfunction 
   
   static function T create(string name="", ovm_component parent=null, string contxt="");
      $cast(create, super_create($__vcs_class_handle(T), $__vcs_class_handle(this_type), Tname, name, parent, contxt));
   endfunction // create
   
   static function void set_type_override (ovm_object_wrapper override_type, bit replace=1);
      
      super_set_type_override_by_type($__vcs_class_handle(this_type), Tname, override_type, replace);
      
   endfunction

   static function void set_inst_override(ovm_object_wrapper override_type, string inst_path, ovm_component parent=null);
      
      super_set_inst_override_by_type($__vcs_class_handle(this_type), Tname, override_type, inst_path, parent);
      
   endfunction

endclass // ovm_object_registry

`endif //  `ifndef OVM_REGISTRY_VCS

