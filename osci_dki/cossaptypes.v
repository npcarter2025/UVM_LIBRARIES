package COSSAP_TYPES is
  constant COSSAP_STRING_LENGTH : POSITIVE := 255 ;

  type COSSAP_BIT_VECTOR is array (NATURAL range <>) of BIT;
  subtype COSSAP_INTEGER32 is  INTEGER
                               range -2147483648 to 2147483647 ;

  subtype COSSAP_REAL32 is REAL
             range -16#0.7FFF_FF8#e+31 to 16#0.7FFF_FF8#e+31;

  subtype COSSAP_REAL64 is REAL
             range -16#0.7FFF_FF8#e+31 to 16#0.7FFF_FF8#e+31;

  subtype COSSAP_COMPLEX is REAL
             range -16#0.7FFF_FF8#e+31 to 16#0.7FFF_FF8#e+31;

  -- type STD_LOGIC is ('U', 'X', '0', '1', 'Z', 'W', 'L', 'H', '-' );
  type STD_LOGIC is ('U', 'X', '0', '1', 'Z', 'W', 'L', 'H', 'D' );

  type STD_LOGIC_VECTOR is array ( NATURAL range <>) of STD_LOGIC;

  type COSSAP_PARAMETER_STRING is array (POSITIVE range <>) of CHARACTER ;

  type COSSAP_STRING is array (POSITIVE range <>) of CHARACTER ;

   subtype COSSAP_PARAMETER_INTEGER is  INTEGER
                               range -2147483648 to 2147483647 ;

  subtype COSSAP_PARAMETER_REAL is REAL
            range -16#0.7FFF_FF8#e+31 to 16#0.7FFF_FF8#e+31;

  type COSSAP_EXIT_FLAG is ('T','F') ;

  type COSSAP_TIME_STATISTICS is ('T','F') ;

  type COSSAP_FILE_TYPE is ('i','e') ;

  type COSSAP_MODEL_ID is record
        INSID : COSSAP_INTEGER32 ;
        USRID : COSSAP_INTEGER32 ;
        LIBID : COSSAP_INTEGER32 ;
        MODID : COSSAP_INTEGER32 ;
   end record;

  type COSSAP_MODEL_ALIAS is array (POSITIVE range <>) of CHARACTER ;

  type COSSAP_INPUT_DATASET is record
         IDNAME : COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
         CHTTYP : COSSAP_INTEGER32 ;
         PLTFMT : COSSAP_INTEGER32 ;
         FILTYP : COSSAP_FILE_TYPE ;
         FILFORMAT: COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
         FILNAM : COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
    end record ;

  type COSSAP_OUTPUT_DATASET is record
         IDNAME : COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
         CHTTYP : COSSAP_INTEGER32 ;
         PLTFMT : COSSAP_INTEGER32 ;
         FILTYP : COSSAP_FILE_TYPE ;
         FILFORMAT: COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
         FILNAM : COSSAP_STRING ( 1 to COSSAP_STRING_LENGTH) ;
    end record ;

   subtype COSSAP_INPUT_SCHEDULE is INTEGER
         range -2147483648 to 2147483647 ;

   subtype COSSAP_OUTPUT_RATE is INTEGER
         range -2147483648 to 2147483647 ;

   subtype COSSAP_DSP_OUTPUT_RATE is INTEGER
         range -2147483648 to 2147483647 ;

   subtype COSSAP_DSP_INPUT_RATE is INTEGER
         range -2147483648 to 2147483647 ;

-- old type definition for exit mask's
   type COSSAP_EXIT_MASK_LIST is array ( POSITIVE range <>) of COSSAP_INTEGER32;

--  new type definition for exit mask's
   type COSSAP_SDS_EXITMASK is array ( POSITIVE range <>) of COSSAP_STRING (1 to COSSAP_STRING_LENGTH);

   function max (x,y : in COSSAP_PARAMETER_INTEGER) return COSSAP_PARAMETER_INTEGER;
   function min (x,y : in COSSAP_PARAMETER_INTEGER) return COSSAP_PARAMETER_INTEGER;

   function is_negative ( x: in INTEGER) return BOOLEAN;

   function CEXPR_I ( x: in COSSAP_STRING) return INTEGER;
   function CEXPR_R ( x: in COSSAP_STRING) return REAL;


end COSSAP_TYPES;

--   ***********************  PACKAGE BODY   ******************************

package body COSSAP_TYPES is

  function max(x,y: in COSSAP_PARAMETER_INTEGER) return COSSAP_PARAMETER_INTEGER
  is
       begin
                 if x < y then
                     return(y) ;
                 else
                     return(x) ;
                  end if ;
      end;

  function is_negative (x: in INTEGER) return BOOLEAN
   is
      begin
               if x < 0 then
                  return(TRUE);
                else
                  return(FALSE);
                end if;

       end;


end COSSAP_TYPES ;
