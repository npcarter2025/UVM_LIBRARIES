/*********************************************************************
 * Copyright (c) 2010 Synopsys, Inc.                                 *
 *                                                                   *
 * This software and the associated documentation are confidential   *
 * and proprietary to Synopsys, Inc. Your use or disclosure of this  *
 * software is subject to the terms and conditions of a written      *
 * license agreement between you, or your company, and Synopsys,     *
 * Inc.                                                              *
 *********************************************************************/
#ifndef VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_PATH_MATCH_H
#define VGCOMMON_RVM_ROOT_SC_STD_LIB_SRC_VMM_PATH_MATCH_H

#include "vmm_object.h"
using namespace std;
typedef string VMM_PATH_COMPILED;
typedef string VMM_PATH_REGEXP;

/* declaration from vmm_str_dpi.c */
extern "C" int vmm_str_match(const char *str_to_match, const char *regex_str) ;

namespace VMMSC_STDLIB_SNPS
{

class vmm_path_match
{
   public:

      static VMM_PATH_COMPILED compile_path(vmm_object* scope = NULL, string name = "", string space="")
      {
         string path_str = "";
         if( (scope == NULL) && (name != ""))
         {
#ifdef VMM_REGEX_DEBUG
            VMM_WARNING("vmm_path_match:","vmm_object instance is null. Attempting to match absolute path");
#endif
            path_str = name;
         }
         else if ( (scope != NULL) && (name == "") )
         {
            path_str = scope->get_object_hiername();
         }
         else if( (scope != NULL) && (name != ""))
         {
            path_str = scope->get_object_hiername(NULL,space) + ":" + name;
         }
         else
         {
            VMM_WARNING("vmm_path_match:","Both vmm_object instance and string name are NULL, returning NULL results");
         }
         return path_str;
      }

      static VMM_PATH_REGEXP compile_pattern(string pattern)
      {
         string regex;
         bool regex_not_found = 1;
         bool first_char_regex = 0;

         // The input string is a match-pattern 
         if(pattern[0] == '@')
         {
            pattern = pattern.substr(1,pattern.length()-1);
            for(unsigned int i=0; i<pattern.length(); i++)
            {
               char one_char = pattern[i];
               if((pattern[0] == '.') ||
                     (pattern[0] == '*') ||
                     (pattern[0] == '?') ||
                     (pattern[0] == '%'))
               {
                  first_char_regex = 1;
               }

               if(one_char == '.')
               {
                  regex_not_found = 0;
                  regex += "[^:]";
               }
               else if(one_char == '*')
               {
                  regex_not_found = 0;
                  regex += "[^:]*";
               }
               else if(one_char == '?')
               {
                  regex_not_found = 0;
                  regex += "[^:]?";
               }
               else if(one_char == '%')
               {
                  regex_not_found = 0;
                  regex += "(([^:]+)?[:]+)*";
               }
               else if (one_char == '^')
               {
                  regex_not_found = 0;
                  regex +=  '\\';
                  regex += '^';
               }
               else if (one_char == '$')
               {
                  regex_not_found = 0;
                  regex +=  '\\';
                  regex += '$';
               }
               else if (one_char == '+')
               {
                  regex +=  '\\';
                  regex += '+';
                  regex_not_found = 0;
               }
               else if (one_char == '\\')
               {
                  regex_not_found = 0;
                  regex += '\\';
                  regex += '\\';
               }
               else if (one_char == '(')
                     {
                     regex_not_found = 0;
                     regex +=  '\\';
                     regex += '\(';
                     }
               else if (one_char == ')')
                     {
                     regex_not_found = 0;
                     regex +=  '\\';
                     regex += ')';
                     }
               else if (one_char == '[')
               {
                  regex_not_found = 0;
                  regex +=  '\\';
                  regex += '\[';
               }
               else if (one_char == ']')
               {
                  regex_not_found = 0;
                  regex +=  '\\';
                  regex += ']';
               }
               else
               {
                  regex += one_char;
               }

            }  // for loop pattern length
            if(regex_not_found || first_char_regex)
               regex = '^' + regex + '$';
            else
               regex += '$';
         } // if pattern @

         //
         // The input string is a POSIX regular expression
         //

         else if(pattern.length() > 2 && 
               pattern[0] == '/' && 
               pattern[pattern.length()-1] == '/')
         {
            regex = pattern.substr(1,pattern.length()-2);
         } 
         // The input string must be literal
         else
         {
            for (unsigned int i=0; i<pattern.length(); i++){
               char one_char = pattern[i];
               if (one_char == '.' ||
                     one_char == '*' ||
                     one_char == '?' ||
                     one_char == '+' ||
                     one_char == '^' ||
                     one_char == '$' ||
                     one_char == '\\' ||
                     one_char == '(' ||
                  one_char == ')' ||
                     one_char == '[' ||
                     one_char == ']') 
               {
                  regex +=  '\\';
                  regex += one_char;
               }
               regex += one_char;
            } //for
            regex += '$';
         }
         return regex;
      }

      static bool match(VMM_PATH_COMPILED name, VMM_PATH_REGEXP pattern)
      {
         bool status;
         status = vmm_str_match(name.c_str(),pattern.c_str()); 
         return status;
      }
};
}; //namespace
#endif
