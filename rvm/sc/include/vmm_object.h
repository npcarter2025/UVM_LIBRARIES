/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/

#ifndef VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_OBJECT_H
#define VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_OBJECT_H

#include <iostream>
#include <list>
#include <map>
#include <string>
#include "vmm_log.h"

using namespace std ;
namespace VMMSC_STDLIB_SNPS
{
/**
 * This enum is used to identify the type of this vmm_object extension
 */

typedef enum {
               VMM_UNKNOWN, 
               VMM_OBJECT,
               VMM_DATA,
               VMM_NOTIFY,
               VMM_XACTOR,
               VMM_SUBENV,
               VMM_ENV,
               VMM_CONSENSUS,
               VMM_TEST
             } type_e;

/**
 * This enum defines a namespace with the specified default object 
 * inclusion policy.
 */
typedef enum {
               IN_BY_DEFAULT,
               OUT_BY_DEFAULT
            } namespace_type_e;

/// Forward declaration of class vmm_object
class vmm_object;

typedef list<vmm_object*> vmm_object_list;

typedef list<vmm_object*>* vmm_object_list_p;

typedef map<string,namespace_type_e>* vmm_namespace_map_p;

typedef map<string,namespace_type_e> vmm_namespace_map;

typedef map<string,namespace_type_e>::iterator vmm_namespace_map_itr;

typedef map<string,string> vmm_string_map;

/**
 *********************************************************************
 *  @class  vmm_object
 *  @brief  Provides a common base class for all VMM related classes
 *  @details This class helps to provide parent/child relationships for
 *       class instances. Additionally it provides local, relative and
 *       absolute hierarchical naming.
 *
 **********************************************************************
 */

class vmm_object
{
public:

/**
 * Constructor
 * @param parent parent object
 * @param name  name of the object
 * @param disable_hier_insert bool variable to disable hierarchical names
 *
 */
   vmm_object(vmm_object* parent, string name="[Anonymous]", bool disable_hier_insert = 0);

/**
 * Static Member function to create namespace
 * @param name name of the namespace
 * @param typ type of the namespace
 *
 * Defines a namespace with specified default object inclusion policy
 * A namespace must be previously created using this method before it
 * can be used or referenced.  
 */
   static bool create_namespace(string name, namespace_type_e typ = OUT_BY_DEFAULT);

/**
 * Static Member function to get all namespaces created by create_namespace()
 * @param names pointer to string
 *
 */
   static void get_namespaces(string* names);   
/**
 * VMM1.1 Member function to specify parent object.
 * Not Implemented.
 */
   void       set_parent(vmm_object* parent);

/**
 * VMM1.1 Member function to specify parent object.
 * Not Implemented.
 */
   vmm_object* get_parent(type_e typ = VMM_OBJECT);

/**
 * VMM1.1 Member function to specify parent object.
 * Not Implemented.
 */
   type_e     get_type();

/**
 * VMM1.1 Member function to specify parent object.
 * Not Implemented.
 */
   string     get_hier_inst_name();

/**
 * Member function to check whether the given namespace existed or not
 * @param space name of the namespace
 * @return bool
 *
 */
   bool is_in_namespace(const string& space);

/**
 * Member function to set the object name
 * @param name name of the object
 * @param space namespace
 *
 * Set or replace the name of this object in the specified namespace. 
 * If no namespace is specified, the name of the object is replaced.
 */
   void set_object_name(const string& name, const string& space = "");

/**
 * Member function to set/replace the parent of this object
 * @param parent parent object
 *
 * Specify a new parent object to this object. Specifying a null parent
 * breaks any current parent/child relationship. An object may have only
 * one parent, but the identity of a parent can be changed.
 */
  virtual void set_parent_object(vmm_object* parent); 

/**
 * Member function which returns the parent of this object.
 * @param space namespace
 * @return returns the parent object
 *
 * Returns the parent object of the specified type, if any. 
 * Returns null if no parent is found. A root object has no parent.
 */
  vmm_object* get_parent_object(const string& space = "");

/**
 * Member function which returns the root object
 * @param space namespace
 * @return returns the root object
 *
 * Get the root parent of this object for the specified namespace
 */
  vmm_object* get_root_object(const string& space = "");

/**
 * Member function to get the total number of children for this object
 * @return returns no of children
 */
  int         get_num_children();

/**
 * Member function to get the nth child of this object
 * @param n number of the child
 * @return returns the child object
 *
 * Returns NULL if there is no child
 */
  vmm_object* get_nth_child(int n);

/**
 * Member function to check the parent object
 * @param obj child object
 * @param space namespace
 * @return bool
 *
 * Returns true if the specified object is child to this object
 */
  bool        is_parent_of(vmm_object* obj, const string& space = "");

/**
 * Member function to get the local name of this object
 * @param space namespace specified
 * @return name of the object
 *
 * Returns the local name of this object in the specified namespace. 
 * If no namespace is specified, returns the actual name of the object.
 */
  string      get_object_name(const string& space = "");

/**
 * Member function to get the full hierarchical name of this object
 * @param root root object
 * @param space namespace specified
 * @return hierarchical name
 *
 * Returns full hierarchical name of this object in the specified namespace,
 * relative to the specified rot object. If no root object is specified, 
 * returns the full hierarchical name of this object.
 */
  string      get_object_hiername(vmm_object* const root = NULL, const string& space = "");
  
/**
 * Find the named object relative to this object
 * @param name name of the child
 * @param space namespace
 *
 */
   vmm_object* find_child_by_name(string name, const string& space = "");

/**
 * @todo Finding the named object in the specified namespace is not implemented
 *
 */
   static vmm_object* find_object_by_name(const string& name, const string& space = "");

/**
 * Static Member function to get the total number of root objects in the specified namespace.
 * @param space namespace specified
 * @return number of roots
 */
   static int get_num_roots(const string& space =  "");

/**
 * Static Member function to get the nth root object in the specified namespace
 * @param n number of the root
 * @param space namespace specified
 * @return nth root object
 */
   static vmm_object* get_nth_root(int n, const string& space = "");
   
/**
 * Virtual Member function to display the image returned by vmm_object::type_e to the standard output
 * @param prefix prefix to the display image
 */
   virtual void       display(const string& prefix = "");
/**
 * Member function to create human-readable description of the content of this object
 * @param prefix prefix to the image
 * @return image string
 */
   string     psdisplay(const string& prefix = "");
 
/**
 * Virtual member function to clear cross-references to this object and its children
 */
   
   virtual void kill_object();
/**
 * Static member function to print the object hierarchy
 * @param root specified root object
 * @param verbose boolean value
 *
 */
   static void print_hierarchy(vmm_object* const root=NULL , bool verbose = 0);



/**
 * Virtual member function 
 * @param bool is_on
 * 
 * If the is_on argument is false, inhibit the implicit phasing for this object and all of its children objects.
 */
   virtual void implicit_phasing(bool is_on)
   {
      this->implicit_phasing_enabled = is_on;
   }  

/**
 * Virtual Member function which returns true if the implicit phasing is enabled for this object
 * @return  bool
 */
   virtual bool is_implicitly_phased()
   {
      return this->implicit_phasing_enabled;
   }

/// Destructor
   virtual ~vmm_object() { };

private:

/// This variable is used to store the name of the object
   string  nm;

/// This variable is used to store the type of the vmm_object
   type_e typ;
  
/// This member holds the parent class object
   vmm_object* parent;

/// This member holds the list of children to this class
   vmm_object_list children;

/// variable used by member functions
   int next_child; 
   
/// This member holds the list of objects that are existed in VMM environment
   static vmm_object_list_p registered_objects;

/// This is a static member that holds the list of roots in the VMM env
   static vmm_object_list_p roots;

/// This is a static member used by member functions of this class
   static int next_root;

/// This is a static member which represents a hash table(string, name space type)  
   static vmm_namespace_map_p namespace_type ;

/// This member represents hash table (string, string)
   vmm_string_map name_in_namespace;

/// This member is an iterator to vmm_namespace_map
   vmm_namespace_map_itr it_ns_map;

/// Boolean variable used by member functions
   bool implicit_phasing_enabled;

/// Boolean variable used by member functions
   bool disable_hier_insert;

/// static variable used by member functions
   static unsigned int children_thresh;

/// static variable used by member functions
   static unsigned int root_thresh;

/// static variable used by member functions
   static bool do_object_thresh_check; 

/**
 * Helper function for print_hierarchy(..) 
 */

   void print_tree(int level = 0, bool verbose = 0);
};

}; //namespace
#endif // VMM_OBJECT__SV
