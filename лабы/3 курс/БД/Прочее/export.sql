--------------------------------------------------------
--  File created - суббота-марта-07-2026   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Type ADR_HOME_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_HOME_T" FORCE AS OBJECT
(
  product_type          VARCHAR2(8),                        /* product type */
  product_id            VARCHAR2(30),                         /* product id */
  instance_id           VARCHAR2(30),                        /* instance id */
  precedence            INTEGER,       /* precedence level of this adr home */
  adr_id                INTEGER,              /* hash value of the adr home */


-- **********************************************************************
-- Construct an ADR home object representing ADR home at a location
-- described by application specific naming
-- **********************************************************************

  CONSTRUCTOR FUNCTION adr_home_t
  (
    SELF IN OUT NOCOPY  adr_home_t,
    product_type        VARCHAR2,
    product_id          VARCHAR2,
    instance_id         VARCHAR2,
    precedence          INTEGER
  )
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ADR_HOME_T" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
374 1da
P9zZCTAoS//oIklLqMdGlhwD0V0wg2Pxmgwdf3TGEBkP98baUC06bSlrUA0x4rj2gIO2uSbn
nrzjyvm1dTME9njMdcYNyIsFXbchP7RmVjurjzpDgjQQNJ1Ali9I4Xz09v4M9m6whyMMS/zw
0oOrLxjm9ngEetXFh6bLmJQRHWH+cNigBahekEn6p9gGZ6/GR66skdV9wvXelWApJW4PBPT6
vzCZbMWRFyVCce8tjIvpfRJl7424fkW8bUt7b1PbDd+3juBZLazlqevLWZoyKrizXAfJzQXm
aWrvVielYuyOyj8nvlKvstHK92M+vc18gxx4hswyUu11mmg9LkWsYFIZyShSohWB+dRrXBpT
7JBGUtr4tu+7+K52WLUkyk4dyACiz5jeCFb+KJV0KsbCISRYWQpZw1nTbWWY542yXJ4NAxNM
3oiRblLLxkW0DtjQhqbUHeJf2Rj4MXijjHJQ

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_CORR_KEYS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_CORR_KEYS_T" FORCE AS
  VARRAY(10) OF adr_incident_corr_key_t;

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_CORR_KEY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_CORR_KEY_T" FORCE AS OBJECT
(
  name                  VARCHAR2(64),                /* correlation key name */
  value                 VARCHAR2(512),               /* correlation key value*/
  flags                 INTEGER                     /* correlation key flags */
);

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_ERR_ARGS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_ERR_ARGS_T" FORCE AS
  VARRAY(12) OF VARCHAR2(64);

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_FILES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_FILES_T" FORCE AS
  VARRAY(10) OF adr_incident_file_t;

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_FILE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_FILE_T" FORCE AS OBJECT
(
  dirpath               VARCHAR2(512),         /* directory path of the file */
  filename              VARCHAR2(64)                            /* file name */
);

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_INFO_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_INFO_T" FORCE AS OBJECT
(
  problem_key             VARCHAR2(64),       /* problem key of the incident */
  error_facility          VARCHAR2(10),                    /* error facility */
  error_number            INTEGER,                           /* error number */
  error_message           VARCHAR2(1024),                   /* error message */
  ecid                    VARCHAR2(64),              /* execution context id */
  signalling_component    VARCHAR2(64),              /* signalling component */
  signalling_subcomponent VARCHAR2(64),          /* signalling sub component */
  suspect_component       VARCHAR2(64),                 /* suspect component */
  suspect_subcomponent    VARCHAR2(64),             /* suspect sub component */
  error_args              adr_incident_err_args_t,        /* error arguments */
  correlation_keys        adr_incident_corr_keys_t,      /* correlation keys */
  files                   adr_incident_files_t  /* additional incident files */
);

/
--------------------------------------------------------
--  DDL for Type ADR_INCIDENT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_INCIDENT_T" AS OBJECT
(
  home                   adr_home_t,           /* adr home for this incident */
  id                     INTEGER,                             /* incident id */
  staged                 VARCHAR2(1),                  /* is staged incident */
  in_update              VARCHAR2(1),         /* is in the process of update */
  pending                adr_incident_info_t,            /* for internal use */


  -- **********************************************************************
  -- Gets the id of this incident
  -- **********************************************************************

  MEMBER FUNCTION get_id RETURN INTEGER,


  -- **********************************************************************
  -- Gets the path to the directory where incident diagnostic files reside
  -- Value is <ADR_HOME>/incident/incdir_<ID>
  -- **********************************************************************

  MEMBER FUNCTION get_incident_location RETURN VARCHAR2,


  -- **********************************************************************
  -- Writes diagnostics to the default incident file
  -- **********************************************************************

  MEMBER PROCEDURE dump_incident
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    data     IN VARCHAR2                    /* data to dump in incident file */
  ),


  -- **********************************************************************
  -- Writes RAW diagnostics to the default incident file
  -- **********************************************************************

  MEMBER PROCEDURE dump_incident_raw
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    data     IN RAW                     /* RAW data to dump in incident file */
  ),


  -- **********************************************************************
  -- Writes diagnostics to a specified incident file in the incident
  -- directory
  -- **********************************************************************

  MEMBER PROCEDURE dump_incfile
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    filename IN VARCHAR2,          /* additional incident file to be created */
    data     IN VARCHAR2                       /* data to dump in above file */
  ),


  -- **********************************************************************
  -- Writes raw diagnostic data to the specified incident file in the
  -- incident directory
  -- **********************************************************************

  MEMBER PROCEDURE dump_incfile_raw
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    filename IN VARCHAR2,          /* additional incident file to be created */
    data     IN RAW                        /* RAW data to dump in above file */
  ),


  -- **********************************************************************
  -- Adds correlation key to this incident
  -- **********************************************************************

  MEMBER PROCEDURE add_correlation_key
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    name     IN VARCHAR2,                            /* correlation key name */
    value    IN VARCHAR2,                           /* correlation key value */
    flags    IN INTEGER DEFAULT NULL                /* correlation key flags */
  ),


  -- **********************************************************************
  -- Registers a file with this incident.
  -- The file can be anywhere in ADR home.
  -- **********************************************************************

  MEMBER PROCEDURE register_file
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    dirpath  IN VARCHAR2,                      /* directory path of the file */
    filename IN VARCHAR2                                        /* file name */
  ),


  -- **********************************************************************
  -- Registers a file in incident directory with this incident
  -- **********************************************************************

  MEMBER PROCEDURE register_file
  (
    SELF     IN OUT NOCOPY adr_incident_t,
    filename IN VARCHAR2                                        /* file name */
  ),


  -- **********************************************************************
  -- Marks the beginning of post-create updates to this incident
  --  This should be used to add correlation keys, adding additional
  --  incident files and other incident metadata changes after
  --  the incident has already been created
  -- **********************************************************************

  MEMBER PROCEDURE begin_update(SELF IN OUT NOCOPY adr_incident_t),


  -- **********************************************************************
  -- Marks the end of post-create updates to this incident
  --  begin_update and end_update must always be used together
  -- **********************************************************************

  MEMBER PROCEDURE end_update(SELF IN OUT NOCOPY adr_incident_t)
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ADR_INCIDENT_T" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
1059 4ac
Z1AOX8Q1iflal7dHP4FVUb8DTcUwg83qea4GZy+8ZJvVGz9rFFpfwWwf9CynuazXjXkDVeXP
J1DTeRQRel+qtcmceQwp/fJHbJz2WgwXycF5TxeIXUcXfJt9dIsI9onYubcwLaOA9so1sB3I
EOh+e+Dh1KjEY4ZSdXyIrY42t2uPj7j6G1kOkLaPedsby8ZJkSN72+rUCPfaO06XeQdl0e+x
A/Snq0mxorTqom5jzHeVSGy2blNwGUwVSahYfEuC9ILTokepSug1ok24ZokEpEleOcYIVevZ
m7+H+GrgpGJPu8EeXUIyflYgdkJEYQcBGfLvm/TdQwQiS19RICG66t1oUvAELMuwyzx9veca
583FW5PWgtmzk+2IRVLOGnhWKdUFuZlyySGOdBFXgQPUjDc9MZcJQ72HFjcSYcFypkttOtFY
Gj73FA1Vg02HiNPe2C2GZW0H4gWxbRKt5mFSsXXiwAgmfj3m7Tq6Mbnqxuo3uXMqk5ZRV1gk
z2JdM+FMPEGyQexWg6lYgQM8XMk3HElUwFd7IMLFNsMOOueg7zVIy0D+1ICZwlwaJ/Wcvjrz
U6pFrHPKnV4FqqCq0820xiL1SkrL6b+ZU71j9829r3FzDIhz4IIWjO/tGBYm4fTRwBeh81ax
27KTjJW0bLdwxhVHW2cxdUbR6KnbTY9pxlD7YwtxtgIi30CvbPUXTMjqX7AOFUOEc5C++9mD
JggfR6zjve70N8rc3XeYkevwhXuttTpz0geDiKlIpc7kYV/uSPv+TkPA82oSwj9ZKxYwWiuz
BQx6D5bcbwq0zwLadp5BRQC2dV5ZwHUXaKFOM8wCfBUV9UEFQrDlbdng/qQiM2beSm2LEoja
XOqYsINlGFx0n1CUIYlcYVU7XogRsm+Yt2ccNP8FZ6Sibsv98NiDPWEfwDFePljY1YJemKl2
fSC4SjtFn2KyfSJuM5uENDIO0+cR25Djd7NSL2wm78+sW4Ad7iXrJhVRWcLWVzN4BDOWAwx5
TO9j3zmYlN7eWISVfEQfjV2zqwoRnOsa8UkjNven+wEkaoeyKoN1s9/6itqFw3ILAmnJtdm9
xHyTmIJWLfXsLj48t2ILgwLoo4a17np77M/fn9Sx8D3J4/2Riyf13SkYTbOE+LmU3WslR9Cp
ZwbdgG3C5ukmVJwaSJr5pj5mO64=

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_ARGS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_ARGS_T" FORCE AS VARRAY(32) OF adr_log_msg_arg_t;

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_ARG_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_ARG_T" FORCE AS OBJECT
(
  name       VARCHAR2(64),                      /* log message argument name */
  value      VARCHAR2(128)                     /* log message argument value */
);

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_ECID_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_ECID_T" FORCE AS OBJECT
(
  id         VARCHAR2(100),                          /* execution context id */
  rid        VARCHAR2(100)                  /* execution context sequence id */
);

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_ERRID_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_ERRID_T" FORCE AS OBJECT
(
  id         VARCHAR2(100),                             /* error instance id */
  rid        VARCHAR2(100)                              /* error sequence id */
);

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_SUPPL_ATTRS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_SUPPL_ATTRS_T" FORCE AS
  VARRAY(32) OF adr_log_msg_suppl_attr_t;

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_SUPPL_ATTR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_SUPPL_ATTR_T" FORCE AS OBJECT
(
  name       VARCHAR2(64),                                 /* attribute name */
  value      VARCHAR2(128)                                /* attribute value */
);

/
--------------------------------------------------------
--  DDL for Type ADR_LOG_MSG_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_LOG_MSG_T" AS OBJECT
(
  -- Header attributes
  timestamp_originating  TIMESTAMP WITH TIME ZONE,       /* time originating */
  timestamp_normalized   TIMESTAMP WITH TIME ZONE,        /* time normalized */
  org_id                 VARCHAR2(64),                    /* organization id */
  component_id           VARCHAR2(64),                       /* component id */
  instance_id            VARCHAR2(64),                        /* instance id */
  hosting_client_id      VARCHAR2(64),                  /* hosting client id */
  msg_id                 VARCHAR2(64),                         /* message id */
  msg_type               INTEGER,                            /* message type */
  msg_group              VARCHAR2(64),                      /* message group */
  msg_level              INTEGER,                           /* message level */
  host_id                VARCHAR2(64),                            /* host id */
  host_nwaddr            VARCHAR2(46),                       /* host address */
  module_id              VARCHAR2(64),                         /* module id  */
  process_id             VARCHAR2(32),                        /* process id  */
  thread_id              VARCHAR2(64),                         /* thread id  */
  user_id                VARCHAR2(128),                          /* user id  */
  suppl_attrs            adr_log_msg_suppl_attrs_t,
                                                  /* Supplemental attributes */

  -- Correlation data fields
  problem_key            VARCHAR2(64),                        /* problem key */
  upstream_comp_id       VARCHAR2(64),             /* upstream component id  */
  downstream_comp_id     VARCHAR2(64),           /* downstream component id  */
  ecid                   adr_log_msg_ecid_t,        /* execution context id  */
  error_instance_id      adr_log_msg_errid_t,          /* error instance id  */

  -- Payload
  msg_text               VARCHAR2(2048),                     /* message text */
  msg_args               adr_log_msg_args_t,            /* message arguments */
  detail_location        VARCHAR2(160),                /* detailed location  */
  suppl_detail           VARCHAR2(128),             /* supplemental details  */

  -- CDB fields
  con_uid                INTEGER,                     /* container unique ID */
  con_id                 INTEGER,                            /* container ID */
  con_name               VARCHAR2(30)                      /* container name */
);

/
--------------------------------------------------------
--  DDL for Type ADR_MSG_TEMPLATE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADR_MSG_TEMPLATE_T" AS OBJECT
(
  org_id                 VARCHAR2(64),                    /* organization id */
  component_id           VARCHAR2(64),                       /* component id */
  instance_id            VARCHAR2(64),                        /* instance id */
  hosting_client_id      VARCHAR2(64),                  /* hosting client id */
  msg_group              VARCHAR2(64),                      /* message group */
  host_id                VARCHAR2(64),                            /* host id */
  host_nwaddr            VARCHAR2(46),                       /* host address */
  module_id              VARCHAR2(64),                         /* module id  */
  process_id             VARCHAR2(32),                        /* process id  */
  thread_id              VARCHAR2(64),                         /* thread id  */
  user_id                VARCHAR2(128),                          /* user id  */
  upstream_comp_id       VARCHAR2(64),             /* upstream component id  */
  downstream_comp_id     VARCHAR2(64),           /* downstream component id  */
  ecid                   adr_log_msg_ecid_t,        /* execution context id  */
  error_instance_id      adr_log_msg_errid_t,          /* error instance id  */
  msg_args               adr_log_msg_args_t,           /* message arguments  */
  detail_location        VARCHAR2(160),                /* detailed location  */
  suppl_detail           VARCHAR2(128),             /* supplemental details  */
  -- CDB fields
  con_uid                INTEGER,                     /* container unique ID */
  con_id                 INTEGER,                            /* container ID */
  con_name               VARCHAR2(30)                      /* container name */
);

/
--------------------------------------------------------
--  DDL for Type ADVISOR_OBJECT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ADVISOR_OBJECT" authid current_user
  under generic_plan_object
(task_name       varchar2(128),
 execution_name  varchar2(128),
 sql_id          varchar2(13),
 plan_id         number,
 constructor function advisor_object(task_name       varchar2,
                                     execution_name  varchar2,
                                     sql_id          varchar2,
                                     plan_id         number default null)
   return self as result,
overriding member function get_plan_rows return sql_plan_table_type)
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ADVISOR_OBJECT" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
896 46f
JVbZgXabqwG99kkbePCzCQNkT0Ewg41cmiDrfC+LvqqVoXrYjdgAqdsUGxwl2/03d4hKXmFJ
2S6ymRQupzDWCLHH/3Jho8Xj6P+/vPibVTqbk2hVaVRAGaRNzV6jH41W3yT14N3QyYK4hG+9
HJhmXbiUgurOqB3GuvjMhQFT5KJMfx/c0pNlF+lrEDzLvyR75LJYr5160qdFLZXNfPmCAJLT
Wpr9zbVZnb12YU9yBj3xwKV9jbZb4dfKVFQU3OlHiKIhU+FJ5oLCBbTvVCX2TzEvmL8Zj+k4
R0yeuyTdlUNLgmG9c9Z/uSz++4zLTAsR6oJgoArZarHEulWbwJHQDJdQNxzkmbGJx5pOMSrY
EV7SuN2xw4UbkAcPLRVrMM+Thm//ZQ4Jj12P6M37Ig/gl7saU5RqvUeavL4wvy0R53S+pdMY
Y/baeYQFn9+tgFME0rgzq9nbax2x9Ntosh32R0lKRT+FkVgmkNgYDyV6nCOH/QH14r9g6Lrh
mMZWExy2t4urhk7xZ2PHXHPYvY5j4omhbZBMg7WB9T/4iPpMLT0aeBgP2kyyPNxDhqeXCTLh
O+6DxoOjozlCksbhPKNc+u1ZGIp/gNypPS5mjeX8/Us9Y75JaW8yg2+Njg2vD1x566TTZXI2
33JgT+UlaB7yq4GQVHDrj1p+ugHLpOlC8cwfscjy9l5jE8ZKzDoWuives9HoKFnBY9gMjXAg
w/F9RacBY8TeUX5EpWLXdAlVxy625Z4FwUCppB3hKBPYWj8zSTx35Npyg/OjVmnzyev89SGK
bR+EZDBTrJK+IppIiYqNBFu0/yBz4NSx0IlefOVI3vs/5h5w+T+4yFIgf6//OBx9mnveIxCp
wH1sgMywpYqAnEgSbjxmkP7Dh05rSvRDc7YpEJawAmiE16MZ7kudIph+lAtQBu6Ha49kK3dO
pHHwCSUCzllGavMyvFfCGFd9gq3TOCWh0YiBMjBPDCB+aH67RgRG4XI+4eQBEgHSJ1vWZr/A
wWLq9zR5LVgObq2vrbDVjvYpNvBifU3XTkF6N4I0jaSLCbt+s+6kJp/BAOitBYZFn6x18jRv
pWEkynolVR0Zv9ynI2bHPI6qMDEOsd9dPQ/FERZw

/
--------------------------------------------------------
--  DDL for Type AGGXMLIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AGGXMLIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT AggXMLImp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "AggInitialize"
    library XMLtype_lib
    with context
    parameters (
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY AggXMLImp,
                                       value IN sys.xmltype) return pls_integer
    is language c
    name "AggIterate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY AggXMLImp,
                                         returnValue OUT sys.XMLType,
                                         flags IN number)
                  return pls_integer
    is language c
    name "AggTerminate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY AggXMLImp,
                                     valueB IN AggXMLImp) return pls_integer
    is language c
    name "AggMerge"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY AggXMLImp)
                  return pls_integer
    is language c
    name "AggWrap"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type AGGXQAVGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AGGXQAVGIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT AggXQAvgImp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "XQAggAvgInitialize"
    library XMLtype_lib
    with context
    parameters(
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY AggXQAvgImp,
                                       value IN sys.xmltype) return pls_integer
    is language c
    name "XQAggAvgIterate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY AggXQAvgImp,
                                         returnValue OUT sys.XMLType,
                                         flags IN number)
                  return pls_integer
    is language c
    name "XQAggAvgTerminate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY AggXQAvgImp,
                                     valueB IN AggXQAvgImp) return pls_integer
    is language c
    name "XQAggAvgMerge"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY AggXQAvgImp)
                  return pls_integer
    is language c
    name "XQAggAvgWrap"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type AGGXQIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AGGXQIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT AggXQImp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "XQAggInitialize"
    library XMLtype_lib
    with context
    parameters(
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY AggXQImp,
                                       value IN sys.xmltype) return pls_integer
    is language c
    name "XQAggIterate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY AggXQImp,
                                         returnValue OUT sys.XMLType,
                                         flags IN number)
                  return pls_integer
    is language c
    name "XQAggTerminate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY AggXQImp,
                                     valueB IN AggXQImp) return pls_integer
    is language c
    name "XQAggMerge"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY AggXQImp)
                  return pls_integer
    is language c
    name "XQAggWrap"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type AGGXQSUMIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AGGXQSUMIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT AggXQSumImp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "XQAggSumInitialize"
    library XMLtype_lib
    with context
    parameters(
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY AggXQSumImp,
                                       value IN sys.xmltype) return pls_integer
    is language c
    name "XQAggSumIterate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY AggXQSumImp,
                                         returnValue OUT sys.XMLType,
                                         flags IN number)
                  return pls_integer
    is language c
    name "XQAggSumTerminate"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY AggXQSumImp,
                                     valueB IN AggXQSumImp) return pls_integer
    is language c
    name "XQAggSumMerge"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY AggXQSumImp)
                  return pls_integer
    is language c
    name "XQAggSumWrap"
    library xmltype_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type ALERT_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ALERT_TYPE" AS OBJECT (
        timestamp_originating    timestamp with time zone,
        organization_id          varchar2(10),
        component_id             varchar2(3),
        message_id               number,
        hosting_client_id        varchar2(64),
        message_type             varchar2(12),
        message_group            varchar2(30),
        message_level            number,
        host_id                  varchar2(256),
        host_nw_addr             varchar2(256),
        module_id                varchar2(64),
        process_id               varchar2(128),
        user_id                  varchar2(30),
        upstream_component_id    varchar2(30),
        downstream_component_id  varchar2(4),
        execution_context_id     varchar2(128),
        error_instance_id        varchar2(142),
        reason_argument_count    number,
        reason_argument_1        varchar2(513),
        reason_argument_2        varchar2(513),
        reason_argument_3        varchar2(513),
        reason_argument_4        varchar2(513),
        reason_argument_5        varchar2(513),
        sequence_id              number,
        reason_id                number,
        object_owner             varchar2(30),
        object_name              varchar2(513),
        subobject_name           varchar2(30),
        object_type              varchar2(30),
        instance_name            varchar2(16),
        instance_number          number,
        scope                    varchar2(10),
        advisor_name             varchar2(30),
        metric_value             number,
        suggested_action_msg_id  number,
        action_argument_count    number,
        action_argument_1        varchar2(30),
        action_argument_2        varchar2(30),
        action_argument_3        varchar2(30),
        action_argument_4        varchar2(30),
        action_argument_5        varchar2(30),
        pdb_name                 varchar2(128)
)
 ALTER TYPE     "SYS"."ALERT_TYPE" MODIFY ATTRIBUTE object_owner VARCHAR2(128)
CASCADE

/
--------------------------------------------------------
--  DDL for Type ANYDATA
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ANYDATA" 
as OPAQUE VARYING (*)
USING library DBMS_ANYDATA_LIB
(
  /* CONSTRUCTION */
  /* There are 2 ways to construct an AnyData. The Convert*() calls
     enable construction of the AnyData in its entirity with a single call.
     They serve as explicit CAST functions from any type in the Oracle ORDBMS
     to SYS.AnyData.
  */
  STATIC FUNCTION ConvertNumber(num IN NUMBER) return AnyData,
  STATIC FUNCTION ConvertDate(dat IN DATE) return AnyData,
  STATIC FUNCTION ConvertChar(c IN CHAR) return AnyData,
  STATIC FUNCTION ConvertVarchar(c IN VARCHAR) return AnyData,
  STATIC FUNCTION ConvertVarchar2(c IN VARCHAR2) return AnyData,
  STATIC FUNCTION ConvertRaw(r IN RAW) return AnyData,
  STATIC FUNCTION ConvertBlob(b IN BLOB) return AnyData,
  STATIC FUNCTION ConvertClob(c IN CLOB) return AnyData,
  STATIC FUNCTION ConvertBfile(b IN BFILE) return AnyData,
  STATIC FUNCTION ConvertObject(obj IN "<ADT_1>") return AnyData,
  STATIC FUNCTION ConvertObject(obj IN "<OPAQUE_1>") return AnyData,
  STATIC FUNCTION ConvertRef(rf IN REF "<ADT_1>") return AnyData,
  STATIC FUNCTION ConvertCollection(col IN "<COLLECTION_1>") return AnyData,

  /* The 2nd way to construct an AnyData is a piece by piece approach. The
     BeginCreate() call begins the construction process and
     EndCreate() call finishes the construction process..
     In between these 2 calls, the individual attributes of an Object Type or
     the elements of a Collection can be set using Set*()calls.
     For piece by piece access of the attributes of Objects and elements of
     Collections, the PieceWise() call should be invoked prior to
     Get*() calls.
     Note: The AnyData has to be constructed or accessed sequentially starting
     from its first attribute(or collection element).
     The BeginCreate() call automatically begins the construction in a
     piece-wise mode. There is no need to call PieceWise() immediately
     after BeginCreate().
     EndCreate should be called to finish the construction
     process (before which no access calls can be made).
  */

  /* NAME
         BeginCreate
     DESCRIPTION
         Begins creation process on a new AnyData.
     PARAMETERS
         dtype - The Type of the AnyData. (should correspond to
                                           OCI_TYPECODE_OBJECT or
                                           a Collection typecode.)
         adata - AnyData being constructed.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
           dtype is invalid (not fully constructed etc.).
     NOTE
         There is NO NEED to call PieceWise() immediately after this
     call. Automatically the construction process begins in a piece-wise
     manner.
  */
  STATIC PROCEDURE BeginCreate(dtype IN OUT NOCOPY AnyType,
                               adata OUT NOCOPY AnyData),

  /* NAME
         PieceWise.
     DESCRIPTION
         This call sets the MODE of access of the current data value to
         be an attribute at a time (if the data value is of TYPECODE_OBJECT).
         It sets the MODE of access of the data value to be a
         collection element at a time (if the data value is of
         collection TYPE). Once this call has been made, subsequent
         Set*'s and Get*'s will sequentially obtain
         individual attributes or collection elements.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
         - DBMS_TYPES.incorrect_usage
           On incorrect usage.
     NOTE
         The current data value must be of an OBJECT or COLLECTION type before
         this call can be made.
         Piece-wise construction and access of nested attributes that are of
         object or collection types is not supported.
  */
  MEMBER PROCEDURE PieceWise(self IN OUT NOCOPY AnyData),

  /* NAME
         SetNumber, SetDate etc.
     DESCRIPTION
         Sets the current data value.
         This is a list of procedures that should be called depending on the
         type of the current data value.
         The type of the data value should be the type of the attribute at the
         current position during the piece-wise construction process.
         NOTE - When BeginCreate() is called, construction has already
                begun in a piece-wise fashion. Subsequent calls to
                Set*() will set the successive attribute values.
                If the AnyData is a standalone collection, the
                Set*() call will set the successive collection
                elements.
     PARAMETERS
         num - The Number that needs to be set. etc.

         last_elem - This parameter is relevant only if AnyData represents a
                     a collection.
                     Set to TRUE if it is the last element of the collection,
                     FALSE otherwise.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
           Invalid Parameters (if it is not appropriate to add a number
                               at this point in the creation process).
         - DBMS_TYPES.incorrect_usage
           Incorrect usage
         - DBMS_TYPES.type_mismatch
           When the expected type is different from the passed in type.
     NOTE
         Sets the current data value.
  */
  MEMBER PROCEDURE SetNumber(self IN OUT NOCOPY AnyData, num IN NUMBER,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetDate(self IN OUT NOCOPY AnyData, dat IN DATE,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetChar(self IN OUT NOCOPY AnyData, c IN CHAR,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetVarchar(self IN OUT NOCOPY AnyData, c IN VARCHAR,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetVarchar2(self IN OUT NOCOPY AnyData,
                    c IN VARCHAR2, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetRaw(self IN OUT NOCOPY AnyData, r IN RAW,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBlob(self IN OUT NOCOPY AnyData, b IN BLOB,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetClob(self IN OUT NOCOPY AnyData, c IN CLOB,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBfile(self IN OUT NOCOPY AnyData, b IN BFILE,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetObject(self IN OUT NOCOPY AnyData,
                    obj IN "<ADT_1>", last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetObject(self IN OUT NOCOPY AnyData,
                    obj IN "<OPAQUE_1>", last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetRef(self IN OUT NOCOPY AnyData,
                    rf IN REF "<ADT_1>", last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetCollection(self IN OUT NOCOPY AnyData,
                    col IN "<COLLECTION_1>", last_elem IN boolean DEFAULT FALSE),

  /*
     NAME
          EndCreate
     DESCRIPTION
          Ends Creation of a AnyData. Other creation functions cannot be
          called after this call.
  */
  MEMBER PROCEDURE EndCreate(self IN OUT NOCOPY AnyData),


  /* ----------------------------------------------------------------------- */
  /* ACCESSORS */
  /* ----------------------------------------------------------------------- */
  /*
     NAME
          GetTypeName
     DESCRIPTION
          Get the fully qualified Type Name for the AnyData.
          If the AnyData is based on a builtin, this function will return
          NUMBER etc.
          If it is based on a user defined type, this function will return
          <schema_name>.<type_name>. e.g. SCOTT.FOO.
          If it is based on a transient anonymous type, this function will
          return NULL.
     RETURNS
          Type name of the AnyData.
  */
  MEMBER FUNCTION GetTypeName(self IN AnyData) return VARCHAR2
    DETERMINISTIC,

  /* NAME
         GetType
     DESCRIPTION
         Gets the Type of the AnyData.
     PARAMETERS
         typ (OUT) - The AnyType corresponding to the AnyData. May be NULL
                     if it does not represent a user-defined type.
     RETURNS
         The typecode corresponding to the type of the AnyData.

     EXCEPTIONS
  */
  MEMBER FUNCTION GetType(self IN AnyData, typ OUT NOCOPY AnyType)
      return PLS_INTEGER,

  /* NAME
         Get*()
     DESCRIPTION
         Gets the current data value (which should be of appropriate type)
         The type of the current data value depends on the MODE with which
         we are accessing (Depending on whether we have invoked the
         PieceWise() call).
         If PieceWise() has NOT been called, we are accessing the
         AnyData in its entirety and the type of the data value should match
         the type of the AnyData.
         If PieceWise() has been called, we are accessing the
         AnyData piece wise. The type of the data value should match the type
         of the attribute (or collection element) at the current position.
     PARAMETERS
         num - The Number that needs to be got. etc.
     RETURNS
         DBMS_TYPES.SUCCESS or DBMS_TYPES.NO_DATA
         The return value is relevant only if PieceWise
         has been already called (for a collection). In such a case,
         DBMS_TYPES.NO_DATA signifies the end of the collection when all
         elements have been accessed.
     EXCEPTIONS
         - DBMS_TYPES.type_mismatch
           When the expected type is different from the passed in type.
         - DBMS_TYPES.invalid_parameters
           Invalid Parameters (if it is not appropriate to add a number
                               at this point in the creation process).
         - DBMS_TYPES.incorrect_usage
           Incorrect usage.
  */
  MEMBER FUNCTION GetNumber(self IN AnyData, num OUT NOCOPY NUMBER)
              return PLS_INTEGER,
  MEMBER FUNCTION GetDate(self IN AnyData, dat OUT NOCOPY DATE)
              return PLS_INTEGER,
  MEMBER FUNCTION GetChar(self IN AnyData, c OUT NOCOPY CHAR)
              return PLS_INTEGER,
  MEMBER FUNCTION GetVarchar(self IN AnyData, c OUT NOCOPY VARCHAR)
              return PLS_INTEGER,
  MEMBER FUNCTION GetVarchar2(self IN AnyData, c OUT NOCOPY VARCHAR2)
              return PLS_INTEGER,
  MEMBER FUNCTION GetRaw(self IN AnyData, r OUT NOCOPY RAW)
              return PLS_INTEGER,
  MEMBER FUNCTION GetBlob(self IN AnyData, b OUT NOCOPY BLOB)
              return PLS_INTEGER,
  MEMBER FUNCTION GetClob(self IN AnyData, c OUT NOCOPY CLOB)
              return PLS_INTEGER,
  MEMBER FUNCTION GetBfile(self IN AnyData, b OUT NOCOPY BFILE)
              return PLS_INTEGER,
  MEMBER FUNCTION GetObject(self IN AnyData, obj OUT NOCOPY "<ADT_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetObject(self IN AnyData, obj OUT NOCOPY "<OPAQUE_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetRef(self IN AnyData, rf OUT NOCOPY REF "<ADT_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetCollection(self IN AnyData,
                                col OUT NOCOPY "<COLLECTION_1>")
                                return PLS_INTEGER,
  /***************************************************************************/
  /* NEWLY ADDED FUNCTIONS IN 9iR2 */
  /***************************************************************************/
  /* Convert calls for Datetime and Nchar types. */
  STATIC FUNCTION ConvertTimestamp(ts IN TIMESTAMP_UNCONSTRAINED) return AnyData,
  STATIC FUNCTION ConvertTimestampTZ(ts IN TIMESTAMP_TZ_UNCONSTRAINED)
        return AnyData,
  STATIC FUNCTION ConvertTimestampLTZ(ts IN TIMESTAMP_LTZ_UNCONSTRAINED)
        return AnyData,
  STATIC FUNCTION ConvertIntervalYM(inv IN YMINTERVAL_UNCONSTRAINED)
        return AnyData,
  STATIC FUNCTION ConvertIntervalDS(inv IN DSINTERVAL_UNCONSTRAINED)
        return AnyData,
  STATIC FUNCTION ConvertNchar(nc IN NCHAR) return AnyData,
  STATIC FUNCTION ConvertNVarchar2(nc IN NVARCHAR2) return AnyData,
  STATIC FUNCTION ConvertNClob(nc IN NCLOB) return AnyData,
  /* Set calls for Datetime and Nchar types. */
  MEMBER PROCEDURE SetTimestamp(self IN OUT NOCOPY AnyData, ts IN TIMESTAMP_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetTimestampTZ(self IN OUT NOCOPY AnyData,
                    ts IN TIMESTAMP_TZ_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetTimestampLTZ(self IN OUT NOCOPY AnyData,
                    ts IN TIMESTAMP_LTZ_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetIntervalYM(self IN OUT NOCOPY AnyData,
                    inv IN YMINTERVAL_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetIntervalDS(self IN OUT NOCOPY AnyData,
                    inv IN DSINTERVAL_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNchar(self IN OUT NOCOPY AnyData,
                    nc IN NCHAR, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNVarchar2(self IN OUT NOCOPY AnyData,
                    nc IN NVarchar2, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNClob(self IN OUT NOCOPY AnyData,
                    nc IN NClob, last_elem IN boolean DEFAULT FALSE),
  /* Get calls for Datetime and Nchar types. */
  MEMBER FUNCTION GetTimestamp(self IN AnyData, ts OUT NOCOPY TIMESTAMP_UNCONSTRAINED)
       return PLS_INTEGER,
  MEMBER FUNCTION GetTimestampTZ(self IN AnyData,
       ts OUT NOCOPY TIMESTAMP_TZ_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetTimestampLTZ(self IN AnyData,
       ts OUT NOCOPY TIMESTAMP_LTZ_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetIntervalYM(self IN AnyData,
       inv IN OUT NOCOPY YMINTERVAL_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetIntervalDS(self IN AnyData,
       inv IN OUT NOCOPY DSINTERVAL_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetNchar(self IN AnyData, nc OUT NOCOPY NCHAR)
       return PLS_INTEGER,
  MEMBER FUNCTION GetNVarchar2(self IN AnyData, nc OUT NOCOPY NVARCHAR2)
       return PLS_INTEGER,
  MEMBER FUNCTION GetNClob(self IN AnyData, nc OUT NOCOPY NCLOB)
       return PLS_INTEGER,
  /*
     NAME
         AccessNumber, AccessDate etc.
     DESCRIPTION
         Access functions for AnyData based on Built-ins are provided for
         SQL queriability.
         These functions do not throw exceptions on type-mismatch.
         Instead, they return NULL if the type of the AnyData does not
         correspond to the type of Access so that it is SQL friendly.
         If users want only those AnyData's of the appropriate Types returned
         in a Query, they should use a WHERE clause which uses
         GetTypeName() and choose the type they are interested in
         (say "SYS.NUMBER" etc.)
  */
  MEMBER FUNCTION AccessNumber(self IN AnyData) return NUMBER DETERMINISTIC,
  MEMBER FUNCTION AccessDate(self IN AnyData) return DATE DETERMINISTIC,
  MEMBER FUNCTION AccessChar(self IN AnyData) return CHAR DETERMINISTIC,
  MEMBER FUNCTION AccessVarchar(self IN AnyData) return VARCHAR DETERMINISTIC,
  MEMBER FUNCTION AccessVarchar2(self IN AnyData) return VARCHAR2
                          DETERMINISTIC,
  MEMBER FUNCTION AccessRaw(self IN AnyData) return RAW DETERMINISTIC,
  MEMBER FUNCTION AccessBlob(self IN AnyData) return BLOB DETERMINISTIC,
  MEMBER FUNCTION AccessClob(self IN AnyData) return CLOB DETERMINISTIC,
  MEMBER FUNCTION AccessBfile(self IN AnyData) return BFILE DETERMINISTIC,
  MEMBER FUNCTION AccessTimestamp(self IN AnyData) return TIMESTAMP_UNCONSTRAINED
                           DETERMINISTIC,
  MEMBER FUNCTION AccessTimestampTZ(self IN AnyData)
         REturn TIMESTAMP_TZ_UNCONSTRAINED DETERMINISTIC,
  MEMBER FUNCTION AccessTimestampLTZ(self IN AnyData)
         return TIMESTAMP_LTZ_UNCONSTRAINED DETERMINISTIC,
  MEMBER FUNCTION AccessIntervalYM(self IN AnyData)
         return YMINTERVAL_UNCONSTRAINED DETERMINISTIC,
  MEMBER FUNCTION AccessIntervalDS(self IN AnyData)
         return DSINTERVAL_UNCONSTRAINED DETERMINISTIC,
  MEMBER FUNCTION AccessNchar(self IN AnyData) return NCHAR DETERMINISTIC,
  MEMBER FUNCTION AccessNVarchar2(self IN AnyData) return NVARCHAR2
                                  DETERMINISTIC,
  MEMBER fuNCTION AccessNClob(self IN AnyData) return NCLOB DETERMINISTIC,
  /***************************************************************************/
  /* NEWLY ADDED FUNCTIONS IN 10iR1 */
  /***************************************************************************/
  /* Convert calls for BFloat, BDouble, URowid */
  STATIC FUNCTION ConvertBFloat(fl IN BINARY_FLOAT) return AnyData,
  STATIC FUNCTION ConvertBDouble(dbl IN BINARY_DOUBLE) return AnyData,
  STATIC FUNCTION ConvertURowid(rid IN UROWID) return AnyData,
  /* Set calls for Float, Double */
  MEMBER PROCEDURE SetBFloat(self IN OUT NOCOPY AnyData, fl IN BINARY_FLOAT,
                            last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBDouble(self IN OUT NOCOPY AnyData, dbl IN BINARY_DOUBLE,
                             last_elem IN boolean DEFAULT FALSE),
  /* Get calls for Float, Double */
  MEMBER FUNCTION GetBFloat(self IN AnyData, fl OUT NOCOPY BINARY_FLOAT)
      return PLS_INTEGER,
  MEMBER FUNCTION GetBDouble(self IN AnyData, dbl OUT NOCOPY BINARY_DOUBLE)
      return PLS_INTEGER,
  /* Access calls for Float, Double, Rowid */
  MEMBER FUNCTION AccessBFloat(self IN AnyData) return BINARY_FLOAT
          DETERMINISTIC,
  MEMBER FUNCTION AccessBDouble(self IN AnyData) return BINARY_DOUBLE
          DETERMINISTIC,
  MEMBER FUNCTION AccessURowid(self IN AnyData) return UROWID DETERMINISTIC
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ANYDATA" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
6d35 b78
J89CcAbd3f9JhQyX0x2/oA3dS3gwg1VuDCAKVwRAF5APN0XyY9HTwOqA71J/AF/j+qberv8b
5SEek9fJ+XO0i9MdYQgCL+Yy3Ox1GjP4tI9yICK3TNzdwAu14K215MGqtfh5rSl+yZPei5Fr
F0QXfQE4dGKWQE/K+o86fayRSj+TqKCb6mQr4cLH4WJbh89Jx1CwanfhJILIZ0nCDsc2PNn+
mtkf1Z5V26HRp7sc6/YIudXFoLwVilviZoRP5iwkrb2SL5LPe5aemrhMK4oCQo062S+Sa8GR
UuBj4nNAIoBzji7lnWNWgXL0hMNrJFQilii8vJldjDnWrSPdBgjHoSlhWPVxqEg+5XyqfzS4
uwe3RwBW/SS3ie1lt83uK+iT0xUo5OAws0/cwOtMNMiJvEFA9ZjoVaeOnULACPROKq5LSNKi
CZs8WcCsBeMnanJAsR5gLdq/LXDkWQkI/1ktbbr0J23gZjYfeo/lQALB6ipC7vgcYHhi5PPv
aLIV545MSk/y8iRZDnIL/q6PAcfSmQqqOlUIAx6b0B8xysk4QKZcDBwRXJPAM5uEK4vGKDcv
T26d/2c3aoO5Tx1v3xRGNjZOFMqxQi9N0DZqMN+9pbWn6HB8Ood26amJDmDpOldTjSbIfHaZ
TQmbUI7jbblEhonbHGe7Z/YspfPmlvsUwnKlJ+f343JYRAuWIkxLn3GDEekexq8Y/U9q6WR6
EUCvf94nCAq975aRwnV/q1XO9YeFG6FKQ8rQppbbFsiwLzCP1VmvekTMUOgWGjgEloarTsZF
q9xeXmnRkTouYpx1K74GkcuphaED1ePd8ztrhudXEees3a2AWJRXzJ5TI3j+swV+AcFRWNPI
RR7UpVOkt0byp8ZmGnclOjvqQQU4MMU72x4RPd7xDbDjyQ0cu5xDSASnntl6QvF2iUPyvLfJ
CNQ/N7m7NvWmQeZuYeNJt3DXLjDrOSMwBvOXGxhiW7OPVs3jh1vo7QRAjNiYOJ73zgRmGI3G
s5bUQ3wElJxy1OuuH9eXVymc6ACP+mK7agTQLgZT9Sjc5GE/QuIbrXuZW4Qy4SeDIoPHyO0c
OQrCONIRS3jVoRPNIypa3RqLNYhypcppQJe4sNJbimcM3EQP2TBARa1UlzcWBQglsNpQ4cPX
1YLhdA4PtOD8P0rt/d1yJnTXKMg4xpnqhw0NfnApdKdty3eQTeUL58xwLCM0i5qqlRugf04q
B2l+Xn0TAvKIvEMe2CuaPvJkqCdDW1owgyi/sUqDjXjEaxwfMlOn5n4Xr6bezhAqt9BRK5Gg
IeKIJaUrbffOI55BrUUhuCY9dO3sbYB/7/R8g9un7/W5oEI9WRsna6KzZqEUg6CKB1csgMEX
NqU6Dd+SRaOi4ilQLe6NoVeD5Cu2wRfZ+6CBveKw8shhjxaa8KwH6zegvnlA/oMREfoQDj1W
eJeXDk33bmZ5fgXMRR+Stja36hCsfAYN/WMS6CS8J2GIF6n3dBt54Pje8EtAql6oauI5RM2n
uVGyuXwJW4r5fU31PkwjHluSB+z0KxX6t8DESLcXaRMA9qErg2hvjAMt0knWYapsITvsOSt5
Wd9exKKqNUEzwF9hp3alBizv++JHqdkV72fGSrBCp+DOPR7VIxd0s1zUvailAV5msu96d0Dg
NxgFNYcoT6S6qIU/DQ6RnatxyfWEe49+sDZJ4FD0X6WKG6lbD/LxrklFdsGo5Nv10cbCR6bw
OM9AE6yJibL6mRxbxq4MVz+DHW5qx2omYZTTu1vxX+FNS9cnCwSy3ezXpu0HEWTYE+ad/EgK
QzYEyDJSMbWbElLfnyyDKVwxEIEDvJU06ahRii84RiWNfKy2DMO812h0kbfF3LolDxfxha6F
qy6PZoNZQUwIabvtSz+5h3381lpovQkQL1Xttt+3ijbFK17NrEq04v7LBIX7K8sCkvzhjvMn
n/uWrIrtmZ+2zeG0DT6pvfGeXppZTcuRetWVv9SiDcQ5IawP78IHPvHNl8ZvSlxuY3ln9ZgE
8U3meuI1DaehPRjtKakTrEcDORflSvyfrZcw5gVqyel3O3zsxsIBWD64oEmXf+CpigYEWKlx
LpkU78J54FYVSZ5ssU3Dj1Mc3siRWfGeaZihwEwuRPETJvdGinffVNn4qQ1H30KjBVtE2vWf
8zRekltdsA0qjw3TBV37ueh0yJC4d3ZC9Zf3elNzWtbmAKNKwTchAcH06upk5Et3G6zNVSuo
WRBZNlxKzh6YlbFHl5vijobWCSO/bcx9bDF9rMvJTBjVLc4ObrRDFtun/ek2kNmh2EhIX/de
eSRYJ5hPc2eYPU31TgGCwHXVlX11brSBFtsGkfbMKANl0NU7zg5utNcW2xkbeO5jDBQxt6c0
pJCRzHgD06kgc1/QlyYZALcn4pZcPsEECfAurmVwM4xYYS0brVZ50F0NDYDIIIL6Uq1fX202
p1rwDBpEyZ0wq3zPlk3wAhf7+n+IgFdUxcg4JZ8yg1kwyUp2tvjedWc4RnRjhoZz/JMGC7SI
yuq7dT4uSfiBt0aXaQQuNSm4JyT/5/H5xu299Y7aMXrKvxW4hOOOcaH3ilUOsh2hw38my3Ov
VuQ2Gmf9N/k7S3POilEv67/ey0JriqSvsgsMcTKHOAJmIPARqpdMwolyoeSUkk4U0n9t5I1W
NmpX0z2hHLmtNlP+i2ZJrMDmcIHrIgLb/TDSneOaKImDUBBIM88SoAZWd7sdbTLhv4qMJbsH
ame981TD/g01nZYwmEj2SaI9HTV5cpN5l2nt10c4rXdnuXaYkhO3/dYzn9aOnETldV6JoTHW
sg25LWztgUrBi0s5PNf/a2B3WSKLenoiitSvYWzT/xzFLkM6mMMaZICokAqY5xYwwk5qwPJ4
jGmeDrX5BbXP1uEz

/
--------------------------------------------------------
--  DDL for Type ANYDATASET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ANYDATASET" 
as OPAQUE VARYING (*)
USING library DBMS_ANYDATASET_LIB
(
/* CONSTRUCTION */

  /* NOTE - The AnyDataSet needs to be contructed value by value sequentially.
            For each data instance (of the type of the AnyDataSet),
            the AddInstance() function need to be invoked.
            This adds a new data instance to the AnyDataSet.
            Subsequently, Set*() can be called to set each value
            in its entirety.

            The MODE of construction/access can be changed to attribute/
            collection element wise by making calls to PieceWise()
             - If the type of the AnyDataSet is TYPECODE_OBJECT,
               individual attributes will be set with subsequent
               Set*() calls. Likewise on access.
             - If the type of the current data value is a collection type
               individual collection elements will be set with subsequent
               Set*() calls. Likewise on access.
            This call is very similar to AnyData.PieceWise() call defined for
            the type SYS.AnyData.
            NOTE - There is no support for piecewise construction and access
                   of nested (not top level) attributes that are of object
                   types or collection types.

            EndCreate should be called to finish the construction
            process (before which no access calls can be made).
  */

  /* NAME
         BeginCreate
     DESCRIPTION
         Creates a new AnyDataSet which can be used to create a Set of data
         values of the given ANYTYPE.
     PARAMETERS
         typecode - the typecode for the type of the AnyDataSet
         dtype - The Type of the data values. This parameter is a must for
                 user-defined types like TYPECODE_OBJECT, Collection typecodes
                 etc.
         aset - The AnyDataSet being constructed.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
           dtype is invalid (not fully constructed etc.).
  */
  STATIC PROCEDURE BeginCreate(typecode IN PLS_INTEGER,
           rtype IN OUT NOCOPY AnyType, aset OUT NOCOPY AnyDataSet),

  /* NAME
         AddInstance.
     DESCRIPTION
         Add a new data instance to a AnyDataSet.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
         - DBMS_TYPES.incorrect_usage
           On incorrect usage.
     NOTE
         The data instances have to be added sequentially. The previous data
         instance must be fully constructed (or set to null) before a new one
         can be added.
         This call DOES NOT automatically set the mode of construction to be
         piece-wise. The user has to explicitly call PieceWise() if a
         piece-wise construction of the instance is intended.
  */
  MEMBER PROCEDURE AddInstance(self IN OUT NOCOPY AnyDataSet),

  /* NAME
         PieceWise.
     DESCRIPTION
         This call sets the MODE of construction, access of the data value to
         be an attribute at a time (if the data value is of TYPECODE_OBJECT).
         It sets the MODE of construction, access of the data value to be a
         collection element at a time (if the data value is of
         collection TYPE). Once this call has been made, subsequent
         Set*'s and Get* will sequentially obtain
         individual attributes or collection elements.
    EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
         - DBMS_TYPES.incorrect_usage
           On incorrect usage.
    NOTE
         The current data value must be of an OBJECT or COLLECTION type before
         this call can be made. There is no support for piece-wise
         construction or access of embedded object type attributes (or nested
         collections).
  */
  MEMBER PROCEDURE PieceWise(self IN OUT NOCOPY AnyDataSet),

  /* NAME
         Set*.
     DESCRIPTION
         Sets the current data value.
         The type of the current data value depends on the MODE with which
         we are constructing (Depending on how we have invoked the
         PieceWise() call).
         The type of the current data should be the type of the
         AnyDataSet if PieceWise() has NOT been called. The type
         should be the type of the attribute at the current position if
         PieceWise() has been called.
     PARAMETERS
         num - The Number that needs to be set. etc.

         last_elem - This parameter is relevant only if PieceWise()
                     has been already called (for a collection).
                     Set to TRUE if it is the last element of the collection,
                     FALSE otherwise.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
           Invalid Parameters (if it is not appropriate to add a number
                               at this point in the creation process).
         - DBMS_TYPES.incorrect_usage
           Incorrect usage.
         - DBMS_TYPES.type_mismatch
           When the expected type is different from the passed in type.
     NOTE
         Sets the current data value.
  */
  MEMBER PROCEDURE SetNumber(self IN OUT NOCOPY AnyDataSet,
             num IN NUMBER, last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetDate(self IN OUT NOCOPY AnyDataSet,
             dat IN DATE, last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetChar(self IN OUT NOCOPY AnyDataSet, c IN CHAR,
             last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetVarchar(self IN OUT NOCOPY AnyDataSet,
             c IN VARCHAR, last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetVarchar2(self IN OUT NOCOPY AnyDataSet,
             c IN VARCHAR2, last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetRaw(self IN OUT NOCOPY AnyDataSet, r IN RAW,
             last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBlob(self IN OUT NOCOPY AnyDataSet, b IN BLOB,
             last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetClob(self IN OUT NOCOPY AnyDataSet, c IN CLOB,
             last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBfile(self IN OUT NOCOPY AnyDataSet,
             b IN BFILE, last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetObject(self IN OUT NOCOPY AnyDataSet,
             obj IN "<ADT_1>", last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetObject(self IN OUT NOCOPY AnyDataSet,
             obj IN "<OPAQUE_1>", last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetRef(self IN OUT NOCOPY AnyDataSet,
             rf IN REF "<ADT_1>", last_elem boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetCollection(self IN OUT NOCOPY AnyDataSet,
             col IN "<COLLECTION_1>", last_elem boolean DEFAULT FALSE),

  /*
     NAME
          EndCreate
     DESCRIPTION
          Ends Creation of a AnyDataSet. Other creation functions cannot be
          called after this call.
  */
  MEMBER PROCEDURE EndCreate(self IN OUT NOCOPY AnyDataSet),

  /* ----------------------------------------------------------------------- */
  /* ACCESSORS */
  /* ----------------------------------------------------------------------- */

  /*
     NAME
          GetTypeName
     DESCRIPTION
          Get the fully qualified Type Name for the AnyDataSet.
          If the AnyDataSet is based on a builtin, this function will return
          NUMBER etc.
          If it is based on a user defined type, this function will return
          <schema_name>.<type_name>. e.g. SCOTT.FOO.
          If it is based on a transient anonymous type, this function will
          return NULL.
     RETURNS
          Type name of the AnyDataSet.
  */
  MEMBER FUNCTION GetTypeName(self IN AnyDataSet) return VARCHAR2
    DETERMINISTIC,
  /* NAME
         GetType
     DESCRIPTION
         Gets the AnyType describing the type of the data instances in an
         AnyDataSet.
     PARAMETER
         typ (OUT) - The AnyType corresponding to the AnyData. May be NULL
                     if it does not represent a user-defined type.
     RETURNS
         The typecode corresponding to the type of the AnyData.
     EXCEPTIONS
  */
  MEMBER FUNCTION GetType(self IN AnyDataSet, typ OUT NOCOPY AnyType)
           return PLS_INTEGER,

  /* NAME
         GetInstance
     DESCRIPTION
         Get's the next instance in an AnyDataSet. Only sequential access to
         the instances in an AnyDataSet is allowed. After this function has
         been called, the Get*() functions can be invoked on the
         AnyDataSet to access the current instance. If PieceWise() is called
         before doing the Get*() calls, the individual attributes
         (or collection elements) can be accessed. It is an error to invoke
          this function before the AnyDataSet is fully created.
     PARAMETERS
         self (IN OUT )   - The AnyDataSet being accessed.
         return          - DBMS_TYPES.SUCCESS or DBMS_TYPES.NO_DATA.
                           DBMS_TYPES.NO_DATA signifies the end of the
                           AnyDataSet when all instances have been accessed.
     NOTE
         This function should be called even before accessing the 1st
         instance.
  */
  MEMBER FUNCTION GetInstance(self IN OUT NOCOPY AnyDataSet)
            return PLS_INTEGER,

  /* NAME
         Get*.
     DESCRIPTION
         Gets the current data value (which should be of appropriate type)
         The type of the current data value depends on the MODE with which
         we are accessing (Depending on how we have invoked the
         PieceWise() call).
         If PieceWise() has NOT been called, we are accessing the
         instance in its entirety and the type of the data value should match
         the type of the AnyDataSet.
         If PieceWise() has been called, we are accessing the
         instance piece wise. The type of the data value should match the type
         of the attribute (or collection element) at the current position.

     PARAMETERS
         num - The Number that needs to be got. etc.
     RETURNS
         DBMS_TYPES.SUCCESS or DBMS_TYPES.NO_DATA
         The return value is relevant only if PieceWise
         has been already called (for a collection). In such a case,
         DBMS_TYPES.NO_DATA signifies the end of the collection when all
         elements have been accessed.
     EXCEPTIONS
         - DBMS_TYPES.invalid_parameters
           Invalid Parameters (if it is not appropriate to add a number
                               at this point in the creation process).
         - DBMS_TYPES.incorrect_usage
           Incorrect usage.
         - DBMS_TYPES.type_mismatch
           When the expected type is different from the passed in type.
  */
  MEMBER FUNCTION GetNumber(self IN AnyDataSet, num OUT NOCOPY NUMBER)
              return PLS_INTEGER,
  MEMBER FUNCTION GetDate(self IN AnyDataSet, dat OUT NOCOPY DATE)
              return PLS_INTEGER,
  MEMBER FUNCTION GetChar(self IN AnyDataSet, c OUT NOCOPY CHAR)
              return PLS_INTEGER,
  MEMBER FUNCTION GetVarchar(self IN AnyDataSet, c OUT NOCOPY VARCHAR)
              return PLS_INTEGER,
  MEMBER FUNCTION GetVarchar2(self IN AnyDataSet, c OUT NOCOPY VARCHAR2)
              return PLS_INTEGER,
  MEMBER FUNCTION GetRaw(self IN AnyDataSet, r OUT NOCOPY RAW)
              return PLS_INTEGER,
  MEMBER FUNCTION GetBlob(self IN AnyDataSet, b OUT NOCOPY BLOB)
              return PLS_INTEGER,
  MEMBER FUNCTION GetClob(self IN AnyDataSet, c OUT NOCOPY CLOB)
              return PLS_INTEGER,
  MEMBER FUNCTION GetBfile(self IN AnyDataSet, b OUT NOCOPY BFILE)
              return PLS_INTEGER,
  MEMBER FUNCTION GetObject(self IN AnyDataSet, obj OUT NOCOPY "<ADT_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetObject(self IN AnyDataSet, obj OUT NOCOPY "<OPAQUE_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetRef(self IN AnyDataSet, rf OUT NOCOPY REF "<ADT_1>")
              return PLS_INTEGER,
  MEMBER FUNCTION GetCollection(self IN AnyDataSet,
              col OUT NOCOPY "<COLLECTION_1>") return PLS_INTEGER,

  /* NAME
         GetCount
     DESCRIPTION
         Gets the number of data instances in a AnyDataSet.
     PARAMETERS
     EXCEPTIONS
         None.
  */
  MEMBER FUNCTION GetCount(self IN AnyDataSet) return PLS_INTEGER,
  /***************************************************************************/
  /* NEWLY ADDED FUNCTIONS IN 9iR2 */
  /***************************************************************************/
  /* Set Functions for Datetime and NCHAR types. */
  MEMBER PROCEDURE SetTimestamp(self IN OUT NOCOPY AnyDataSet, ts IN TIMESTAMP_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetTimestampTZ(self IN OUT NOCOPY AnyDataSet,
                    ts IN TIMESTAMP_TZ_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetTimestampLTZ(self IN OUT NOCOPY AnyDataSet,
                    ts IN TIMESTAMP_LTZ_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetIntervalYM(self IN OUT NOCOPY AnyDataSet,
                    inv IN YMINTERVAL_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetIntervalDS(self IN OUT NOCOPY AnyDataSet,
                    inv IN DSINTERVAL_UNCONSTRAINED,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNchar(self IN OUT NOCOPY AnyDataSet,
                    nc IN NCHAR, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNVarchar2(self IN OUT NOCOPY AnyDataSet,
                    nc IN NVarchar2, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetNClob(self IN OUT NOCOPY AnyDataSet,
                    nc IN NClob, last_elem IN boolean DEFAULT FALSE),
  /* Get Functions for Datetime and NCHAR types. */
  MEMBER FUNCTION GetTimestamp(self IN AnyDataSet, ts OUT NOCOPY TIMESTAMP_UNCONSTRAINED)
       return PLS_INTEGER,
  MEMBER FUNCTION GetTimestampTZ(self IN AnyDataSet,
       ts OUT NOCOPY TIMESTAMP_TZ_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetTimestampLTZ(self IN AnyDataSet,
       ts OUT NOCOPY TIMESTAMP_LTZ_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetIntervalYM(self IN AnyDataSet,
       inv IN OUT NOCOPY YMINTERVAL_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetIntervalDS(self IN AnyDataSet,
       inv IN OUT NOCOPY DSINTERVAL_UNCONSTRAINED) return PLS_INTEGER,
  MEMBER FUNCTION GetNchar(self IN AnyDataSet, nc OUT NOCOPY NCHAR)
       return PLS_INTEGER,
  MEMBER FUNCTION GetNVarchar2(self IN AnyDataSet, nc OUT NOCOPY NVARCHAR2)
       return PLS_INTEGER,
  MEMBER FUNCTION GetNClob(self IN AnyDataSet, nc OUT NOCOPY NCLOB)
       return PLS_INTEGER,
  /***************************************************************************/
  /* NEWLY ADDED FUNCTIONS IN 10iR1 */
  /***************************************************************************/
  /* Set functions for BFloat, BDouble and UROWID. */
  MEMBER PROCEDURE SetBFloat(self IN OUT NOCOPY AnyDataSet, fl IN BINARY_FLOAT,
                    last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetBDouble(self IN OUT NOCOPY AnyDataSet,
                    dbl IN BINARY_DOUBLE, last_elem IN boolean DEFAULT FALSE),
  MEMBER PROCEDURE SetURowid(self IN OUT NOCOPY AnyDataSet, rid IN UROWID,
                    last_elem IN boolean DEFAULT FALSE),
  /* Get functions for Float, Double and UROWID. */
  MEMBER FUNCTION GetBFloat(self IN AnyDataSet, fl OUT NOCOPY BINARY_FLOAT)
       return PLS_INTEGER,
  MEMBER FUNCTION GetBDouble(self IN AnyDataSet, dbl OUT NOCOPY BINARY_DOUBLE)
       return PLS_INTEGER,
  MEMBER FUNCTION GetURowid(self IN AnyDataSet, rid OUT NOCOPY UROWID)
       return PLS_INTEGER
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ANYDATASET" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
46c2 830
+ytiqHLNxbo1w59Fv8CZACagWmEwg0MTNccK3y/GEv+wUF2JR7jjeYrbTnuQ88rBJtYC1aLT
nW1JB4cSKZjSBb8CS2I4fMrW5t4bt1Lbnp+q1a/80FYz2qysFIPv5LEks8FyctJyT+ewv7/n
Y+GZq1GkrubTAXZHhdUBqElUyFv7cxUUZuNloG3rHQGsNNO5NZ3rKJxgJcr6NuChdYqPxX6W
ugBTOfNjHfNvwoHz/zVeoiI27nTG4+5iNf5PqnK5zFkdSjoc6a/fAG4Sdg6k7V4IpAK9zgio
j3TaR2ssbmYQFqsA9cB7mYuDqonpIdtm7hYCnwCsZjm7jhhIVCHhq4+JZ4moAD/RkBTQDXet
IAqKEywj5BteS2wFqbhiRFcYFtbbS8h6GhQZcSV5qVediFE02JL2QMOGCErxyDTrdyWaAvaq
7kdWt3mxc2IBBEVaXj3rhH/clTfbkZle1fS9yRZm/W6V4Xm4bvFFcHOvrIFQY518i0r5xf6y
+Mfn3o+cUQAs9qEh8cRf0XprXOyXPzwhnP8R8iBDdP/tXOKxmsxZS1WTQJpS67Sia3obsvZk
VfRdl4j6acBZRLCKXOl/dsZ4R7oOVphbQOmAHlI6ejjsx/Zux/ZBll5d+ggS6xTBmwS0gYLG
sf8WwKHMkpCAfHYVytysG0A3ehuy+DdXEsBgf8iOrwhX+i7DFh0iMqPdw66Q+XD/aNx+pItL
t9q0UFO6ABrUJorJEBNu17B737ePv9MY3HprbSHttZSABnz4zRlB/BWIXKUx1XYkk71BAuYN
GBaI87GRB7WFhS4RHw9tK6Oyao23LklNesRGhxBf6r/2Wcsr5BU5o5JJqxtSdISNG9i6c1jb
J6BB+Jo5sVXxtnoznrWy1TF3gg8VUebSAwm4ydV40/8bC0I5s9XzCXW3sSRC2L69tqGR5DS5
qXcVPWGJNQGuakXKOXGgkF5cMCtBf+VcO9riQHHzSNHHK+dL0EBpCuIOKVMyBIdxcKa1iQVs
L8ImNXnt8nyYZeDy7E/LfLGX/6aNQ4ytr3vKcdCAXZgKnmvJ0kQ/YtqEVev6Q0W0WG6gA4vf
qquwbhcu1y9PRwGJ1FmjMYITEPAh4bV5CIBZXYlOE29ePKbZ4YdiahVQHIbkqqlSGeyGaBxd
4JfKMvr/dykhQHCR0HK14fDLIvyKznyKdDv/jn0hMCWXQRnA2JIHc+8aSuw65770gyfYZm5z
VIJ3xJKvG9eKvgCuSKCNXcqkbnehIfVJWBUcmtkwASpJpnKSWCpqAiQJc0f5vQq9F9S2nwt6
4DJrRz824sYWiTEkxdGUwqOTVh/3X7MR/AvQpNSP61qULf1nyVlx642jZ1LEVvZQhJt8CoZ+
vtfYhHdOzOnwaQi67z6ZRWxncJj2Ix6T7NoCRo2XHLDHdqZ+4Wet6F+ihwEfTInNzlHbTAGZ
UpSX41/XXlIzpcmWrpU9IeMs7RTm5ARXHwq1z9HsZfN46FFcGwavXgh6PcOF/WKqagg/9rfn
lxmR0HMzMOw364/iiZz3NRxKUkLpTWpJZvIgWqKJe/LbI0X0cJDEwBya910Tp1RChBfqYbyY
e5yIJRv9n7DTA4Ox3sI7g48xWLt+Uc+6igqYe0hDSJi6U/+kxz0y5fkxq5bblp4whjsw5evi
PneuBjUe6UqdBPbXOO2PO+XdCpe5e1FDZWRq8bP+sAyC4tQxooK8RMHAwFfVxe6edelrY/s7
1T+YUHHwxG5FWLArUGEGk+pqn+46ejVB2J8H4YIZs38L1uYSyZYP6m8pIAIxZ2T8tD3XvWxG
HwW2gwtxrnYLzW0GmxZ3D5TE1MTPqyDzMUoxk57ic9Rgbo/oO6URtyBJyxYd0wc0gJr2zmOY
Mi82twemsW/S8I6zss5jdRb6rEoPbcwFgeGkmHvZYvZRY5gq9/VMrc9R2FGIy8fUt7+rKj/E
yGCbTWW5EC+YuhQ1dsZwkjWjxGPbUwCJub2S6NPNGXBSjIGk//nUvSCd+7Ah6/BiajWUlj2v
4bQlQ8NIQTQ8hfIDYXpcKuCXJeE9J3G3wrLFFVEgneSZxhTqFA==

/
--------------------------------------------------------
--  DDL for Type ANYTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ANYTYPE" 
AS OPAQUE VARYING (*)
USING library DBMS_ANYTYPE_LIB
(

  /* NAME
         BeginCreate()
     DESCRIPTION
         Creates a new instance of ANYTYPE which can be used to create a
         transient type Description.
     PARAMETERS
         typecode - Use a constant from DBMS_TYPES package.
                    Typecodes for  user-defined type:
                     can be  DBMS_TYPES.TYPECODE_OBJECT
                             DBMS_TYPES.TYPECODE_VARRAY or
                             DBMS_TYPES.TYPECODE_TABLE
                    Typecodes for builtin types:
                             DBMS_TYPES.TYPECODE_NUMBER etc.
         atype - AnyType for a transient-type.

     EXCEPTIONS
  */
  STATIC PROCEDURE BeginCreate(typecode IN PLS_INTEGER,
                               atype OUT NOCOPY AnyType),

  /*
     NAME
         SetInfo
     DESCRIPTION
          This procedure sets any additional information required for
          constructing a COLLECTION or builtin type.
          NOTE: It is an error to call this function on an ANYTYPE that
                represents a persistent user defined type.
     PARAMETERS
          self     - The transient ANYTYPE that is being constructed.

          prec, scale (OPTIONAL) - REQUIRED IF TYPECODE REPRESENTS A NUMBER.
                                   Give precision and scale. ignored otherwise.

          len (OPTIONAL) - REQUIRED IF TYPECODE REPRESENTS A RAW, CHAR,
                           VARCHAR, VARCHAR2 types. Gives length.

          csid, csfrm (OPTIONAL) -  REQUIRED IF TYPECODE REPRESENTS Types
                                    requiring character info. For eg: CHAR,
                                    VARCHAR, VARCHAR2, CFILE.

          atype (OPTIONAL)     - REQUIRED IF collection element TYPECODE IS
                                 a user-defined type like TYPECODE_OBJECT
                                 etc. It is also required for a built-in type
                                 that needs user-defined type information
                                 such as TYPECODE_REF. This parameter is not
                                 needed otherwise.

          The following parameters are required for Collection types:

          elem_tc (OPTIONAL)   - Must be of the collection element's typecode
                                 (from DBMS_TYPES package).
          elem_count (OPTIONAL) - Pass 0 for elem_count if the self represents
                                  a nested table (TYPECODE_TABLE). Otherwise
                                  pass the collection count if self represents
                                  a VARRAY.
     EXCEPTIONS
          - DBMS_TYPES.invalid_parameters
            Invalid Parameters (typecode, typeinfo)
          - DBMS_TYPES.incorrect_usage
            incorrect usage (cannot call after calling EndCreate()
                             etc.)
  */
  MEMBER PROCEDURE SetInfo(self IN OUT NOCOPY AnyType,
           prec IN PLS_INTEGER, scale IN PLS_INTEGER,
           len IN PLS_INTEGER,
           csid IN PLS_INTEGER, csfrm IN PLS_INTEGER,
           atype IN ANYTYPE DEFAULT NULL,
           elem_tc IN PLS_INTEGER DEFAULT NULL,
           elem_count IN PLS_INTEGER DEFAULT 0),

  /*
     NAME
          AddAttr
     DESCRIPTION
          This procedure Adds an attribute to an AnyType (of typecode
          DBMS_TYPES.TYPECODE_OBJECT)
     PARAMETERS
          self     - The transient ANYTYPE that is being constructed.
                     Must be of Type DBMS_TYPES.TYPECODE_OBJECT.

          aname (OPTIONAL) - Attribute's name. Could be null.

          typecode - Attribute's typecode. Can be builtin or user-defined.
                     typecode (from DBMS_TYPES package).

          prec, scale (OPTIONAL) - REQUIRED IF TYPECODE REPRESENTS A NUMBER.
                                   Give precision and scale. ignored otherwise.

          len (OPTIONAL) - REQUIRED IF TYPECODE REPRESENTS A RAW, CHAR,
                           VARCHAR, VARCHAR2 types. Gives length.

          csid, csfrm (OPTIONAL) -  REQUIRED IF TYPECODE REPRESENTS Types
                                    requiring character info. For eg: CHAR,
                                    VARCHAR, VARCHAR2, CFILE.

          attr_type (OPTIONAL) - AnyType corresponding to a User defined Type.
                                 This parameter is required if the attribute is
                                 a user defined type.
       EXCEPTIONS
          - DBMS_TYPES.invalid_parameters
            Invalid Parameters (typecode, typeinfo)
          - DBMS_TYPES.incorrect_usage
            incorrect usage (cannot call after calling EndCreate()
                             etc.)
  */
  MEMBER PROCEDURE AddAttr(self IN OUT NOCOPY AnyType,
           aname IN VARCHAR2,
           typecode IN PLS_INTEGER,
           prec IN PLS_INTEGER, scale IN PLS_INTEGER,
           len IN PLS_INTEGER,
           csid IN PLS_INTEGER, csfrm IN PLS_INTEGER,
           attr_type IN ANYTYPE DEFAULT NULL),


  /*
     NAME
          EndCreate
     DESCRIPTION
          Ends Creation of a transient AnyType. Other creation functions cannot
          be called after this call.
  */
  MEMBER PROCEDURE EndCreate(self IN OUT NOCOPY AnyType),

  /* NAME
         GetPersistent()
     DESCRIPTION
        This function is desupported. Use GetANYTypeFromPersistent().
  */
  STATIC FUNCTION GetPersistent(schema_name IN VARCHAR2,
                      type_name IN VARCHAR2,
                      version IN varchar2 DEFAULT NULL) return AnyType,

/* ANYTYPE ACCESSOR FUNCTIONS */

  /*
     NAME
          GetInfo
     DESCRIPTION
          Get the Type Information for the ANYTYPE

     PARAMETERS
          prec, scale  - IF TYPECODE REPRESENTS A NUMBER.
                         Give precision and scale. ignored otherwise.

          len  - IF TYPECODE REPRESENTS A RAW, CHAR,
                 VARCHAR, VARCHAR2 types. Gives length.

          csid, csfrm -  IF TYPECODE REPRESENTS Types
                         requiring character info. For eg: CHAR,
                         VARCHAR, VARCHAR2, CFILE.
          schema_name, type_name, version - Type's schema (if persistent),
                                            typename and version.

          numelems - if self is a VARRAY, this gives the varray count.
                  if self is of TYPECODE_OBJECT, this gives the number of
                  attributes.

     RETURNS
          The typecode of self.

     EXCEPTIONS
          - DBMS_TYPES.invalid_parameters
            Invalid Parameters (position is beyond bounds or
                                the AnyType is not properly Constructed).)
  */
  MEMBER FUNCTION GetInfo (self IN AnyType,
       prec OUT PLS_INTEGER, scale OUT PLS_INTEGER,
       len OUT PLS_INTEGER, csid OUT PLS_INTEGER,
       csfrm OUT PLS_INTEGER,
       schema_name OUT VARCHAR2, type_name OUT VARCHAR2, version OUT varchar2,
       numelems OUT PLS_INTEGER)
                 return PLS_INTEGER,


  /*
     NAME
          GetAttrElemInfo
     DESCRIPTION
          Gets the Type Information for an attribute of the
          type (if it is of TYPECODE_OBJECT)
          Gets the Type Information for a collection's element type if the
          self parameter is of a collection type.
     PARAMETERS
          position  - If self is of TYPECODE_OBJECT, this gives the attribute
                      position (starting at 1). It is ignored otherwise.

          prec, scale  - IF attribute/collection element TYPECODE
                         REPRESENTS A NUMBER. gives precision and scale.
                         ignored otherwise.

          len  - IF attribute/collection element TYPECODE REPRESENTS A RAW,
                 CHAR, VARCHAR, VARCHAR2 types. Gives length.

          csid, csfrm -  IF attribute/collection element TYPECODE REPRESENTS
                         Types requiring character info. For eg: CHAR,
                         VARCHAR, VARCHAR2, CFILE, gives charset id etc.

          attr_elt_type - IF attribute/collection element TYPECODE REPRESENTS
                         a user-defined type, this returns the ANYTYPE
                         corresponding to it. User can subsequently describe
                         the attr_elt_type.
          aname  - Attribute name (if it is an attribute of an object type.
                   NULL otherwise.

     RETURNS
          The typecode of the attribute or collection element.

     EXCEPTIONS
          - DBMS_TYPES.invalid_parameters
            Invalid Parameters (position is beyond bounds or
                                the AnyType is not properly Constructed).)
  */
  MEMBER FUNCTION GetAttrElemInfo (self IN AnyType, pos IN PLS_INTEGER,
       prec OUT PLS_INTEGER, scale OUT PLS_INTEGER,
       len OUT PLS_INTEGER, csid OUT PLS_INTEGER, csfrm OUT PLS_INTEGER,
       attr_elt_type OUT ANYTYPE, aname OUT VARCHAR2) return PLS_INTEGER

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."ANYTYPE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
10c4 3fe
lUg7qCXCfHtNkyPVt2nBvumx8Wwwgz2cr8AFyi9AEjNeil1dR31QGt4Shb1rDddfNqtn3s8l
0lD2sAeHmzNEFJHIRCslyfGSyC2cVUQzmijjImHnY01KZz8iKbAPJKlN1zlHgN5RiAIrnhhc
SfAfuYiw0/TUO984w8PnX4S6CkFS8BKJAm1HP+OyRLPej6wYPEfZ0Dz1zeZY4c93Fq0mN7c5
7vz4uxPVTZM+9HrmXN/lLB0jC0YgWSypnoL4jJ+9o2YudfoOYYy+qd4tTEK63clSNV/qX9Ni
FBYeIQTXYS6yNls1WLUiSkyaKFwnSz7MOVwJTYia9DsVIxcKx7zrTVo7onuWZhby/H7e9l2+
OOVUMqeJ5ZB+wMy8Lz+Qae5K9Q2TP+qx90k8tNIjvLmZ+cP1cbDmIuhDnXO6OjvTapq+l/9h
FptYokxCXjAtBnbc1QEH7X7uznEN4jTVYDpRIdzCSJKn3GWFfaeGlPDTkD6jVp/O8W5Ikrdh
k/41LgMTFOca5eM8wGLn2yl55BzjGltmhq2xbni7nmxi+HbcKZ+10jzNIudroJHPD1nCovQG
HTIGCzVfv/CXGgkJmN1V0q3dwLDvZNT2f1Ue3q+7K55Ihk9iRbDHNEe/pLDc5AD8PBRw8u+x
uukotMgiDI901D3/KJ+rr4SxdTbITdqtOPHY68GqCbBwsLyVhlWw7D4ZU9CyDPdt0lylUrDl
XVHUl0eDn6DRJNxANbHYUphAJQVbnlnXeyTwpEVh1h/LJb5CtqUjbwalWel0ouhghC7YcncB
NZULmGQRkYEpMLG0ugzXwRPslkts/aXZHpBHtR7zq0XRDpTsq5t96qDLU3Z+NcJc5+ilmU5x
YMD8ZsEkc5d63cKmv7CGQr0JEigxvZtL5tV3MfhdMr28qeKYJC08c9LQQQ9OznXnvS7hU1qP
scEvznE2lQ72og5poQmcpV9ShfGeIPQnFMx/Xn4BtNkc8ai4XeGg9o9/rmT4KKqmFJK9vQ==


/
--------------------------------------------------------
--  DDL for Type AQ$_AGENT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_AGENT" 
                                                                      
AS OBJECT
( name          varchar2(30), -- M_IDEN, name of a message producer or consumer
  address       varchar2(1024),           -- address where message must be sent
  protocol      number)                -- protocol for communication, must be 0
 alter type     "SYS"."AQ$_AGENT" modify attribute
           (name varchar2(512)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_BND
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_BND" FORCE AS OBJECT (
   dtype        PLS_INTEGER,        /* data type of bind variable
                                       0 - VARCHAR2
                                       1 - NUMBER
                                       2 - RAW
                                       3 - TIMESTAMP WITH TIMEZONE
                                       4 - UROWID
                                                                  */
   bmode         PLS_INTEGER,               /* bind mode (IN|OUT)
                                               0 - IN, 1 - OUT    */

   sz            PLS_INTEGER,       /* Maximum size of data buffer
                                      in case of OUT bind         */

   /* Depending the datatype set in dtype, only one of the following
    * fields is used at any given point.
    */
   str_val      VARCHAR2(32767),
   num_val      NUMBER,
   raw_val      RAW(2000),
   tm_val       TIMESTAMP WITH TIME ZONE,
   urowid_val   UROWID,
   lraw_val     LONG RAW(32767),

   /* Constructors overloaded for different data types
    *
    * PARAMETERS  TO CONSTRUCTOR METHODS:
    *
    *   xxx_val   - Data value of the bind variable
    *   bmode     - Bind mode (IN|OUT)
    *                 0 - IN, 1 - OUT
    *   size      - Maximum size of data buffer in case of out bind
    *               Used oly for constructor methods of VARCHAR2, RAW, LONG RAW types
    */

   CONSTRUCTOR FUNCTION aq$_bnd(str_val VARCHAR2, bmode PLS_INTEGER DEFAULT 0, sz PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION aq$_bnd(num_val NUMBER, bmode PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION aq$_bnd(raw_val RAW, bmode PLS_INTEGER DEFAULT 0, sz PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION aq$_bnd(tm_val TIMESTAMP WITH TIME ZONE, bmode PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION aq$_bnd(urowid_val UROWID, bmode PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION aq$_bnd(lraw_val LONG RAW, bmode PLS_INTEGER DEFAULT 0, sz PLS_INTEGER DEFAULT 0) RETURN SELF AS RESULT

) NOT PERSISTABLE;
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_BND" AS

CONSTRUCTOR FUNCTION aq$_bnd(str_val VARCHAR2, bmode PLS_INTEGER DEFAULT 0,
                             sz PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 0;
  SELF.bmode := bmode;
  SELF.sz := sz;
  SELF.str_val := str_val;
  RETURN;
END;

CONSTRUCTOR FUNCTION aq$_bnd(num_val NUMBER, bmode PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 1;
  SELF.bmode := bmode;
  SELF.sz := 0;
  SELF.num_val := num_val;
  RETURN;
END;

CONSTRUCTOR FUNCTION aq$_bnd(raw_val RAW, bmode PLS_INTEGER DEFAULT 0,
                             sz PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 2;
  SELF.bmode := bmode;
  SELF.sz := sz;
  SELF.raw_val := raw_val;
  RETURN;
END;

CONSTRUCTOR FUNCTION aq$_bnd(tm_val TIMESTAMP WITH TIME ZONE,
                             bmode PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 3;
  SELF.bmode := bmode;
  SELF.sz := 0;
  SELF.tm_val := tm_val;
  RETURN;
END;

CONSTRUCTOR FUNCTION aq$_bnd(urowid_val UROWID, bmode PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 4;
  SELF.bmode := bmode;
  SELF.sz := 0;
  SELF.urowid_val := urowid_val;
  RETURN;
END;

CONSTRUCTOR FUNCTION aq$_bnd(lraw_val LONG RAW, bmode PLS_INTEGER DEFAULT 0,
                             sz PLS_INTEGER DEFAULT 0)
                     RETURN SELF AS RESULT IS
BEGIN
  SELF.dtype := 5;
  SELF.bmode := bmode;
  SELF.sz := sz;
  SELF.lraw_val := lraw_val;
  RETURN;
END;

END;

/
--------------------------------------------------------
--  DDL for Type AQ$_BND_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_BND_ARRAY" FORCE IS VARRAY(64) OF (aq$_bnd) NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type AQ$_CACHE_MSGBM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_CACHE_MSGBM" FORCE
AS OBJECT (
  msgid         RAW(16),
  bitmap        RAW(256),
  lck_bitmap    RAW(256),
  correlation   VARCHAR2(128),
  priority      NUMBER,
  state         NUMBER,
  enq_time      TIMESTAMP(6),
  delivery_time TIMESTAMP(6),
  expiration    TIMESTAMP(6)
 ) NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type AQ$_DEQUEUE_HISTORY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_DEQUEUE_HISTORY" 
                                                                      
AS OBJECT
( consumer              varchar2(30),                    -- identifies dequeuer
  transaction_id        varchar2(22),     -- M_LTID, transaction id of dequeuer
  deq_time              date,                                -- time of dequeue
  deq_user              number,         -- user id of client performing dequeue
  remote_apps           varchar2(4000),        -- string repn. of remote agents
  agent_naming          number,            -- how was the message sent to agent
  propagated_msgid      raw(16))                  -- message id in remote queue
 alter type     "SYS"."AQ$_DEQUEUE_HISTORY" modify attribute
           (consumer varchar2(512)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_DESCRIPTOR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_DESCRIPTOR" AS OBJECT (
        queue_name       VARCHAR2(65),                -- name of the queue
        consumer_name    VARCHAR2(30),                -- name of the consumer
        msg_id           RAW(16),                     -- message identifier
        msg_prop         msg_prop_t,                  -- message properties
        gen_desc         sys.aq$_ntfn_descriptor,     -- generic descriptor
        msgid_array      sys.aq$_ntfn_msgid_array,    -- grp ntfn msgid list
        ntfnsRecdInGrp   NUMBER)                      -- ntfns recd in grp
 alter type     "SYS"."AQ$_DESCRIPTOR" modify attribute
           (queue_name varchar2(261),
            consumer_name varchar2(512)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_EVENT_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_EVENT_MESSAGE" 
AS OBJECT (
       sub_name            VARCHAR2(128),        -- name of the subscription
       sub_namespace       NUMBER,              -- namespace of the subscription
       payloadt            NUMBER,              -- payload type
       payload             RAW(2000),           -- message payload
       queue_name          VARCHAR2(65),        -- name of the queue
       msg_id              RAW(16),             -- message identifier
       consumer_name       VARCHAR2(30),        -- name of the consumer
       priority            NUMBER,              -- priority
       delay               NUMBER,              -- delay
       expiration          NUMBER,              -- expiration
       attempts            NUMBER,              -- number of attempts
       enqueue_time        DATE,                -- time of enqueue
       state               NUMBER,              -- state
       exception_queue     VARCHAR2(51),        -- exception queue
       correlation         VARCHAR2(128),       -- correlation
       original_msgid      RAW(16),             -- original message id
       agent_name          VARCHAR2(30),        -- sender name
       agent_address       VARCHAR2(1024),      -- sender address
       agent_protocol      NUMBER,              -- sender protocol
       recipient_list      SYS.AQ$_RECIPIENTS,  -- recipient list
       xmlpayload          VARCHAR2(4000),      -- payload in xml, if reqd.
       pblob               BLOB,                -- blob for storing raw payload
       pdb                 NUMBER)
                                                -- for 11.0 compatible
 alter type     "SYS"."AQ$_EVENT_MESSAGE" modify attribute
           (sub_name varchar2(512),
            queue_name varchar2(261),
            consumer_name varchar2(512),
            exception_queue varchar2(128),
            agent_name varchar2(512))
            CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_HISTORY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_HISTORY" 
                                                                      
AS VARRAY(1024) OF sys.aq$_dequeue_history

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_ARRAY_ERROR_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_ARRAY_ERROR_INFO" 
                                                                      
as object
(
   error_position    int,
   error_no          int,
   error_msg         varchar2(4000)
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_ARRAY_ERRORS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_ARRAY_ERRORS" 
                                                                      
as varray(2147483647) of aq$_jms_array_error_info;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_ARRAY_MSGID_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_ARRAY_MSGID_INFO" 
                                                                      
as object
(
   msgid    raw(16)
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_ARRAY_MSGIDS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_ARRAY_MSGIDS" 
                                                                      
as varray(2147483647) of raw(16);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_BYTES_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_BYTES_MESSAGE" 
                                      
as object
(
  header     aq$_jms_header,
  bytes_len  int,
  bytes_raw  raw(2000),
  bytes_lob  blob,
  STATIC FUNCTION construct RETURN aq$_jms_bytes_message,

  --
  -- set_bytes sets payload in RAW into bytes_raw if the length of
  -- payload is <= 2000, otherwise into bytes_lob.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_bytes ( payload IN RAW ),

  --
  -- set_bytes sets payload in blob in bytes_lob.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_bytes ( payload IN BLOB ),

  --
  -- get_bytes puts bytes_raw into payload if it is not null,
  -- or transfers bytes_lob in blob into payload in RAW if the
  -- length of bytes_lob is =< 32767 (2**16 -1).
  -- Maximum length of raw in PL/SQL is 32767.
  --
  -- @param payload (OUT)
  --
  -- @throws -24190 if bytes_raw is null and
  -- the length of bytes_lob is > 32767.
  --
  MEMBER PROCEDURE get_bytes ( payload OUT RAW ),

  --
  -- get_bytes puts bytes_lob into payload if it is not null,
  -- or transfers bytes_raw in RAW into payload in blob.
  --
  -- @param payload (OUT)
  --
  MEMBER PROCEDURE get_bytes ( payload OUT NOCOPY BLOB ),
 -- *******************************************
  -- The following are common procedures of aq$_jms_stream_message,
  -- aq$_jms_bytes_message and aq$_jms_map_message types to synchronize
  -- the data between JAVA stored procedure and PL/SQL.
  -- *******************************************

  --============================================
  -- Get the JAVA exception thrown during the previous failure.
  -- Only one JAVA exception is recorded for a session. If the
  -- exception is not fetched in time, it might be overwritten
  -- by the exception thrown in next failure.

  STATIC FUNCTION get_exception
  RETURN AQ$_JMS_EXCEPTION,


  --============================================
  -- Clean all the messages in the JVM session memory.
  --

  STATIC PROCEDURE clean_all,


  --============================================
  -- Populate the data at JAVA stored procedure with the data at PL/SQL side.
  --
  -- Underlying, it takes the RAW/BLOB stored in PL/SQL aq$_jms_bytes_message
  -- to construct a JAVA object (for aq$_jms_bytes_message is DataInputStream)
  -- which is stored in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- The prepare procedure for aq$_jms_bytes_message sets the message access mode
  -- to MESSAGE_ACCESS_READONLY. Later calls of write_XXX procedure raise ORA-24196 error.
  -- User can call clear_body procedure to set the message access mode to
  -- MESSAGE_ACCESS_WRITEONLY.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  -- Raise ORA-24199: JAVA store procedure message store overflow.

  MEMBER FUNCTION prepare (id IN PLS_INTEGER)
 RETURN PLS_INTEGER,


  --============================================
  -- Set the data at JAVA stored procedure as empty payload.
  --
  -- Underlying, it initializes a new DataOutputStream object and set it to
  -- the static varaible in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- The clear_body procedure for aq$_jms_bytes_message sets the message access mode
  -- to MESSAGE_ACCESS_WRITEONLY. Later calls of read_XXX procedure raise ORA-24196 error.
  -- User can call reset procedure or prepare procedure to set the message access mode
  -- to MESSAGE_ACCESS_READONLY. Note the difference between prepare procedure and
  -- reset procedure.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  -- Raise ORA-24199: JAVA store procedure message store overflow.

  MEMBER FUNCTION clear_body (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Get the current message access mode of this message
  -- The result will be either dbms_aqjms.MESSAGE_ACCESS_WRITEONLY or
  -- dbms_aqjms.MESSAGE_ACCESS_READONLY.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_mode (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,
--============================================
  -- Reset reposition the bytes to the begining for reading.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- The reset procedure for aq$_jms_bytes_message sets the message access mode
  -- to MESSAGE_ACCESS_READONLY. Later calls of write_XXX procedure raise ORA-24196 error.
  -- User can call clear_body procedure to set the message access mode to
  -- MESSAGE_ACCESS_WRITEONLY.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE reset (id IN PLS_INTEGER),


  --============================================
  -- Flush the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it update the data at PL/SQL side to the payload stored at
  -- the JAVA stored procedure side.
  --
  -- The flush procedure for aq$_jms_bytes_message does not affect current message access
  -- mode. User can continue to call procedures appropriate to the current mode.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE flush (id IN PLS_INTEGER),


  --============================================
  -- clean the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it close and clean upthe DataInputStream or DataOutputStream
  -- at the JAVA stored procedure side corresponding to the operation id.
  -- It is very import to call this procedure to avoid memeory leak!
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE clean (id IN PLS_INTEGER),
--*******************************************
  -- JMS operations member functions and procedures
  --*******************************************

  --============================================
  -- Read a boolean value from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_boolean (id IN PLS_INTEGER)
  RETURN BOOLEAN,


  --============================================
  -- Read a byte from the bytes message.
  --
  -- The function guarantees that the returned value is in the JAVA byte value range.
  -- This also means if this value is issued with a write_byte function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_byte (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a byte array from the bytes message.
  --
  -- The function read length of the bytes from bytes message stream into value.
  -- It returns the total number of bytes read or -1 when there is no more data
  -- to be read from the bytes stream.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the bytes read.
  --  length - the length of bytes to read.
-- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_bytes (id IN PLS_INTEGER, value OUT NOCOPY BLOB, length IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a char from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_char (id IN PLS_INTEGER)
  RETURN CHAR,


  --============================================
  -- Read a double from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_double (id IN PLS_INTEGER)
  RETURN DOUBLE PRECISION,

  --============================================
  -- Read a float from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_float (id IN PLS_INTEGER)
RETURN FLOAT,


  --============================================
  -- Read a int from the bytes message.
  --
  -- The function guarantees that the returned value is in the JAVA int value range.
  -- This also means if this value is issued with a write_int function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_int (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a long from the bytes message.
  --
  -- The function guarantees that the returned value is in the JAVA long value range.
  -- This also means if this value is issued with a write_long function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_long (id IN PLS_INTEGER)
  RETURN NUMBER,


  --============================================
  -- Read a short from the bytes message.
  --
  -- The function guarantees that the returned value is in the JAVA short value range.
  -- This also means if this value is issued with a write_short function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
--  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_short (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a unsigned byte from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_unsigned_byte (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a unsigned short from the bytes message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_unsigned_short (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a String from the bytes message.
  --
 -- The function reads a string that has been encoded using UTF-8 fromat within the bytes messaeg.
  -- It returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  value - the UTF string that is read.
  --
  -- Raise ORA-24196: The bytes message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE read_utf (id IN PLS_INTEGER, value OUT NOCOPY CLOB),


  --============================================
  -- Write a boolean to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the boolean value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_boolean (id IN PLS_INTEGER, value IN BOOLEAN),


  --============================================
  -- Write a byte to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_byte (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a byte array to the bytes message.
  --
  -- This procedure takes a RAW type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
 -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (id IN PLS_INTEGER, value IN RAW),


  --============================================
  -- Write a byte array to the bytes message.
  --
  -- This procedure takes a BLOB type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (id IN PLS_INTEGER, value IN BLOB),


  --============================================
  -- Write a portion of byte array to the bytes message.
  --
  -- This procedure takes a RAW type.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the bytes message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (
         id        IN      PLS_INTEGER,
         value     IN      RAW,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),


  --============================================
  -- Write a portion of byte array to the bytes message.
  --
-- This procedure takes a BLOB type.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the bytes message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (
         id        IN      PLS_INTEGER,
         value     IN      BLOB,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),

  --============================================
  -- Write a char to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the char value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_char (id IN PLS_INTEGER, value IN CHAR),


  --============================================
  -- Write a double to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the double value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_double (id IN PLS_INTEGER, value IN DOUBLE PRECISION),


  --============================================
  -- Write a float to the bytes message.
  --
 -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the float value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_float (id IN PLS_INTEGER, value IN FLOAT),


  --============================================
  -- Write a int to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the int value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_int (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a long to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the long value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_long (id IN PLS_INTEGER, value IN NUMBER),


  --============================================
  -- Write a short to the bytes message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the short value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
MEMBER PROCEDURE write_short (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a String to the bytes message.
  --
  -- This procedure writes a VARCHAR2 to the bytes message using UTF-8 encoding.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the string value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_utf (id IN PLS_INTEGER, value IN VARCHAR2),


  --============================================
  -- Write a String to the bytes message.
  --
  -- This procedure writes a CLOB to the bytes message using UTF-8 encoding.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the string value to be written. The value is copied into the bytes message.
  --
  -- Raise ORA-24196: The bytes message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_utf (id IN PLS_INTEGER, value IN CLOB),


  --*******************************************
  -- The following are JMS header related procedures
  --*******************************************

  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),
MEMBER PROCEDURE clear_properties ,

  MEMBER PROCEDURE set_boolean_property (
                property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),

  MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),

  MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,

  MEMBER FUNCTION get_type RETURN VARCHAR,

  MEMBER FUNCTION get_userid RETURN VARCHAR,

  MEMBER FUNCTION get_appid RETURN VARCHAR,

  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  MEMBER FUNCTION get_groupseq RETURN int,

  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,

  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,
  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
  RETURN   FLOAT,

  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_BYTES_MESSAGE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
5f12 be5
V2oTwJHeQbi6RzHPzGn7ApJF4OUwg81xuiAF344ZA6pELJ7DOaDK+kCUuuzhwlnaq5GhY01h
P9N7DgR8DiiE/sKqJBkg02yS01yHdjb0YqSbz8HPB8SE9DAPNUvFsRKlOrvqzQ8PnQ2q5Phy
nCDNsZaavBD5Tpla/JXhqatJVwyv6D4Jbo1EWtlR1E2hf2cveE2m+vjqzbuYRUzNf9gFpNge
kZmhr9gbqiu4E5RdJASJSnVGOu+VQXDCQBbF7HrQr86aAWgmKTxFtWe5auBzZ2KGndpTujU2
xcPouFXK5yfjrXsvN8UxwQHCOZP7aZvzVpjJAf1e2Mmj3dOPSVQEaVMNrVbdINCPb3r1II3V
I22nuRka5RJIwNCb1Xxk7qz5MPXfV7A9aMhkuuSOvd0MzFPKUHgomXnI0fgz82iaGRl7Gzo1
uuMCqx0GTUwePUpcz7dmdXDj7uLFzKwz875g4rCPCJA8HNYhoU/K7WDm09GYDc+iiEDbDhkl
kFTMs8TVE+H9FUulmZwTsr2Ixc/BH6MqE7L0ZWZdMnNSOL5RFDAGm9JL0qKHnD98jpwcAhga
YttyHJzyiL0KDYhZ5mMHRaVaBCgdpB2XvtmE7EABblWgrIwRCoxaYIAxcLDHhlf6DX2w+Hid
NDjK+umL/tjduJmzhMS2d93eNI1Tlosa3OCp0+rRfIgbYJL291SSC1o9DpgdhwMW6WYHWD15
yytfqX19ItbVe7rQryRi1zkRkvdVXHjNOcZW5f4ymfPFs7Lywqsluxq6Q5xRLLuqvPiNX/dk
3vYjO42FyMLlIXflhYr07VBN1Zeg2DPtTHWeCshNnoiCkYIkydsEuWZBQjR9KdWs/fKwvvMI
SNCGS556EBj8w9sgcmjIm3QkY0vgmm+QoU9FSfobMusWfuvAsj7xNEjwy0Boc8MywUblb9GE
f7cJ9khtTNa5UXQAwgUOMvM6/jrwAtpm8gtcHgkoJGCUIJr37iWl0jDa6wIA1hNlhvNoWFyZ
H/z33Q7caO+p7YapDlrElSEHobMbQhzUNQ5bQjAmRYw+aOgVCdJ4xXTVNgpGdasBfhiRVKB3
f95xsvDU4T9+Aw1+KknOoaYUzuDM3tgFQnRH836sj7fz1KkwH1oj+1paYGK6eP88r6uM7oaT
I7efANoYhqIPM75f9Vje8iu0ca/j6vTqZe3DV4Woy0R26ivPWpt+13MZCAmmByWCXzVqyKHe
IdI5GssvGu8SJLdbgQ0D79aTby5QQGAQNPoTkiZyxlnkwu1Hfm3SEWfB95oXcARjN7KBtdlp
F6cuiPw8iYOkLH0JiXSRQ6mY6epsRqzGg0DFJ/QDqxa8R7woZuKPWjpNSFQvmOk8vdyjNGQO
9RlGtkJqLej43d1fGWL+EWrT6d+9WPj4K/v1AP2ny8Cs9tASFyyPGiZ2O1y0wJOGbqQLg19r
5+/mt//yIeUHuEoeHPEL3T7Awn9/j76gTkA26ea2uHNeXOXqREfyFMWLHD6K7yiORA97lqc5
2VCP1LNxX/EQyGGIPBMpdrHc7A6DyhEaU/U1rr/S5LMWR3R0ldI+NRkpE033l0ZglI1cUoSd
or/ZDOekOY1gSt9wJSKiCrIUSEzfCs9+Gi/mlKzeKyzIfYZDNtBIbB/fyXVhdF+rcX4J/y6R
8TIizXaPELecvRz2LVkWiX4bVgVW+MA4dP05dC9HGhtDsd2UWZY4yV9o79Qjm+kylx96c17J
dFBWAN9ss57qcJqQnJWfXwFInxavoGCVpenRLA1EHV0Ja6FYPU3hJjtP8kZynT8LPfKslsT7
/cl0S0caG2Mx3ZSFx153MWGpsYGSKR4y2Y1Oh1PVTbHJPyOCxJCtmDNIue/M/AgbVgu3JbI3
UFUo3duBrDrm02LbiM8tfujaitjyg9flGsbJXCW7p1yI9HQz9SXdP6l00FnNW1aW9YSpER7o
UB8ArnUzb2VGYphabmgy033i281SN5e+WLs5AnEvrAjO/E/gBK8yrdo/gJWzf35y4JyPfEoe
OPEphAdVSdnwBuhVxC348fu7JISHvudgogNVWzX8QiLOWlSSzC6BRtPpXUjJ29S3pcX7UTYp
0fkVENN3XventhN/c8CiiunE3cseaArAH8k/YrlWN6DCT+mdYCVtGBRyHOyzzAn0Hy7og4cT
yRdibtq73+yvQZj7YTaxrStQdvZRAA24YRATFzkxzxN98rgvr+uKJgJOBZ0Sn0wWkBUIw/0n
7lYSYXJ07L5C6kBqBEGR6mJuhw9Ic4NfrqhC7BQSV9lqOvXAgYSsfdgI+em2VrbNxxPf0MKc
7CZr1ce2ZRftnXy4I0SsXLzGbONdW1jWyqsgfdnt+m9vU7VWmT/LXyAfgGi8f6BabABJVuNF
43hj4IYaiMxHqkdfV645dpIVdJVg+OkvLZ2fGYD1AHB3zj9qAGF0T5yGKtvASUTZLwcckOt3
L/fflPS1nHDvB8UvB4NYw5Qqt7WYdNGIK0pXd5dixf3JsOR8qtVECfTOygz2zod18iQxeYnR
gcknYvsKaZYdDxmEYjqHNUaCVL8706txr1CGA85K6FZTW1UdvF07YVqfSwUj4Kr793TqWLgt
HyIkJ3GWoqfXLXlQqEm3LgaxQkCYAfmTdpdPR0K+HA3NJG0MKev6lrFr6IEXUkkSFDCeqpuV
c3RMJ0KPViJDIPJZ7sO8HXwkT4McV21elR7pXjA9VagTa9akIG4XSxUWE02Cdbs2mlIV90oN
3I/zCvkCx0BjkFilQd7VS4iUN3wN9UxVsyZxLFHQQ9MViQhDeYBV+5fb8SJZpLrJQVHwZNhq
ifQNGT78XeH+pgKRDT2zdQKV9FYs6DuYQavei9kCHdmtdpHng6XCbEs1rdmJcFNF8zZ7wHA1
L+c9TKZ6LDxrJp/KVBInc89pc7e0Zw7/GoHnGjP444RwW+gHNxFVKY/zuDt4DgdQyy404e6f
G6OAj4HtJiQ2ELjytoNoaD5H87QofTxbSZk5kZL+B7WmKY8zrA==

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_BYTES_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_BYTES_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_bytes_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_EXCEPTION
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_EXCEPTION" 
                                      
as object
(
  id          number, -- reserved for later use
  exp_name    varchar(200),
  err_msg     varchar(500),
  stack       varchar(4000)
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_HEADER
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_HEADER" 
                                      
as object
(
  replyto     sys.aq$_agent,
  type        varchar(100),
  userid      varchar(100),
  appid       varchar(100),
  groupid     varchar(100),
  groupseq    int,
  properties  aq$_jms_userproparray,
   --
  -- lookup_property_name checks whether new_property_name has existed
  -- in the properties.
  --
  -- @param new_property_name (IN)
  --
  -- @throws -24191 if the property name  has existed
  -- @throws -24192 if the property name  is null
  --
  MEMBER PROCEDURE lookup_property_name (new_property_name IN VARCHAR ),

  --
  -- set_replyto sets replyto which corresponds to JMSReplyTo
  --
  -- @param replyto (IN)
  --
  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  --
  -- set_type sets JMS type which can be any text, which
  -- corresponds to JMSType
  --
  -- @param type (IN)
  --
  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  --
  -- set_userid sets userid which corresponds to JMSXUserID
  --
  -- @param userid (IN)
  --
MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  --
  -- set_appid sets appid which corresponds to JMSXAppID
  --
  -- @param appid (IN)
  --
  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  --
  -- set_groupid sets groupid which corresponds to JMSXGroupID
  --
  -- @param groupid (IN)
  --
  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  --
  -- set_groupseq sets groupseq which corresponds to JMSXGroupSeq
  --
  -- @param groupseq (IN)
  --
  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),

  --
  -- clear_properties nukes properties.
  --
  MEMBER PROCEDURE clear_properties ,

  --
  -- set_boolean_property checks whether property_name is null or
  -- has existed. If not, it translates property_value into
  -- the NUMBER type since Oracle RDBMS doesnt know BOOLEAN.
  --
  -- @param property_name (IN), property_value (IN)
--
  MEMBER PROCEDURE set_boolean_property (
                property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),

  --
  -- set_byte_property checks whether property_name is null or
  -- has existed. If not, it checks whether property_value
  -- is within -128 to 127 (8-bits) because both PL/SQL and Oracle
  -- RDBMS dont have the type byte.
  --
  -- @param property_name (IN), property_value (IN)
  --
  -- @throws -24193 if the property value excceeds the valid range
  --
  MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  --
  -- set_short_property checks whether property_name is null or
  -- has existed. If not, it checks whether property_value
  -- is within -32768 to 32767 (16-bits) because both PL/SQL
  -- and Oracle RDBMS dont have the type short.
  --
  -- @param property_name (IN), property_value (IN)
  --
  -- @throws -24193 if the property value excceeds the valid range
  --
  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  --
  -- set_int_property checks whether property_name is null or
  -- has existed. If not, it checks whether property_value
  -- is within -2147483648 to 2147483647 (32-bits) because in
  -- both PL/SQL and Oracle RDBMS the type int (or INTEGER) is
  -- 38 bit.
  --
  -- @param property_name (IN), property_value (IN)
  --
  -- @throws -24193 if the property value excceeds the valid range
  --
  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),
--
  -- set_long_property checks whether property_name is null or
  -- has existed. If not, it stores the property_value.
  -- In Java the type long is 64-bit long. In
  -- both PL/SQL and Oracle RDBMS the type NUMBER is
  -- 38 bit. So there is no need to check the range.
  --
  -- @param property_name (IN), property_value (IN)
  --
  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  --
  -- set_float_property checks whether property_name is null or
  -- has existed. If not, it stores the property_value.
  --
  -- @param property_name (IN), property_value (IN)
  --
  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  --
  -- set_double_property checks whether property_name is null or
  -- has existed. If not, it stores the property_value.
  --
  -- @param property_name (IN), property_value (IN)
  --
  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  --
  -- set_string_property checks whether property_name is null or
  -- has existed. If not, it stores the property_value.
  --
  -- @param property_name (IN), property_value (IN)
  --
  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),

  --
  -- get_replyto returns replyto which corresponds to JMSReplyTo.
  --
  -- @return sys.aq$_agent
  --
  MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,
 --
  -- get_type returns type which corresponds to JMSType.
  --
  -- @return VARCHAR
  --
  MEMBER FUNCTION get_type RETURN VARCHAR,

  --
  -- get_userid returns userid which corresponds to JMSXUserID.
  --
  -- @return VARCHAR
  --
  MEMBER FUNCTION get_userid RETURN VARCHAR,

  --
  -- get_appid returns appid which corresponds to JMSXAppID.
  --
  -- @return VARCHAR
  --
  MEMBER FUNCTION get_appid RETURN VARCHAR,

  --
  -- get_groupid returns groupid which corresponds to JMSXGroupID.
  --
  -- @return VARCHAR
  --
  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  --
  -- get_groupseq returns groupseq which corresponds to JMSXGroupSeq.
  --
  -- @return int
  --
  MEMBER FUNCTION get_groupseq RETURN int,

  --
  -- get_boolean_property returns a BOOLEAN value if it can find
  -- property_name and its java_type is BOOLEAN, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return BOOLEAN
  --
  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,
 --
  -- get_boolean_property_as_int returns 1 (for TRUE) and 0 (for FALSE)
  -- value if it can find property_name and its java_type is BOOLEAN,
  -- and returns a NULL otherwise.
  --
  -- @param property_name (IN)
  --
  -- @return int
  --
  MEMBER FUNCTION get_boolean_property_as_int ( property_name   IN   VARCHAR)
  RETURN   int,

  --
  -- get_byte_property returns a "byte" value if it can find
  -- property_name and its java_type is byte, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return int
  --
  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,

  --
  -- get_short_property returns a "short" value if it can find
  -- property_name and its java_type is short, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return int
  --
  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
  RETURN   int,

  --
  -- get_int_property returns a int value if it can find
  -- property_name and its java_type is int, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return int
  --
  MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,

  --
  -- get_long_property returns a int value if it can find
  -- property_name and its java_type is long, and returns a NULL
  -- if it cannot find.
 --
  -- @param property_name (IN)
  --
  -- @return NUMBER
  --
  MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  --
  -- get_float_property returns a FLOAT value if it can find
  -- property_name and its java_type is float, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return FLOAT
  --
  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
  RETURN   FLOAT,

  --
  -- get_double_property returns a DOUBLE PRECISION value if it can find
  -- property_name and its java_type is double, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return DOUBLE PRECISION
  --
  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  --
  -- get_string_property returns a varchar value if it can find
  -- property_name and its java_type is string, and returns a NULL
  -- if it cannot find.
  --
  -- @param property_name (IN)
  --
  -- @return VARCHAR
  --
  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_HEADER" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
2d85 682
QW3HHSY/cLu59DLyTxreLnU5Fmgwg82TutAG3465gp0VKNV5yFSi4R0FJSaR3Xwxsr0L2utD
PqMm1VyN5eWctWSDSi4GDDm3vUd0A+fzSbzPxvkiLLfHfT8H3Wa6za+xnZqUquQ6IAj4xGSd
EPhbplojAKZhEZhnBIq4YaIKdu/IkTHBz+pLW9pGKbxa7m83yumdq9AGjnpnNDTWBNIxV384
JJmg9F6fAcT2L6aASeEleqFnLFDaw2GRTz3gDJ7CSUQVV2qEdAuszgDpBZvMpajsRiRgc759
NyWU/aoZtngedNZ1/e834KJAHgS2e3Y8QRTIaSIDkKxWYtijNlKqFlY0DTs88ADPejvLW0rz
wT0RJ9/lRzuRxx70mL63ZqwRN7PRMet0NuXdp2fPdUSEMLXiqf2JCVuCNmwea/zS62LIlUKy
S+R7OD6cXso/Q2XytICgyi/pHznGZEFUrTVXhzdnh3MtkVtAGwxBqbjEhjBDQ4n6jQAEQRYw
UXm4p5l6XKXpXs2IQcVB4aFQ7dtdbJCVV2PQapvRnpycAKmcvaxTTWHsAM9cxsZvyxXH5m1W
C4ywB1VE4fYT/MuFBvVQaO77G63le1pWxxAjW78JE0Cbx0WGTYNNrzE/3YrgOh956VaZOjP5
224o6nggvX9A+Gd55COyB56glASpESGr5x45yl2/ENf9bNsBQ6sbXTpHdr5HonI4oTr2q15O
j+je4ushEXqZJ0lvkuYC+U8UQYP7eHHJrdooij3eYhPLw8cb+GDoENDVi02UrvPyA9zlqn8i
Skius+k0boY2fSq9pR8vYILIOE46co+EBBD1tfabcwUhHKn+4Im1+QYWu/hKMk6BmJI6JViC
UBfX5RWXYm7ZmTAKYRM6oLbVvtl8EDcnpIAD3taHQlwfGGLGOOyUVFUmM8+A7JUj9QHFSqPl
dd4eRCdXnkkD+sYI9SXKXYQQHyfistQUTDWd8kzQZFmxhqdF3ML1x/M4sL5nILW80nHyWHFY
CRtijcLcZTCILBbIh2sJSOJZPnhijcKXm+nAWB+J0xhcjAFZBlYQAuVYh1gn6HmathZKlvVv
KtvDEj8JrbBp5rxLi/GXpa9ZvWPRt16iJVbzrjf1gpkAIOsO8DJB0T6aUBPF7cw7KmAhxiZB
VUvv+sKN8iDOOAiJRkT1yFnv44URzqiJ3ueZhgQVLYoCQKgJKEmEiViZJDZYfleIhhHxFWCo
fRms9CyocTKb1ksDOYDkWZ0XtGaAS80IekJdfDSLS+/w6iaCkd/w2BtZ6i75XjP4NixwWJuY
AVupc+YmLlymQ7opQjo0gvzs+LPixHB3pbnlPC42p8HJ7ZQGPZKlVL5V6Zn63yiGBtkAqaRd
jb1Mxmc726NnFYS2SNffKQ1hv4lLtmwGvj5wh8bHz8a/8p0J1R+ku1TBVfJuCmABixWN6pwz
QIFcYb33O2Cj1ZC9x3iIdCPYmBxS/jMvPfsG9VTqisrmE64Nb7K67UO8CGtyXzWqwbsWqsxO
PzR6qiPSgdoSgDH9eLm8XvoeqQDv1LSsvGUwzugEbjQUOde0D5melS8gGK8TnNsOlLf2NWuI
fhJeftzaCwPWnYLJTdhEWPC7KepH7ke3hGG8bwd+nw/gkqIJOrsotR3Vcrjj

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MAP_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MAP_MESSAGE" 
                                       authid current_user
as object
(
  header     aq$_jms_header,
  bytes_len  int,
  bytes_raw  raw(2000),
  bytes_lob  blob,
  STATIC FUNCTION construct RETURN aq$_jms_map_message,


  -- *******************************************
  -- The following are common procedures of aq$_jms_stream_message,
  -- aq$_jms_bytes_message and aq$_jms_map_message types to synchronize
  -- the data between JAVA stored procedure and PL/SQL.
  -- *******************************************

  --============================================
  -- Get the JAVA exception thrown during the previous failure.
  -- Only one JAVA exception is recorded for a session. If the
  -- exception is not fetched in time, it might be overwritten
  -- by the exception thrown in next failure.

  STATIC FUNCTION get_exception
  RETURN AQ$_JMS_EXCEPTION,


  --============================================
  -- Clean all the messages in the JVM session memory.
  --

  STATIC PROCEDURE clean_all,


  --============================================
  -- Populate the data at JAVA stored procedure with the data at PL/SQL side.
  --
  -- Underlying, it takes the RAW/BLOB stored in PL/SQL aq$_jms_map_message
  -- to construct a JAVA object (for aq$_jms_map_message is Hashtable)
  -- which is stored in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- There is no message access mode concept in aq$_jms_map_message.
  -- The map message can be both written and read at any time and change is reflect immediately.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  -- Raise ORA-24199: JAVA store procedure message store overflow.
 MEMBER FUNCTION prepare (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Set the data at JAVA stored procedure as empty payload.
  --
  -- Underlying, it initialize an new Hashtable object and set it to
  -- the static varaible in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- There is no message access mode concept in aq$_jms_map_message.
  -- The map message can be both written and read at any time and change is reflect immediately.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  -- Raise ORA-24199: JAVA store procedure message store overflow.

  MEMBER FUNCTION clear_body (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,

  --============================================
  -- Flush the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it update the data at PL/SQL side to the payload stored at
  -- the JAVA stored procedure side.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE flush (id IN PLS_INTEGER),

--============================================
  -- clean the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it set the static variable of Hashtable to null
  -- at the JAVA stored procedure side corresponding to the operation id.
  -- It is very import to call this procedure to avoid memeory leak!
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE clean (id IN PLS_INTEGER),


  --*******************************************
  -- JMS operations member functions and procedures
  --*******************************************

  --============================================
  -- Retrieve the size of the map message.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_size (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Retrieve all the names within the map message.
  -- Since aq$_jms_namearray has a size of 1024 and each element a varchar(200),
  -- this function raise error if either of sizes limit is exceeded.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --
  -- Raise ORA-24195: size of the name array or the size of a name eceed the limit.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_names (id IN PLS_INTEGER)
  RETURN AQ$_JMS_NAMEARRAY,

--============================================
  -- Retrieve a portion of the names within the map message.
  -- Since aq$_jms_namearray has a size of 1024 and each element a varchar(200),
  -- this function raise error if either of sizes limit is exceeded.
  -- The index of map message starts from 0.
  --
  -- The function returns the number of names that has been retrieved.
  -- The names retrieved is the intersection of the interval [offset, offset+length-1]
  -- and interval [0, size-1] where size is the size of this map message.
  -- If the intersection is empty set, names will be NULL and the function returns 0
  -- as the number of names retrieved. These can be used as a test that there is
  -- no more name to read from the map message.
  --
  -- Parameters:
  --  id      - the operation id for this ADT instance.
  --  names   - the names that has been retrieved.
  --  offset  - the offset from which to start retrieving.
  --  length  - the length of the names to be retrieved.
  --
  -- Raise ORA-24195: size of the name array or the size of a name eceed the limit.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_names (
         id       IN        PLS_INTEGER,
         names    OUT       AQ$_JMS_NAMEARRAY,
         offset   IN        PLS_INTEGER,
         length   IN        PLS_INTEGER )
  RETURN PLS_INTEGER,


  --============================================
  -- Test whether an item exists in the map message.
  -- Return TRUE if the item exists.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION item_exists (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN BOOLEAN,


  --============================================
  -- Read a object value from the map message.
  --
  -- The function returns a general value ADT AQ$_JMS_VALUE. User can use the
  -- "type" attribute of this ADT to interpret the data.
-- The following is a map among type attribute, JAVA type and value attributes
  --
  -- -----------------------------------------------------------------
  --               type                 | JAVA type | value attributes
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BYTE      |  byte     |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_SHORT     |  short    |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_INTEGER   |  int      |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_LONG      |  long     |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_FLOAT     |  float    |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_DOUBLE    |  double   |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BOOLEAN   |  boolean  |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_CHARACTER |  char     |    char_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_STRING    |  String   |    text_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BYTES     |  byte[]   |    bytes_val
  -- -----------------------------------------------------------------
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Also note that this memeber procedure might bring additional overhead
  -- comparing to other "read" memeber procedures. It is used only if the user
  -- does not know the data type before hand, otherwise it is always a good idea
  -- to use a specific read member procedure.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  name  - the specified name.
  --  value - the object that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  --                  In this particular case, an object with unsupported type is read from the stream.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE get_object (id IN PLS_INTEGER, name IN VARCHAR2, value OUT NOCOPY AQ$_JMS_VALUE),
 --============================================
  -- Get a boolean value from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_boolean (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN BOOLEAN,


  --============================================
  -- Get a byte from the map message with the specified name.
  --
  -- The function guarantees that the returned value is in the JAVA byte value range.
  -- This also means if this value is issued with a set_byte function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_byte (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN PLS_INTEGER,


  --============================================
  -- Get a byte array from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  name  - the specified name.
  --  value - the bytes that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
-- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE get_bytes (id IN PLS_INTEGER, name IN VARCHAR2, value OUT NOCOPY BLOB),

  --============================================
  -- Get a char from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_char (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN CHAR,


  --============================================
  -- Get a double from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_double (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN DOUBLE PRECISION,

  --============================================
  -- Get a float from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
MEMBER FUNCTION get_float (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN FLOAT,


  --============================================
  -- Get a int from the map message with the specified name.
  --
  -- The function guarantees that the returned value is in the JAVA int value range.
  -- This also means if this value is issued with a set_int function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_int (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN PLS_INTEGER,


  --============================================
  -- Get a long from the map message with the specified name.
  --
  -- The function guarantees that the returned value is in the JAVA long value range.
  -- This also means if this value is issued with a set_long function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_long (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN NUMBER,


  --============================================
  -- Get a short from the map message with the specified name.
  --
  -- The function guarantees that the returned value is in the JAVA short value range.
  -- This also means if this value is issued with a set_short function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id   - the operation id for this ADT instance.
  --  name - the specified name.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_short (id IN PLS_INTEGER, name IN VARCHAR2)
  RETURN PLS_INTEGER,

  --============================================
  -- Get a String from the map message with the specified name.
  --
  -- The function returns NULL if there is no such item with the specified name.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  name  - the specified name.
  --  value - the string that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE get_string (id IN PLS_INTEGER, name IN VARCHAR2, value OUT NOCOPY CLOB),


  --============================================
  -- Set a boolean to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the boolean value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_boolean (id IN PLS_INTEGER, name IN VARCHAR2, value IN BOOLEAN),


  --============================================
  -- Set a byte to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
--  name   - the specified name.
  --  value  - the byte value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_byte (id IN PLS_INTEGER, name IN VARCHAR2, value IN PLS_INTEGER),


  --============================================
  -- Set a byte array to the map message with the specified name.
  --
  -- This procedure takes a RAW type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the byte array value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_bytes (id IN PLS_INTEGER, name IN VARCHAR2, value IN RAW),


  --============================================
  -- Set a byte array to the map message with the specified name.
  --
  -- This procedure takes a BLOB type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the byte array value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_bytes (id IN PLS_INTEGER, name IN VARCHAR2, value IN BLOB),


  --============================================
  -- Set a portion of byte array to the map message with the specified name.
  --
  -- This procedure takes a RAW type.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
 --  name   - the specified name.
  --  value  - the byte array value to be written. The value is copied into the map message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_bytes (
         id        IN      PLS_INTEGER,
         name      IN      VARCHAR2,
         value     IN      RAW,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),


  --============================================
  -- Set a portion of byte array to the map message with the specified name.
  --
  -- This procedure takes a BLOB type.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the byte array value to be written. The value is copied into the map message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_bytes (
         id        IN      PLS_INTEGER,
         name      IN      VARCHAR2,
         value     IN      BLOB,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),

  --============================================
  -- Set a char to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the char value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  MEMBER PROCEDURE set_char (id IN PLS_INTEGER, name IN VARCHAR2, value IN CHAR),


  --============================================
  -- Set a double to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the double value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_double (id IN PLS_INTEGER, name IN VARCHAR2, value IN DOUBLE PRECISION),


  --============================================
  -- Set a float to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the float value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_float (id IN PLS_INTEGER, name IN VARCHAR2, value IN FLOAT),


  --============================================
  -- Set a int to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the int value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_int (id IN PLS_INTEGER, name IN VARCHAR2, value IN PLS_INTEGER),


  --============================================
  -- Set a long to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
 --  value  - the long value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_long (id IN PLS_INTEGER, name IN VARCHAR2, value IN NUMBER),


  --============================================
  -- Set a short to the map message with the specified name.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the short value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_short (id IN PLS_INTEGER, name IN VARCHAR2, value IN PLS_INTEGER),


  --============================================
  -- Set a String to the map message with the specified name.
  --
  -- This procedure takes VARCHAR2 type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the string value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE set_string (id IN PLS_INTEGER, name IN VARCHAR2, value IN VARCHAR2),


  --============================================
  -- Set a String to the map message with the specified name.
  --
  -- This procedure takes CLOB type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  name   - the specified name.
  --  value  - the string value to be written. The value is copied into the map message.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
MEMBER PROCEDURE set_string (id IN PLS_INTEGER, name IN VARCHAR2, value IN CLOB),


  --*******************************************
  -- The following are JMS header related procedures
  --*******************************************

  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),

  MEMBER PROCEDURE clear_properties ,

  MEMBER PROCEDURE set_boolean_property (
                property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),

  MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),
MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,

  MEMBER FUNCTION get_type RETURN VARCHAR,

  MEMBER FUNCTION get_userid RETURN VARCHAR,

  MEMBER FUNCTION get_appid RETURN VARCHAR,

  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  MEMBER FUNCTION get_groupseq RETURN int,

  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,

  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
  RETURN   FLOAT,

  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR


);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_MAP_MESSAGE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
5b41 aa1
hSV1KNJOc0C9QukBxYVX+boMDeIwg81xDNAF3y+5QqpEKK1aqS200lRJ+5FYM8VQ8p6hbFKW
5ss1N+H7o121HUMTd+vvBThs2B/0vwH3bli7/cutFGyf5XyDjfi2kjO7E4u7LCQTLJr53j/P
tTpOBQ+azOYsHC8ltc6ql9OnY31pHz7Zl+FjATWIJl5A58kqPmmbKS5OCALflqE9NHDyt++L
PWWXJJ/OdZTkeOwW/fr4+dA+0l+3ABvMzME6OZC1X3jtp0Gj/sTkItEzunK8zNXQdSrO9hjV
QoFQgt0Zguib6L0+obenEkeW5W7fk6+l87c7RfgN/LoRuswBRqc0PIenKaCPDtJd5Agczb80
pLNvlrU+qn4ppFJr/QUnVrLB/BzkGxkQZ67jAIbm1kkFjEniExZOWvFf4FLXpW2SxcCNC3mr
sVfaUzw7iLuzup3esmtTO9WLjsS7UgISecWXdoCUPl40ZL1g3kq3UaGbdmDhL+buE2FDFjYn
PBUf5MJq20I46biNuISMX5xizxLgwfEZxGkXVqWcGwX2FzR2bDscsUiME2gOVfQ4g8hdbTqC
lr84enJTnMMamrGYtJ4Yoe9qj+buMqsj55a9DLG2KEIuTwe4iZUXgS5IdRFAl1d/cujLQPKH
K8/cm35kDh6II6c23pNdetrGlbVdXRehyDX221ixWTeg1Z6PkocUn4LWSGgv71bX+TQQaW/o
l0CzGFN/EYUc4Fbnq4xfadrxGBKGOA8WcRTPua3XT1hr9FG9qPq9dvhCAkCxEddOftVtwQnm
jED9eVq0+4CZgejppmZVNJpKRW60+c4ebOflG7U+9jxYibrCNAZD7md/HaDZBwfvEhzVBIwK
ZjZkoWXkiLsfjqhTIbL/2rnzbH/nNBKany9EV796eHPEaXpV1LopYArCs/J+duCv8SzGs0Km
QCOpO7tFpqvNHVjDivZgMWlXXk3jliRJFBDchbuHqQWNYwQrrzg7b/H9ub0qh9ePXa8LkJHr
ZWxw3IruwR1GoF/0dr667YZURZeo7jHSVIfXWvBb6/+vryUuPulJ1b8sUpdn+Q018oTzw21l
Ygq38OWeSDb+eIUJheFbaQKnwUglpUQ7FRZA1AZQOn/qW0rICGBMVqq5FD129CETSDsQFfFA
kMV+L0zcVp6kRv9XdnJLOBmfVYryhbPUO9Vd0uT/k2VDMjRpUL7t655LpzjjsJxK2totFB3o
QR9hd21tlcfRLQg+xG8E3Hluv8Rh1Ktyhzhc+kBihmMcKDYLSNxc8UZuUad1a7SbbbGFsAZG
pTZwbqXhAs45/BtR2DK2UvPt8B+7PgmuwRb/QA6QmvRVrIVonIHRTywzMg0YjyGMgp/BwwDX
ecT3gbKmvK22hKnFb3coz9dh31tYMwKEhxt+P3KnPQ7LypkTvGKWPMZFF2o2KcLDaf8A7Q6J
x0iLtj+vbtAPtKm8ua1PDZGsIwOeiPHPCh9WucEBUm5yNOYd8kXIOJMP9kgpX3XKcY6el2Hr
nmB4ENG9mfdooTVA0ly/9XLxvYsBJg53EiP7TtqXWjmKzR29h8XTeqUj4PwXMCmrZXoCSiTH
LK4IJT8YnIfsBmPZ8ghu2VBYbdDUF2WYzgRk9YH3DB6WPA08POjFOhJpvExoIBkzp/xFbNGD
7IzVVHQNBSzBestFkn2+BSP/GXFdk5wIneOBha3Y676gt10MaCQ6WVsrHiFvrv3DA3Fu7xLD
/Tz3GJgIbwSylrPCDXyeXOtKlM+RRWA9N7erMxqi2akzofCfNfaJ1ZHHV7padv/9V51/FnmP
ztRprYeKPZ/B87ERT8RUo/6ywXlRXlVVzQ1F/TDBr5lqBpI9JQUxt+cDpPsBx9Q81sYXv+vK
YP5YLLiLHxH94Zckz5ivjA875Zo+Wwkcybbhl1f1xO5BBkzGI01zWxa7j9c50DAB0pDHFsE1
YcoORmrE/blMc3uDaookqUJPnetQrZWSxZO7eTVW9lE/iAo+5HCPkLMFgnvSfgETK6wK5Nvy
jlgkR4PnnIEWHElaSlNwHQx1cRCBl+MtpJYQ+LO34Ebb7ZAv629b6+czh/JrCvCd9+adI+HX
EOPqfRtmFhhdwY+jjnv25Evu72FZnaMLd8hvbuaTJn/1NVPodaXRlCma9kvMJuUqQINYw418
XnOjW5wJ6mN/d5fvPvbesDoLOisnLvDUA1ZjzrffXOQ9uYxmWHFNDXGTCjJ0z2um3s4yAr3Z
fM26Y2z1mUgXzYsTGEl3qh/Ivj19AjpKD3nU1X3pI5jmZK7LVtDs0Z7M2YsuBQ6t+Hk1uEzo
mMRHnb0O/DDrHumgebUuypSAhA+WDryBeDdeQe10N7CjdFTKGmI2SKwme0Uc4cMNHkt6WQXn
aDbDc3Ra58OYmMCZNlPW1Hk51ViLWzUwvrbky+cf4QV74uIDP1tKrfiKZFlfvOQJHosqRnDg
6YdVt95rB4W39r18OMXtzfQTqFmw0nxSZdc0YOyX2DgV9eK/8Fe3j/8vhQM7Qdt0i0no+Z//
Cog0P6roE8YopA17IN51CXl7efufTdzs4SuxMuHKyLa9NXqGzI3KRdwuDTeXYbA8ndw9CKF+
dKoZHnsuBXI/Lj7afwA2JwWQy4cOSB4mdz55sBuHCG4HTWTrv4r0/D49SbAhULk8kBVxDvhf
SyKtk6XDb0+dc1u8tD7E

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MAP_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MAP_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_map_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MESSAGE" 
                                      
as object
(
  header        aq$_jms_header,
  senderid      varchar2(100),
  message_type  int,
  text_len      int,
  bytes_len     int,
  text_vc       varchar2(4000),
  bytes_raw     raw(2000),
  text_lob      clob,
  bytes_lob     blob,
  STATIC FUNCTION construct ( mtype IN int ) RETURN aq$_jms_message,

  --*******************************************
  -- Pseudo upcast to aq$_jms_messaeg
  --*******************************************

  STATIC FUNCTION construct( text_msg IN  aq$_jms_text_message)
  RETURN aq$_jms_message,

  STATIC FUNCTION construct( bytes_msg IN  aq$_jms_bytes_message)
  RETURN aq$_jms_message,

  STATIC FUNCTION construct( stream_msg IN  aq$_jms_stream_message)
  RETURN aq$_jms_message,

  STATIC FUNCTION construct( map_msg IN  aq$_jms_map_message)
  RETURN aq$_jms_message,

  STATIC FUNCTION construct( object_msg IN  aq$_jms_object_message)
  RETURN aq$_jms_message,

  -- cast an aq$_jms_message to an aq$_jms_text_message
  --
  -- Return aq$_jms_text_message or NULL if message_type attribute of the aq$_jms_message
  -- is not DBMS_AQ.JMS_TEXT_MESSAGE.

  MEMBER FUNCTION cast_to_text_msg RETURN aq$_jms_text_message,

  --
  -- cast an aq$_jms_message to an aq$_jms_bytes_message
  --
  -- Return aq$_jms_bytes_message or NULL if message_type attribute of the aq$_jms_message
  -- is not DBMS_AQ.JMS_BYTES_MESSAGE.

  MEMBER FUNCTION cast_to_bytes_msg RETURN aq$_jms_bytes_message,
--
  -- cast an aq$_jms_message to an aq$_jms_stream_message
  --
  -- Return aq$_jms_stream_message or NULL if message_type attribute of the aq$_jms_message
  -- is not DBMS_AQ.JMS_STREAM_MESSAGE.

  MEMBER FUNCTION cast_to_stream_msg RETURN aq$_jms_stream_message,

  --
  -- cast an aq$_jms_message to an aq$_jms_map_message
  --
  -- Return aq$_jms_map_message or NULL if message_type attribute of the aq$_jms_message
  -- is not DBMS_AQ.JMS_MAP_MESSAGE.
MEMBER FUNCTION cast_to_map_msg RETURN aq$_jms_map_message,

  --
  -- cast an aq$_jms_message to an aq$_jms_object_message
  --
  -- Return aq$_jms_object_message or NULL if message_type attribute of the aq$_jms_message
  -- is not DBMS_AQ.JMS_OBJECT_MESSAGE.

  MEMBER FUNCTION cast_to_object_msg RETURN aq$_jms_object_message,


  --
  -- set_text sets payload in varchar2 into text_vc if the length of
  -- payload is <= 4000, into text_lob if otherwise.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_text ( payload IN VARCHAR2 ),

  --
  -- set_text sets payload in clob in text_lob.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_text ( payload IN CLOB ),

  --
  -- get_text puts text_vc into payload if text_vc is not null,
  -- or transfers text_lob in clob into payload in varchar2 if the
  -- length of text_lob is =< 32767 (2**16 -1).
  -- Maximum length of varchar2 in PL/SQL is 32767.
  --
  -- @param payload (OUT)
  --
  -- @throws -24190 if the length of text_lob is > 32767.
  --
  MEMBER PROCEDURE get_text ( payload OUT VARCHAR2 ),

  --
  -- get_text puts text_lob into payload if text_lob is not null,
  -- or transfers text_vc in varchar2 into payload in clob.
--
  -- @param payload (OUT)
  --
  MEMBER PROCEDURE get_text ( payload OUT NOCOPY CLOB ),

  --
  -- set_bytes sets payload in RAW into bytes_raw if the length of
  -- payload is <= 2000, otherwise into bytes_lob.
  --
  -- @param payload (IN)
-- @param payload (IN)
  --
  MEMBER PROCEDURE set_bytes ( payload IN RAW ),

  --
  -- set_bytes sets payload in blob in bytes_lob.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_bytes ( payload IN BLOB ),

  --
  -- get_bytes puts bytes_raw into payload if it is not null,
  -- or transfers bytes_lob in blob into payload in RAW if the
  -- length of bytes_lob is =< 32767 (2**16 -1).
  -- Maximum length of raw in PL/SQL is 32767.
  --
  -- @param payload (OUT)
  --
  -- @throws -24190 if bytes_raw is null and
  -- the length of bytes_lob is > 32767.
  --
  MEMBER PROCEDURE get_bytes ( payload OUT RAW ),

  --
  -- get_bytes puts bytes_lob into payload if it is not null,
  -- or transfers bytes_raw in RAW into payload in blob.
  --
  -- @param payload (OUT)
  --
  MEMBER PROCEDURE get_bytes ( payload OUT NOCOPY BLOB ),


  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),
  MEMBER PROCEDURE clear_properties ,

  MEMBER PROCEDURE set_boolean_property (
                property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),
MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),

  MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,

  MEMBER FUNCTION get_type RETURN VARCHAR,

  MEMBER FUNCTION get_userid RETURN VARCHAR,

  MEMBER FUNCTION get_appid RETURN VARCHAR,

  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  MEMBER FUNCTION get_groupseq RETURN int,

  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,

  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
RETURN   int,

  MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,
MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
  RETURN   FLOAT,

  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_MESSAGE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
3d93 9ca
8aa896MQhxCaOggmzkM91cHLaVswg0O6uiCMYI65A6qVetiOyHHZoepMDd7F+xwLKwRuOIU8
rjwi2MVcgwcntZ13voIfBCh1VxlIjjFGvm67z27VL896Z8g8E+/O5LuY6yQPnZC8PzozzU6a
D2clVm+mIVev6TlheY3uUeJnK+qyYHlANTYzddHRxZttNXQv22LlZ5vkudJSmm4zS97xdvEA
GEDPGnyWxZuyOYvpflm197affDFnjlx5k9GvOnIwJp8GSYhHbFQDmjcq0JGy2N/QmeWCtaR3
euEE+QKu+BuwRdV15BTqG4epgvWmyGoYzTguMCFT8bc/quHXLZMxbqHK1f/3w9638a36TpdA
DTbL+gAkJ16faRXySPbLNJFzwdl7PVpceucue1EdMNzQBN/LswaKMlgraXrD/d0VU4sT9RNO
7/DHEudsT0BA5wicXty8OMK/V5ywZAwjW9RqRb15dM2DM8u7/3VgNJhIy4v++q9rkJCY0cHh
QAe4sncEYUPUyz2LqdQDDeDL8R7S70dotGKuD5z8y18HebaDBBUNzaT/kH/wn79MfE4SU66o
JXWuq88VgaHJ55xUAAC+Y+YtROCK2yfwsK93OaXLK6z90ONa01VD341HkTPTRRXCN4tAiRx/
K3nnYbhzXE2fvXzx1FQ5X5Ucnl9CGB3XxSHvS2Q6bnr19+tsFV+GC1h86hJNfEm8qB9mRYHb
7NG8SgE1uvxrZxOBQJK/ONRj3XQjC5N86hLjfEmH0G0d5YJT3vM2sttWIumPyHbZezFQoNLx
Dn6cDlsvE+wMPYxQDgTHVQGXDgyNdUCvRC3c0BmmL4HeGaPWxkGvnF9KMpKjDB71cHW2Y9wn
jjPjGw+tGaHbUsTyyPZ9bMmwJ3vOhr00D2Sx4kAiX+yf4IyoSxwctEPK4SuIvSoE4FMkdxY1
xuNu78GCpdJJfaNjVvqfyJDmYl8S/jpGnnQmSgAeEIFnwmS6JewKKdtREOsezae075A/u5Cc
YQViLeBlIM6DVKpZUtZfh4xT1b5NHWUFFsV0x+NTaZfRutVVG5JD7mpkLAbGvmgb3fZAdsm0
JTk7xtIvaov1PpchwOOkJMzVFvUNGGeGSzc4lfEAwilVkEgQxZ5lO0XzrPq06s6T0BPeutU0
LhPxdFav/DK0EH4MeB01qyakCx2ydlToCzzXCVjWO+FahSENamMIhGukNh7wY0WO3j/i5tIw
UvceQxWBZ8ESMm34wC/+I63dVXRQC7n2zTyf/9locr4JRhb8qiochXHTIoZBcrHWxJ/6vQoZ
kBrRc0rJgb2rWb5KdcsXsJaY5aShwLSpESNZHyXJyynkFmHTxNRiTw7Q2t5uJlp7GbaiTWDV
iY6yGqq2nI+wUU8sGZq1YYes2tTrkKjcxHkSx7IHuX+S03k1u4ptTIzlA5K4kSne6OHXy7HB
VgAa3Wnzn6MQqJyd3kKoheNJRS2kL4Wsayf/wo6PjiG3VtkPpUs2mV/xByGrtxg/TqdT/SSE
5T+CmgUBnSdGOcUSPaTwTeQfZkJiemejcQkmCgPXqfMHPcsU0yTSG1KWh4QxghCpnHUvgFxa
6EUnxDVwGWnNzY3sNwjtZ9D2GmB4fE8gaOj2dG3+K/lkKY5gVdPwoZSMWZaFuaDA6fEsrsBp
hAvG60kxIBkxZIcqdWuQhknB0kiBUZ6ScZ59EefXWCcCtz/aPNEWjM343k49s4wdBrVryOgc
pHGAT5aMmCkQxxI0qHcoooHko+56UEcg4qw/OxpoLCzGMC2288lWjFtvX9VvL3qJgHHWWhxQ
SZjSgCLHbEAJ7lP+PuGdQyAvDgpyB+rsjj7bEOfK/sIcMxjEnNvC7uqc25ihykGbNjdFodsi
AknnOdvXq7grOj+VW/UIndYqTeM1SUTZL8Y3e2GyokT0Tgb4ElD3hJTjhIFZy1vlG7WSIuJs
apfzBydYjEUBI5fWBbEJyo3jgN6D3RdrxQBlEIntekITg9NLnjLjvJO9tvVmqizKFUR+0ee+
Myu2UeCjsZG38kjANrnV6MB9w2wSfZKDwDCvDAlhS7rKkVWPAqCT43SQnOjma2DXHPFx1rEF
9cuEc5PneZ8qFSR8jOj5A2nyjnM3vT0NTwL/wuKbCqWTDVmSzcwnfHyZsLol+HHGWlga/V13
kXBvCXgyE6ex+txxjohAk7NQvwVI0HBt8ELxlGCVjayvzWEdb7229Fwg6YtVYkACgZHdNNB/
zrXD4RNh8+e2DJi4gOhRIqIcmE4vG194akpT8xXbsql8Utg+7aKru2pqRvT/pdNSwqQcqMjS
yUrbZkfcXZJ83kgkMtTXCx473zFsAmdOxGI3ywENPq+42knnFCXrLzbmDf2psWr81Q0dr+xj
gR41pNHgHTej6R42GjSrsvsePigds4NDjzZTfm0voLwV1S/iXhEu3fbqaahQ7WwuTZgxbEc2
iu8VRcRUUMrrck/5HWZCHNc=

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MESSAGE_PROPERTIES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MESSAGE_PROPERTIES" 
                                                                      
as varray(2147483647) of aq$_jms_message_property;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MESSAGE_PROPERTY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MESSAGE_PROPERTY" 
                                                                      
as object
(
   priority          int,
   delay             int,
   expiration        int,
   correlation       varchar2(128),
   attempts          int,
   recipient_list    sys.aq$_recipients,
   exception_queue   varchar2(128),
   enqueue_time      date,
   state             int,
   sender_id         sys.aq$_agent,
   original_msgid    raw(16),
   signature         sys.aq$_sig_prop,
   transaction_group varchar2(30)
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_NAMEARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_NAMEARRAY" 
                                      
as varray(1024) of varchar(200);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_OBJECT_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_OBJECT_MESSAGE" 
                                      
as object
(
  header     aq$_jms_header,
  bytes_len  int,
  bytes_raw  raw(2000),
  bytes_lob  blob
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_OBJECT_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_OBJECT_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_object_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_STREAM_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_STREAM_MESSAGE" 
                                       authid current_user
as object
(
  header     aq$_jms_header,
  bytes_len  int,
  bytes_raw  raw(2000),
  bytes_lob  blob,
  --============================================
  STATIC FUNCTION construct RETURN aq$_jms_stream_message,


  -- *******************************************
  -- The following are common procedures of aq$_jms_stream_message,
  -- aq$_jms_bytes_message and aq$_jms_map_message types to synchronize
  -- the data between JAVA stored procedure and PL/SQL.
  -- *******************************************

  --============================================
  -- Get the JAVA exception thrown during the previous failure.
  -- Only one JAVA exception is recorded for a session. If the
  -- exception is not fetched in time, it might be overwritten
  -- by the exception thrown in next failure.

  STATIC FUNCTION get_exception
  RETURN AQ$_JMS_EXCEPTION,


  --============================================
  -- Clean all the messages in the JVM session memory.
  --

  STATIC PROCEDURE clean_all,


  --============================================
  -- Populate the data at JAVA stored procedure with the data at PL/SQL side.
  --
  -- Underlying, it takes the RAW/BLOB stored in PL/SQL aq$_jms_stream_message
  -- to construct a JAVA object (for aq$_jms_stream_message is ObjectInputStream)
  -- which is stored in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- The prepare procedure for aq$_jms_stream_message sets the message access mode
  -- to MESSAGE_ACCESS_READONLY. Later calls of write_XXX procedure raise ORA-24196 error.
  -- User can call clear_body procedure to set the message access mode to
  -- MESSAGE_ACCESS_WRITEONLY.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
-- Raise ORA-24199: JAVA store procedure message store overflow.

  MEMBER FUNCTION prepare (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Set the data at JAVA stored procedure as empty payload.
  --
  -- Underlying, it initialize an new ObjectOutputStream object and set it to
  -- the static varaible in ORACLE JVM session memeory.
  --
  -- Parameter "id" is called operation id that is used to identify the slot
  -- where the JAVA object is stored in the ORACLE JVM session memeory.
  -- If "id" is NULL, a new slot is created for this PL/SQL object.
  -- Later JMS operations on the payload need to provide this operation id.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --        if id is negative, the system will create a new operation id.
  --
  -- Returns:
  --  the operation id.
  --
  -- The clear_body procedure for aq$_jms_stream_message sets the message access mode
  -- to MESSAGE_ACCESS_WRITEONLY. Later calls of read_XXX procedure raise ORA-24196 error.
  -- User can call reset procedure or prepare procedure to set the message access mode
  -- to MESSAGE_ACCESS_READONLY. Note the difference between prepare procedure and
  -- reset procedure.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
  -- Raise ORA-24199: JAVA store procedure message store overflow.

  MEMBER FUNCTION clear_body (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Get the current message access mode of this message
  -- The result will be either dbms_aqjms.MESSAGE_ACCESS_WRITEONLY or
  -- dbms_aqjms.MESSAGE_ACCESS_READONLY.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION get_mode (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,

  --============================================
  -- Reset reposition the stream to the begining for reading.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- The reset procedure for aq$_jms_stream_message sets the message access mode
  -- to MESSAGE_ACCESS_READONLY. Later calls of write_XXX procedure raise ORA-24196 error.
  -- User can call clear_body procedure to set the message access mode to
  -- MESSAGE_ACCESS_WRITEONLY.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE reset (id IN PLS_INTEGER),


  --============================================
  -- Flush the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it update the data at PL/SQL side to the payload stored at
  -- the JAVA stored procedure side.
  --
  -- The flush procedure for aq$_jms_stream_message does not affect current message access
  -- mode. User can continue to call procedures appropriate to the current mode.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE flush (id IN PLS_INTEGER),


  --============================================
  -- clean the data at JAVA stored procedure side to PL/SQL side.
  --
  -- Underlying, it close and clean upthe ObjectInputStream or ObjectOutputStream
  -- at the JAVA stored procedure side corresponding to the operation id.
  -- It is very import to call this procedure to avoid memeory leak!
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE clean (id IN PLS_INTEGER),


  --*******************************************
 -- JMS operations member functions and procedures
  --*******************************************

  --============================================
  -- Read a object value from the stream message.
  --
  -- The function returns a general value ADT AQ$_JMS_VALUE. User can use the
  -- "type" attribute of this ADT to interpret the data.
  -- The following is a map among type attribute, JAVA type and value attributes
  --
  -- -----------------------------------------------------------------
  --               type                 | JAVA type | value attributes
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BYTE      |  byte     |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_SHORT     |  short    |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_INTEGER   |  int      |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_LONG      |  long     |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_FLOAT     |  float    |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_DOUBLE    |  double   |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BOOLEAN   |  boolean  |    num_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_CHARACTER |  char     |    char_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_STRING    |  String   |    text_val
  -- -----------------------------------------------------------------
  -- DBMS_JMS_PLSQL.DATA_TYPE_BYTES     |  byte[]   |    bytes_val
  -- -----------------------------------------------------------------
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Also note that this memeber procedure might bring additional overhead
  -- comparing to other "read" memeber procedures. It is used only if the user
  -- does not know the data type before hand, otherwise it is always a good idea
  -- to use a specific read member procedure.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  value - the object that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  --                  In this particular case, an object with unsupported type is read from the stream.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
-- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE read_object (id IN PLS_INTEGER, value OUT NOCOPY AQ$_JMS_VALUE),


  --============================================
  -- Read a boolean value from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_boolean (id IN PLS_INTEGER)
  RETURN BOOLEAN,


  --============================================
  -- Read a byte from the stream message.
  --
  -- The function guarantees that the returned value is in the JAVA byte value range.
  -- This also means if this value is issued with a write_byte function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_byte (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a byte array from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
 --  id    - the operation id for this ADT instance.
  --  value - the bytes that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE read_bytes (id IN PLS_INTEGER, value OUT NOCOPY BLOB),


  --============================================
  -- Read a char from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_char (id IN PLS_INTEGER)
  RETURN CHAR,


  --============================================
  -- Read a double from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_double (id IN PLS_INTEGER)
  RETURN DOUBLE PRECISION,

  --============================================
  -- Read a float from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
--
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_float (id IN PLS_INTEGER)
  RETURN FLOAT,


  --============================================
  -- Read a int from the stream message.
  --
  -- The function guarantees that the returned value is in the JAVA int value range.
  -- This also means if this value is issued with a write_int function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_int (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,


  --============================================
  -- Read a long from the stream message.
  --
  -- The function guarantees that the returned value is in the JAVA long value range.
  -- This also means if this value is issued with a write_long function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
-- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_long (id IN PLS_INTEGER)
  RETURN NUMBER,


  --============================================
  -- Read a short from the stream message.
  --
  -- The function guarantees that the returned value is in the JAVA short value range.
  -- This also means if this value is issued with a write_short function,
  -- there wont be an out of range error raised.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id  - the operation id for this ADT instance.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER FUNCTION read_short (id IN PLS_INTEGER)
  RETURN PLS_INTEGER,

  --============================================
  -- Read a String from the stream message.
  --
  -- The function returns NULL if the end of the message stream has been reached.
  --
  -- Parameters:
  --  id    - the operation id for this ADT instance.
  --  value - the string that is read.
  --
  -- Raise ORA-24194: The type conversion between the type of real value and the expected type is invalid.
  -- Raise ORA-24196: The stream message is in write-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE read_string (id IN PLS_INTEGER, value OUT NOCOPY CLOB),


  --============================================
  -- Write a boolean to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the boolean value to be written. The value is copied into the stream message.
--
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_boolean (id IN PLS_INTEGER, value IN BOOLEAN),


  --============================================
  -- Write a byte to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_byte (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a byte array to the stream message.
  --
  -- This procedure takes a RAW type.
  -- Note that two consecutively written byte arrays are read as two distinct fields.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (id IN PLS_INTEGER, value IN RAW),


  --============================================
  -- Write a byte array to the stream message.
  --
  -- This procedure takes a BLOB type.
  -- Note that two consecutively written byte arrays are read as two distinct fields.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
 --  value  - the byte array value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (id IN PLS_INTEGER, value IN BLOB),


  --============================================
  -- Write a portion of byte array to the stream message.
  --
  -- This procedure takes a RAW type.
  -- Note that two consecutively written byte arrays are read as two distinct fields.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the stream message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (
         id        IN      PLS_INTEGER,
         value     IN      RAW,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),


  --============================================
  -- Write a portion of byte array to the stream message.
  --
  -- This procedure takes a BLOB type.
  -- Note that two consecutively written byte arrays are read as two distinct fields.
  -- If the range [offset, offset+length] exceeds the boundary of the byte array value,
  -- a JAVA IndexOutOfBoundsException is thrown at the JAVA stored procedure and ORA-24197
  -- ora error is raised at the PL/SQL side. The index starts from 0.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the byte array value to be written. The value is copied into the stream message.
  --  offset - the initial offset within the byte array.
  --  length - the number of bytes to use
--
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_bytes (
         id        IN      PLS_INTEGER,
         value     IN      BLOB,
         offset    IN      PLS_INTEGER,
         length    IN      PLS_INTEGER
  ),

  --============================================
  -- Write a char to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the char value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_char (id IN PLS_INTEGER, value IN CHAR),


  --============================================
  -- Write a double to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the double value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_double (id IN PLS_INTEGER, value IN DOUBLE PRECISION),


  --============================================
  -- Write a float to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the float value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.
MEMBER PROCEDURE write_float (id IN PLS_INTEGER, value IN FLOAT),


  --============================================
  -- Write a int to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the int value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_int (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a long to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the long value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_long (id IN PLS_INTEGER, value IN NUMBER),


  --============================================
  -- Write a short to the stream message.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the short value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24193: The parameter value exceeds the valid JAVA type range.
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_short (id IN PLS_INTEGER, value IN PLS_INTEGER),


  --============================================
  -- Write a String to the stream message.
  --
  -- This procedure takes VARCHAR2 type.
--
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the string value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_string (id IN PLS_INTEGER, value IN VARCHAR2),


  --============================================
  -- Write a String to the stream message.
  --
  -- This procedure takes CLOB type.
  --
  -- Parameters:
  --  id     - the operation id for this ADT instance.
  --  value  - the string value to be written. The value is copied into the stream message.
  --
  -- Raise ORA-24196: The stream message is in read-only mode.
  -- Raise ORA-24197: JAVA stored procedure throws Exception during execution.
  -- Raise ORA-24198: Invalid operation id.

  MEMBER PROCEDURE write_string (id IN PLS_INTEGER, value IN CLOB),


  --*******************************************
  -- The following are JMS header related procedures
  --*******************************************

  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),

  MEMBER PROCEDURE clear_properties ,

  MEMBER PROCEDURE set_boolean_property (
                property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),

  MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),
  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),

  MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,

  MEMBER FUNCTION get_type RETURN VARCHAR,

  MEMBER FUNCTION get_userid RETURN VARCHAR,

  MEMBER FUNCTION get_appid RETURN VARCHAR,

  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  MEMBER FUNCTION get_groupseq RETURN int,

  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,

  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
RETURN   FLOAT,

  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_STREAM_MESSAGE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
53ae 9d2
ZJ7BC6i6oSDIYCd4jxWiFk0J5eswg81xDCCG3y+5rZ2sBwBaqTgUADxVRJFYYQ3IbAJR3x63
yIRpDmfLeZK1zLzp7U0I7+XDmLR79ypdz4KayOyIoWvGdIwyRa1RsZ28iaq8qoksteRzM5KH
vJ0QzzT5CECs5O77qIHQc0/rqWCog2+hWowhNTjsXYmOqOk266wUFjD5CT8kXWz4b1sHm6lO
erQ432WXMcaru1FGc6JIUq7jtLXevgDL33UwofPGmSHkKZajggA8/2S0Qm5+K6eN7WG5fGII
ci8XBn1rAdatsDsBXrbx8WVZeHWkkVKHYL2V2lkrm4py2HlrWOmXuIl+d2CFIclNNN4pOs3V
g9gxes/RG7V2lvZTAOj1OMmBAu50uTxBBv4gffOzANyJTtvPOvc4hmUM06Kti8aOLF3qhyq0
6uh/27Nh7FV1CJQAMV7VH5vrJ3BuhpKtOVMqsBrYBhbv3uN4RK8WX1LIiTV2alqmRWkCsFho
/WpS1IUdIth/JuF/71eZdTuH25G2BRSdGPIeuhF6G85jX9/FHJbAieaFptF32JmgIglunBQw
s53UKSNuzus1G6mg6s/r7W4BCRhMUkUc4mej3EEa2jozx49X0fXJnHK0YYhAiuyolHRTjUIC
74WVSMfshKt2WnHMm+/jjPDSEtkML9MN9jYCp2yMmxEpzWwDgw+9/3/Na5sac58jfufrNPMr
sw63xFL3u5huVtsXuck4bupM8+Bu5IAfBzUc24H5tYiKFaB/1u2no79+1a/oWbGaUrQNvlYv
gsTdFmIW8iV810obTG9Jzza8ptYlKT65LtQk4CnnA0mJxgw/BM/Vt1uRwhXYMux7PFhF8j6o
V3Jx91/LMnyZGGzDWCWTG1bsC9/7svKX5b/N7fPv3ZvYzSRdFinshrw8OCaoBamUqhABymxE
ub3YvEdeYB+YbvWH8pbyXTrYl6c6ze8ryFyfU+ZfvfDs8StNZ4gm4K0HTK08eg2mTkdGsnLk
cG82mSBaP7I/Lg4xJgpe1XltAWLEPmNVn38mQ6dwR1/6CdPIjOpe6w32z8C3274dRvip0hvr
xQZTdCEbU9j0vT+PADoD55k3jYDpAa9N2UUJmKx/xKFtMnqgEtVrX498l659vJdSGIWLFMcF
xnkLdtq+jv2N9f1Y6Exv+8sGxFKrUGsq1UYOfpk47SeVr2gWYVa4fFYaYGy0FUSLnMyC27mI
oYjafPibbrdlCwfWF83Cf1jfU6kFv24bmKjsYzFpQDpfQAZCpzKNvcufvlBNdytNqWiL+IlQ
HrFc4KPXpV+cSwEH1smoKsVyb9ER3pVWX3uxUoB5lJuDnmhfmc0GxW4MUmxzqE59+fzFfurq
7r49XFc7/OUY0B/TzIp9minn9Fm1/0/eHdDe9r80J7LFscoMU8kfbbewK50KPggwyUvywOgF
aXcmZqvLS7lvQZRMTr54xyvKkOn+FEUjsPdumJMbr22aP/FHq0gFc1NnRPA6YpUBX7ekVRLA
W4HqjxB5BMw7nOc3kZ/OpOicr+UcfoIoibii1/26mcO97IOF55v94j069ZhDeP4SG+VdFKUc
rRufBQxL6Zj1Hua+eSMMucX32+oVAIlI34kjI4o8K/psSBMu6z8ssE7LSWTE10izsX7I+H1B
F6+b2PcjubhF+OwebwXCbc8XBNSlVwC/V69VVYESvvXz+gsqaO4h/qCxYkFjQr8YN47QJTIH
TgWx4J2WXW1UHLApP+HXhHMyM83QqaWKCLEFGzH8NK5iAkDIBBUsepi2zt42nyI//xj88Y9W
IiWOQpIfVfdw5afkUk5wB7aDs80LfUP2JhDEMncpY2Pp1Qi6zaoAH8djK37tzuVAgZ2B5Ycg
6bC8/N0tCM3zQgYDGUQJBSirIbwFpRy6aGS7M6sJx0lb1S/4Z/1tdrZhDnqBx8vf8k2ef3f/
ytlTWJvGelOOVGzgTY3a8W8V3HPZ0jvDWioGt1bXCANljbUrD4w0fRNNDXTYNc0dD5hmbNr/
fGvz/wUrPrIuNQ6WPaTcAKXjg6ogZ0/Ft4+pBQoXsyRnDdQuD3FVdk8cKi6WMCoTHzLWDjjF
QWgsamTrdP7sOupSTc9wwZ8Ao8S1xdFD0H8Z4oR5HmQG3Ah9jwT5iSr5NkyjTt1cz8VPJhxq
JpvJ3dLPo/7dXG7lGaIEagrXmAG29bhq/bG+VPSSP44ornivIFfuWcY8+c8Y5ZLVwX2wQs3/
oruatAm02PQvWWJkCrp78B6okqKW++hZp8RiMkkWXmwAWZAWgpazG9X2dWVcHkxR3B9TSRaR
PSsMCzZttgAc6DtMrrJWx7Vr+woIn52Z7Jh++9FNYFjhQLpi4Q7vpET7LycDps562OLD/edh
QaOqHHf5FG/noPegQTeg+QbxmdjvADZReejWF9077VYp5h7yNKm4uvQ8iDD4GfwyNb/oIVBD
PFk4/90/FWG5WW9WheROnKr7ioUXPw==

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_STREAM_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_STREAM_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_stream_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_TEXT_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_TEXT_MESSAGE" 
                                      
as object
(
  header    aq$_jms_header,
  text_len  int,
  text_vc   varchar2(4000),
  text_lob  clob,
  STATIC FUNCTION construct RETURN aq$_jms_text_message,

  --
  -- set_text sets payload in varchar2 into text_vc if the length of
  -- payload is <= 4000, into text_lob if otherwise.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_text ( payload IN VARCHAR2 ),

  --
  -- set_text sets payload in clob in text_lob.
  --
  -- @param payload (IN)
  --
  MEMBER PROCEDURE set_text ( payload IN CLOB ),

  --
  -- get_text puts text_vc into payload if text_vc is not null,
  -- or transfers text_lob in clob into payload in varchar2 if the
  -- length of text_lob is =< 32767 (2**16 -1).
  -- Maximum length of varchar2 in PL/SQL is 32767.
  --
  -- @param payload (OUT)
  --
  -- @throws -24190 if the length of text_lob is > 32767.
  --
  MEMBER PROCEDURE get_text ( payload OUT VARCHAR2 ),

  --
  -- get_text puts text_lob into payload if text_lob is not null,
  -- or transfers text_vc in varchar2 into payload in clob.
  --
  -- @param payload (OUT)
  --
  MEMBER PROCEDURE get_text ( payload OUT NOCOPY CLOB ),

  MEMBER PROCEDURE set_replyto (replyto IN      sys.aq$_agent),

  MEMBER PROCEDURE set_type (type       IN      VARCHAR ),

  MEMBER PROCEDURE set_userid (userid   IN      VARCHAR ),

  MEMBER PROCEDURE set_appid (appid     IN      VARCHAR ),

  MEMBER PROCEDURE set_groupid (groupid IN      VARCHAR ),

  MEMBER PROCEDURE set_groupseq (groupseq       IN      int ),

  MEMBER PROCEDURE clear_properties ,

  MEMBER PROCEDURE set_boolean_property (
               property_name   IN      VARCHAR,
                property_value  IN      BOOLEAN ),

  MEMBER PROCEDURE set_byte_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_short_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_int_property (
                property_name   IN      VARCHAR,
                property_value  IN      int ),

  MEMBER PROCEDURE set_long_property (
                property_name   IN      VARCHAR,
                property_value  IN      NUMBER ),

  MEMBER PROCEDURE set_float_property (
                property_name   IN      VARCHAR,
                property_value  IN      FLOAT ),

  MEMBER PROCEDURE set_double_property (
                property_name   IN      VARCHAR,
                property_value  IN      DOUBLE PRECISION ),

  MEMBER PROCEDURE set_string_property (
                property_name   IN      VARCHAR,
                property_value  IN      VARCHAR ),

  MEMBER FUNCTION get_replyto RETURN sys.aq$_agent,

  MEMBER FUNCTION get_type RETURN VARCHAR,

  MEMBER FUNCTION get_userid RETURN VARCHAR,

  MEMBER FUNCTION get_appid RETURN VARCHAR,

  MEMBER FUNCTION get_groupid RETURN VARCHAR,

  MEMBER FUNCTION get_groupseq RETURN int,

  MEMBER FUNCTION get_boolean_property ( property_name   IN      VARCHAR)
  RETURN   BOOLEAN,

  MEMBER FUNCTION get_byte_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_short_property ( property_name   IN      VARCHAR)
  RETURN   int,
MEMBER FUNCTION get_int_property ( property_name   IN      VARCHAR)
  RETURN   int,

  MEMBER FUNCTION get_long_property ( property_name   IN      VARCHAR)
  RETURN   NUMBER,

  MEMBER FUNCTION get_float_property ( property_name   IN      VARCHAR)
  RETURN   FLOAT,

  MEMBER FUNCTION get_double_property ( property_name   IN      VARCHAR)
  RETURN   DOUBLE PRECISION,

  MEMBER FUNCTION get_string_property ( property_name   IN      VARCHAR)
  RETURN   VARCHAR

);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_JMS_TEXT_MESSAGE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
2391 66e
ai+73RkJduOub9kfq2ofHoAM7pcwg0OTzCAF3y8ZA6pELJ6i4TTd+hiUuqfh8c9hXIUaDAne
c5HSqBZ8DiiEkktPnbbpCdM+PqAGMNEnNqfvHLu8uzC/evLAnR3xwkNBzzrB1+67IK4Hu9C1
PyTPEs8jkpuB9xTg3++ihaKLiJONIbetjBQLw1qHyfG4yGywFDrOi6U41cvTItlqb0ZaPKlO
wDcPPtjHGOplG3Y+NzPGWnnKk+HQEZOOx5vkv3r+IWJ7hr9Xy/VC6gjltWFLLje3pBeIVgzL
oqnDj2bCDDNEDKcUsF2o7jEb7sQUM/RD1dOTzGuKyHWFslBvBOnEpvL5NElt2iCpYz1nKj39
EoWSQCcgPL8OL3xwnpb2vn+l4GKu832eEHDu9r53nvGdufoFleDuL4g2BeblXM5QQLRWXnER
wyOQUloUWrS5BK7OIhUSMCTv/rs77q368X4d/G+WqDONzwa+RhjMcpGWV35TeZOhAe+Z9VSn
OysEZo2K10tpo+IrBFwWIY+S3jh1XLzEqOPJM9N3CcHDFasweRqbDuz2Fd+SzTNVu7uORu8V
YbbCXUjfHOEdCtovsHlVnyk8yu0wPZuUVNpb7lc6PXxgEOrqLlFUWw3ry1L10ilULOvefxhl
lQYXpv8TMKh4Up2Tt6MrD2gV+3LKeRWV6OWZExQWkRf+wc0RWN47bpW0mVIaHA09E+FnklpG
Sd2jSabeZamNwmTTnNV4W0XMSFLqOP+RDwLfb4koJzj9A2Jk7684pDmAqlr9RC6JFu3J0+IT
8gmqwUtFS3vRoSEt4t7aZMM8NFrMDpWHdqnH1GRC8ZlN+camCiDpnRm87TodeMHV6fjlY1qA
WuoX9jd+fe1XpxbZtEhk5eUDZHJ76Rch9eZhlrrRG4qHybm1LULeMwizvo+LtvL4sjcD6BqY
6TnNyHaflYdl01gsU6HlKNSDMj2i4L+hAarrK/6npNN5noGlMtkYf9P4w6DRkeB0xEXqAHlT
Mj0AxfRJMGcrYs8avDKTsxxQAvF6DLxPzqacCBzPyFrGkJRUAlegpJZEpXb2T7z553b2TatS
FnKRxAoRPJwsC2KUPKtSFtkqF2MG3j9xIgzwd8oiGCap0OwngQoTjLTCccW6NvbMB6XXnlrO
+7Wa+5yt4x+Jceo9RuV1ZUDyTczCSfnvOYL1Dvpv5HETKK4wWhjT7L2DPETRGh4CTWpCGWyO
q3f8TVLLnYfJwPV9T9tr4GpT5PQAg0Oq05xms0+0a3kzSVIXr32SVvkaY8I/QtHNMI8UIkzu
s8F6NeVWTA6umBxX9F6c2FltTorcDT52QFYfPfb32cdLhvDrfivxwRfFOZwSdrhufLMtMwKD
RULbfMeHpfVPC3S8w+u0oxhadTH8jrkxoOIoLbBBekaICihqQb7vXylbpjiLd2vSbDz8xzB1
fxBlz/Stx3YiFcpB13ptQlRudTo4POROd4LeHHJ2VKOE56AICwxw5q3GiXBTLtM2e8BdZy/n
PQCmNBw8LSvaL37EDT8ATWoufsppsN6QqaC5YITdSqAHNxFVn7jhcWNmNs1UhpTnsfagG48y
2k0vfYxiLhFFvmJHNoqAiYGzyWtEvpL5QyQP7HzT

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_TEXT_MESSAGES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_TEXT_MESSAGES" 
                                                                      
as varray(2147483647) of aq$_jms_text_message;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_USERPROPARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_USERPROPARRAY" 
                                      
as varray(100) of aq$_jms_userproperty;

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_USERPROPERTY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_USERPROPERTY" 
                                      
as object
(
  name        varchar(100),
  type        int,
  str_value   varchar(2000),
  num_value   NUMBER,
  java_type   int
);

/
--------------------------------------------------------
--  DDL for Type AQ$_JMS_VALUE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_JMS_VALUE" 
                                      
as object
(
  type        number(2),
  num_val     number,
  char_val    char(1),
  text_val    clob,
  bytes_val   blob
);

/
--------------------------------------------------------
--  DDL for Type AQ$_MIDARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_MIDARRAY" as varray(1024) of VARCHAR2(32);

/
--------------------------------------------------------
--  DDL for Type AQ$_NOTIFY_MSG
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_NOTIFY_MSG" AS OBJECT (
        opcode INTEGER, qid RAW(16), dest VARCHAR2(128))

/
--------------------------------------------------------
--  DDL for Type AQ$_NTFN_DESCRIPTOR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_NTFN_DESCRIPTOR" FORCE AS OBJECT (
        ntfn_flags         number)                     -- flags

/
--------------------------------------------------------
--  DDL for Type AQ$_NTFN_MSGID_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_NTFN_MSGID_ARRAY" 
AS VARRAY(1073741824) OF raw(16);

/
--------------------------------------------------------
--  DDL for Type AQ$_POST_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_POST_INFO" AS OBJECT (
        name             VARCHAR2(128),       -- name of the subscription
        namespace        NUMBER,              -- namespace of the subscription
        payload          RAW(32767))          -- payload
 alter type     "SYS"."AQ$_POST_INFO" modify attribute
           (name varchar2(512)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_POST_INFO_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_POST_INFO_LIST" 
AS VARRAY(1024) OF sys.aq$_post_info

/
--------------------------------------------------------
--  DDL for Type AQ$_QPAT_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_QPAT_INFO" force  AS OBJECT (
  schema          varchar2(128),
  queue_name      varchar2(128),
  queue_id        number,
  subscriber_name varchar2(128),
  subscriber_id   number,
  session_id      number,
  group_leader    number,
  partition_id    number,
  flags           number,
  version#        number,
  inst_id         number,
  audit_sid       number,
  create_time     TIMESTAMP WITH TIME ZONE,
  CONSTRUCTOR FUNCTION aq$_qpat_info(
    schema varchar2,
    queue_name varchar2,
    subscriber_name varchar2,
    group_leader number,
    partitionid number,
    version# number,
    inst_id number)
  return self as result,
  CONSTRUCTOR FUNCTION aq$_qpat_info(
    schema varchar2,
    queue_name varchar2,
    queue_id number,
    subscriber_name varchar2,
    subscriber_id number,
    group_leader number,
    partition_id number,
    version# number,
    inst_id number,
    session_id number,
    audit_sid  number,
    create_time TIMESTAMP WITH TIME ZONE)
  return self as result
 )NOT PERSISTABLE;
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_QPAT_INFO" AS

  CONSTRUCTOR FUNCTION aq$_qpat_info(
    schema varchar2,
    queue_name varchar2,
    subscriber_name varchar2,
    group_leader number,
    partitionid number,
    version# number,
    inst_id number)
  return self as result IS
  BEGIN
   SELF.schema := schema;
   SELF.queue_name:= queue_name;
   SELF.queue_id := -1;
   SELF.subscriber_name := subscriber_name;
   SELF.subscriber_id := -1;
   SELF.group_leader := group_leader;
   SELF.partition_id := partitionid;
   SELF.version# :=version#;
   SELF.inst_id := inst_id;
   SELF.session_id:= 0;
   RETURN;
  END;

   CONSTRUCTOR FUNCTION aq$_qpat_info(
    schema varchar2,
    queue_name varchar2,
    queue_id number,
    subscriber_name varchar2,
    subscriber_id number,
    group_leader number,
    partition_id number,
    version# number,
    inst_id number,
    session_id number,
    audit_sid  number,
    create_time TIMESTAMP WITH TIME ZONE) return self as result is
  BEGIN
   SELF.schema := schema;
   SELF.queue_name:= queue_name;
   SELF.queue_id := queue_id;
   SELF.subscriber_name := subscriber_name;
   SELF.subscriber_id := subscriber_id;
   SELF.group_leader := group_leader;
   SELF.partition_id := partition_id;
   SELF.version# := version#;
   SELF.inst_id := inst_id;
   SELF.session_id:= session_id;
   SELF.audit_sid  := audit_sid;
   SELF.create_time := create_time;
   RETURN;
  END;
END;

/
--------------------------------------------------------
--  DDL for Type AQ$_QPAT_INFO_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_QPAT_INFO_LIST" 
 AS VARRAY(1024) OF (sys.aq$_qpat_info)
 NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type AQ$_QPIM_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_QPIM_INFO" AS object (
  owner varchar2(128),
  queue_name varchar2(128),
  partition_id number,
  owner_instance number,

  CONSTRUCTOR function aq$_qpim_info(
   owner varchar2,
   queue_name varchar2,
   partition_id number,
   owner_instance number
  ) return self as result
 )NOT PERSISTABLE ;
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_QPIM_INFO" as
  CONSTRUCTOR function aq$_qpim_info(
   owner varchar2,
   queue_name varchar2,
   partition_id number,
   owner_instance number
  ) return self as result IS
  BEGIN
   self.owner := owner;
   self.queue_name := queue_name;
   self.partition_id := partition_id;
   self.owner_instance := owner_instance;
   RETURN;
  END;
 END;

/
--------------------------------------------------------
--  DDL for Type AQ$_QPIM_INFO_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_QPIM_INFO_LIST" 
 AS VARRAY(1024) OF (sys.aq$_qpim_info)
 NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type AQ$_RECIPIENTS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_RECIPIENTS" 
                                                                      
AS VARRAY(1024) OF sys.aq$_agent

/
--------------------------------------------------------
--  DDL for Type AQ$_REG_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_REG_INFO" AS OBJECT (
        name                  VARCHAR2(128),  -- name of the subscription
        namespace             NUMBER,         -- namespace of the subscription
        callback              VARCHAR2(4000), -- callback function
        context               RAW(2000),      -- context for the callback func.
        anyctx                SYS.ANYDATA,    -- anydata ctx for callback func
        ctxtype               NUMBER,         -- raw/anydata context
        qosflags              NUMBER,         -- QOS flags
        payloadcbk            VARCHAR2(4000), -- payload callback
        timeout               NUMBER,         -- registration expiration
        ntfn_grouping_class        NUMBER,    -- ntfn grouping class
        ntfn_grouping_value        NUMBER,    -- ntfn grouping value
        ntfn_grouping_type         NUMBER,    -- ntfn grouping type
        ntfn_grouping_start_time   TIMESTAMP WITH TIME ZONE, -- grp start time
        ntfn_grouping_repeat_count NUMBER,    -- ntfn grp repeat count
        CONSTRUCTOR FUNCTION aq$_reg_info(
          name             VARCHAR2,
          namespace        NUMBER,
          callback         VARCHAR2,
          context          RAW)
        RETURN SELF AS RESULT,
        CONSTRUCTOR FUNCTION aq$_reg_info(
          name             VARCHAR2,
          namespace        NUMBER,
          callback         VARCHAR2,
          context          RAW,
          anyctx           SYS.ANYDATA,
          ctxtype          NUMBER)
        RETURN SELF AS RESULT,
        CONSTRUCTOR FUNCTION aq$_reg_info(
          name             VARCHAR2,
          namespace        NUMBER,
          callback         VARCHAR2,
          context          RAW,
          qosflags         NUMBER,
          timeout          NUMBER)
        RETURN SELF AS RESULT,
        CONSTRUCTOR FUNCTION aq$_reg_info(
          name             VARCHAR2,
          namespace        NUMBER,
          callback         VARCHAR2,
          context          RAW,
          anyctx           SYS.ANYDATA,
          ctxtype          NUMBER,
          qosflags         NUMBER,
          payloadcbk       VARCHAR2,
          timeout          NUMBER)
        RETURN SELF AS RESULT,
        CONSTRUCTOR FUNCTION aq$_reg_info(
          name                       VARCHAR2,
          namespace                  NUMBER,
          callback                   VARCHAR2,
          context                    RAW,
          qosflags                   NUMBER,
          timeout                    NUMBER,
          ntfn_grouping_class        NUMBER,
          ntfn_grouping_value        NUMBER,
          ntfn_grouping_type         NUMBER,
          ntfn_grouping_start_time   TIMESTAMP WITH TIME ZONE,
          ntfn_grouping_repeat_count NUMBER)
        RETURN SELF AS RESULT
        )
 alter type     "SYS"."AQ$_REG_INFO" modify attribute
           (name varchar2(512)) CASCADE
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AQ$_REG_INFO" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
176e 30a
xt75MaqDm1tk2xkdxOyLlSmviMkwg80rr0hufC/NrQ/uhBoUJRvy60FF/Dh8QOl/3y0HkfqV
/Gs7I949+bVr3//CMDfwCvVj320oqXMZX8ZB7t5LJgShkYPIriSu12RyD9fEuw8/L1BJRmk+
IeXsUcMUCkSV5p7hv7BgLWiOZrfBp6LjqfH3+VNb6eoOSG+k2NUOpIB3ARWJWz64QabtkEsN
88q6hjwNrAdtb8x09mzjyXoDr4Mm4q2jGrJ6OEKoo6P3OqWeecRDbi9xf9C09xtj30WzQD5s
PY2s5oJ4gCuSY07ZE/6xuxnRhVjHwJ8tfmJYWjuaQ9Sqv0acuS1SoAPQ+H7Budjq1tkZSigs
BQPRhMC4gR3AbTNWOTrnVt8RmnB4hGs3gBLPL7KVgZHkM/mS/1Lw4iLG+rEAi5B3iAdxJHLY
Du7TCexoYDap6fqR8PP750dG+o3YCuZdQMBQexhCKDTJzEePGzNlKqzmhuAsAMNaK9jgqUCX
ow6/BZRutcZuY2KVQ/okCucciMOnc9lxvmOpS31v7bdVRZv7dhPCdm3lMCGj6kFQk0zLUdG1
a8J0JZr+e1oGUif6aGM0UwwxDgf3t0n1b43q6+Ki4+sOPxV9yc3s+A6dsVtzLT95s5OVyw7g
syPf0VYSGIGI8G3ea1pxgircBbdO3qPIpd6jyM3eo8gn/sKZAekcnnENXpsWRP2CdCUi/hjH
ZM6eI5XzIaO/gFARbBxRCCV6N2DZgSF74oa5Oot4LVWISg==

/
--------------------------------------------------------
--  DDL for Type AQ$_REG_INFO_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_REG_INFO_LIST" 
AS VARRAY(1024) OF sys.aq$_reg_info

/
--------------------------------------------------------
--  DDL for Type AQ$_SIG_PROP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_SIG_PROP" 
                                                                      
 AS OBJECT
  (signature         RAW(2000),
   canalgo           varchar2(2000),
   digalgo           varchar2(2000),
   sigalgo           varchar2(2000),
   certificate       varchar2(2000),
   digval            RAW(2000))

/
--------------------------------------------------------
--  DDL for Type AQ$_SRVNTFN_MESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_SRVNTFN_MESSAGE" AS OBJECT (
       queue_name        VARCHAR2(65),        -- name of the queue
       consumer_name     VARCHAR2(30),        -- name of the consumer
       msg_id            RAW(16),             -- message identifier
       priority          number,
       delay             number,
       expiration        number,
       correlation       varchar2(128),
       attempts          number,
       exception_queue   varchar2(51),
       enqueue_time      date,
       state             number,
       agent_name        varchar2(30),
       agent_address     varchar2(1024),
       agent_protocol    number,
       original_msgid    raw(16),
       sub_name          VARCHAR2(128),       -- name of the subscription
       sub_namespace     NUMBER,              -- namespace of the subscription
       sub_callback      VARCHAR2(4000),      -- callback function
       sub_context       RAW(2000),           -- context for the callback func.
       user_id           number,              -- user identifier
       payload           RAW(2000),
       payloadl          number,
       xmlpayload        VARCHAR2(4000),      -- payload in xml, if reqd.
       payloadt          number,              -- payload type, xml/default
       anysub_context    SYS.ANYDATA,         -- anydata context
       context_type      number,              -- RAW or ANYDATA context
       delivery_mode     number,              -- delivery mode
       ntfn_flags        number,              -- generic ntfn flags
       msgid_array       sys.aq$_ntfn_msgid_array,-- grp ntfn msg id array
       ntfnsRecdInGrp    number,                  -- ntfns recd in grp
       pblob             BLOB, -- for storing raw payload in 11 compatible mode
       reg_id            number,              -- registration id
       pdb               number)
 alter type "SYS"."AQ$_SRVNTFN_MESSAGE" modify attribute
          (queue_name varchar2(261),
           consumer_name varchar2(512),
           exception_queue varchar2(128),
           agent_name varchar2(512),
           sub_name varchar2(512)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_SUBSCRIBER
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_SUBSCRIBER" 
AS OBJECT (
  name          VARCHAR2(30), -- M_IDEN, name of a message producer or consumer
  address       VARCHAR2(1024),           -- address where message must be sent
  protocol      NUMBER,                -- protocol for communication, must be 0
  trans_name    VARCHAR2(61),                             -- tranformation name
  sub_type      NUMBER,                                      -- subscriber type
  rule_name     VARCHAR2(30),                                       --rule name
  subscriber_id NUMBER,                                        -- subscriber id
  pos_bitmap    NUMBER          -- subscriber position in bitmap for 12c queues
 )
 alter type     "SYS"."AQ$_SUBSCRIBER" modify attribute
           (name varchar2(512),
            trans_name varchar2(261),
            rule_name varchar2(128)) CASCADE

/
--------------------------------------------------------
--  DDL for Type AQ$_SUBSCRIBERS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AQ$_SUBSCRIBERS" 
                                                                      
AS VARRAY(1024) OF sys.aq$_agent

/
--------------------------------------------------------
--  DDL for Type AUD_PDB_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AUD_PDB_LIST" IS VARRAY(4098) OF VARCHAR2(128);

/
--------------------------------------------------------
--  DDL for Type AVTUNE_LOG_LISTAGGCLOBTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AVTUNE_LOG_LISTAGGCLOBTYPE" AS OBJECT (
  val CLOB,

  static function ODCIAggregateInitialize(
    actx IN OUT avtune_log_listaggclobtype) return number,

  member function ODCIAggregateIterate(
    self IN OUT avtune_log_listaggclobtype,
    nxtval CLOB) return number,

  member function ODCIAggregateMerge(
    self IN OUT avtune_log_listaggclobtype,
    ctx2 IN avtune_log_listaggclobtype) return number,

  member function ODCIAggregateTerminate(
    self IN avtune_log_listaggclobtype,
    ReturnValue OUT CLOB,
    flags IN number) return number
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AVTUNE_LOG_LISTAGGCLOBTYPE" IS

  static function ODCIAggregateInitialize(
    actx IN OUT avtune_log_listaggclobtype) return number is
  begin
    actx := avtune_log_listaggclobtype('');
    return ODCIConst.Success;
  end;

  member function ODCIAggregateIterate(
    self IN OUT avtune_log_listaggclobtype,
    nxtval CLOB) return number is
  begin
    if self.val is null then
      self.val := nxtval;
    else
      self.val := self.val || nxtval;
    end if;
    return ODCIConst.Success;
  end;

  member function ODCIAggregateMerge(
    self IN OUT avtune_log_listaggclobtype,
    ctx2 IN avtune_log_listaggclobtype) return number is
  begin
    if self.val is null then
      self.val := ctx2.val;
    else
      self.val := self.val || ctx2.val;
    end if;
    return ODCIConst.Success;
  end;

  member function ODCIAggregateTerminate(
    self IN avtune_log_listaggclobtype,
    ReturnValue OUT CLOB,
    flags IN number) return number is
  begin
    ReturnValue := self.val;
    return ODCIConst.Success;
  end;

END;

/
--------------------------------------------------------
--  DDL for Type AWRBL_DETAILS_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRBL_DETAILS_TYPE" 
  as object (dbid                number
            ,baseline_id         number
            ,instance_number     number
            ,start_snap_id       number
            ,start_snap_time     timestamp(3)
            ,end_snap_id         number
            ,end_snap_time       timestamp(3)
            ,shutdown            varchar2(3)
            ,error_count         number
            ,pct_total_time      number)

/
--------------------------------------------------------
--  DDL for Type AWRBL_DETAILS_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRBL_DETAILS_TYPE_TABLE" 
  as table of AWRBL_DETAILS_TYPE

/
--------------------------------------------------------
--  DDL for Type AWRBL_METRIC_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRBL_METRIC_TYPE" force
  as object (baseline_name       varchar2(128)
            ,dbid                number
            ,instance_number     number
            ,beg_time            timestamp(3)
            ,end_time            timestamp(3)
            ,metric_name         varchar2(64)
            ,metric_unit         varchar2(64)
            ,num_interval        number
            ,interval_size       number
            ,average             number
            ,minimum             number
            ,maximum             number)

/
--------------------------------------------------------
--  DDL for Type AWRBL_METRIC_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRBL_METRIC_TYPE_TABLE" 
  as table of AWRBL_METRIC_TYPE

/
--------------------------------------------------------
--  DDL for Type AWRDRPT_TEXT_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRDRPT_TEXT_TYPE" 
  as object (output varchar2(320 CHAR))

/
--------------------------------------------------------
--  DDL for Type AWRDRPT_TEXT_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRDRPT_TEXT_TYPE_TABLE" 
  as table of AWRDRPT_TEXT_TYPE

/
--------------------------------------------------------
--  DDL for Type AWR_EXPORT_DUMP_ID_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWR_EXPORT_DUMP_ID_TYPE" 
  AS
    OBJECT (
      src_name        VARCHAR2(30)
    , src_dbid        NUMBER
    , begin_snap      NUMBER
    , end_snap        NUMBER
    , db_name         VARCHAR2(30)
    , db_version      VARCHAR2(17)
    , wr_version      NUMBER
   )

/
--------------------------------------------------------
--  DDL for Type AWR_OBJECT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWR_OBJECT" authid current_user
  under generic_plan_object
(sql_id          varchar2(13),
 dbid            number,
 con_dbid        number,
 plan_hash_value number,
 constructor function awr_object(sql_id varchar2,
                                 dbid number default null,
                                 con_dbid number default null,
                                 plan_hash_value number default null)
   return self as result,
overriding member function get_plan_rows return sql_plan_table_type)
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."AWR_OBJECT" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
8a3 477
gF9tC0rw5UlHp3NZl3bEEOtFrBEwg2NcuiATfI4Zxz8CYyIU99gioCXFKoMd+7A4ZlCrt9+u
px1+OAJnN9jZP3NK12KhhN/eK6KKx4baH6pLPe81XsZUqAhBTvVz79IMkUXW+yWkBQF361iE
s0cDMsl73yVBPr/oD/T/YLm3lS4dYirlcioj1lt9INl1rO3NYuhGZtZHIXLguKDYqrhEfOQk
aCxi14vH15BOY8lCXXGJLV/mvU5N8HHg18iLFbONJxZb7PFb66cbCb87Br5KgDKsuZ0OBaEK
JgrhFSex3o7PyNm13IMbOezJJK0/cvtIfHvzLnu0S2zfV9Y2P//xaSer6HOpb6IBBd8IN3zi
FWnBiAn2Aznd8kegJulX1vqmY1kcPLeAfRgDH+j8MSEQ9RLH/jpI2Geg+Vz6cqK3pQEm1cet
8sXHDfxKz0sRHsfUUfz0ZQCv52AgatUWqHTFJSqc8PXG8QfMctiOIH9y4C1DQpL/2RBvSmGY
V9RaABLBCl/xSxbp8TiJB/SFD5lfJVZH6Yhjur6NtemdqjJVzt+y5mh2Jf55dcSwO1p7jePv
UqijAlNhja3D5/F9xHRURmb+eGiuhkzhdWmO0oCXohxIDMsbFucDwNbMp2/MjYlPb2x66Ryi
uqbDuX+ju9mlCadDG0dCPrwLiFPDUleJYpbQRN6f88x5sGfp6ViAHkzwFgUInlyJKxP5QAKh
1G1Zzmn97vg4zKVWKNaFH2Ud0mIYDKkjyvxbibDC/56pdh1fGTxS/J3fpF6ttfL886vQN9wj
4JC+FoYD6IL8VmktluLWDY/9Fvsg6DPYOk5uaVE52p4vcexjKkVk3FOnShIv3mE3rDLBbP5U
odFCzlBuhGSLX7rXbCAyOt9RtKVPZhkCLsh+TrZP/P8HUk37inxMr3APskmU1aAasm00L1UL
NlhtRH9Zsp+kTHcb6NduYaQNR8ds1itxSpS/hqewCIBlSA/ot4D6DdbWSLSFOFC2H6/rIoVr
7zRAvPYiguiZnJ1Nv6Yh5nnXReiR+0f/KgyQiCnjz3fKxhFNiAzXPPR/drEI3Ba8p0EVdnZw
XL1SzkDdwbXnuFv+yqVrS3g9mUEdjeQInL0awspP+abH60k3

/
--------------------------------------------------------
--  DDL for Type AWR_OBJECT_INFO_TABLE_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWR_OBJECT_INFO_TABLE_TYPE" as table of AWR_OBJECT_INFO_TYPE

/
--------------------------------------------------------
--  DDL for Type AWR_OBJECT_INFO_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWR_OBJECT_INFO_TYPE" 
 as object (
             owner_name        VARCHAR2(128)
           , object_name       VARCHAR2(256)
           , subobject_name    VARCHAR2(256)
           , tablespace_name   VARCHAR2(64)
           , object_type       VARCHAR2(64)
           , partition_type    VARCHAR2(64)
           , index_type        VARCHAR2(64)
           , base_object_name  VARCHAR2(128)
           , base_object_owner VARCHAR2(128)
           , base_object_id    NUMBER
)

/
--------------------------------------------------------
--  DDL for Type AWRRPT_CLB_ARY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_CLB_ARY" IS VARRAY(30) OF CLOB

/
--------------------------------------------------------
--  DDL for Type AWRRPT_HTML_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_HTML_TYPE" 
  as object (output varchar2(8000 CHAR))

/
--------------------------------------------------------
--  DDL for Type AWRRPT_HTML_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_HTML_TYPE_TABLE" 
  as table of AWRRPT_HTML_TYPE

/
--------------------------------------------------------
--  DDL for Type AWRRPT_INSTANCE_LIST_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_INSTANCE_LIST_TYPE" FORCE as TABLE OF NUMBER

/
--------------------------------------------------------
--  DDL for Type AWRRPT_NUM_ARY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_NUM_ARY" IS VARRAY(30) of NUMBER

/
--------------------------------------------------------
--  DDL for Type AWRRPT_NUMBER_LIST_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_NUMBER_LIST_TYPE" FORCE as TABLE OF NUMBER

/
--------------------------------------------------------
--  DDL for Type AWRRPT_ROW_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_ROW_TYPE" 
  as object ( num_dfn AWRRPT_NUM_ARY,
              vch_dfn AWRRPT_VCH_ARY,
              clb_dfn AWRRPT_CLB_ARY)

/
--------------------------------------------------------
--  DDL for Type AWRRPT_TEXT_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_TEXT_TYPE" 
  as object (output varchar2(80 CHAR))

/
--------------------------------------------------------
--  DDL for Type AWRRPT_TEXT_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_TEXT_TYPE_TABLE" 
  as table of AWRRPT_TEXT_TYPE

/
--------------------------------------------------------
--  DDL for Type AWRRPT_VARCHAR256_LIST_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_VARCHAR256_LIST_TYPE" as TABLE OF VARCHAR2(256)

/
--------------------------------------------------------
--  DDL for Type AWRRPT_VCH_ARY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRRPT_VCH_ARY" IS VARRAY(30) OF VARCHAR2(80 CHAR)

/
--------------------------------------------------------
--  DDL for Type AWRSQRPT_TEXT_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRSQRPT_TEXT_TYPE" 
  as object (output varchar2(120 CHAR))

/
--------------------------------------------------------
--  DDL for Type AWRSQRPT_TEXT_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."AWRSQRPT_TEXT_TYPE_TABLE" 
  as table of AWRSQRPT_TEXT_TYPE

/
--------------------------------------------------------
--  DDL for Type BC_DDL_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_DDL_ARRAY_T" AS VARRAY(1) OF BC_DDL_T

/
--------------------------------------------------------
--  DDL for Type BC_DDL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_DDL_T" AS OBJECT
(
  SQL_TEXT              VARCHAR2(2000),
  TRANSACTION_ID	RAW(16),
  PROMOTION_TS		TIMESTAMP,
  CHAIN#        	NUMBER,
  BC_USER               VARCHAR2(128),
  BC_GUID		RAW(16),
  PEER_COUNT            NUMBER,
  CHAIN_GUIDS           RAW(2000),
  ATTRIBUTE             VARCHAR2(128),
  ATTRIBUTE_VALUE       VARCHAR2(128),
  PEER_NAME             VARCHAR2(128),
  NEW_CHAIN_GUID        RAW(16),
  DDL_TYPE              RAW(1),
  DEPENDENT_EPOCH#	NUMBER,
  SPARE1		NUMBER,
  SPARE2		RAW(2000)
)

/
--------------------------------------------------------
--  DDL for Type BC_DEPENDENCY_WATERMARK_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_DEPENDENCY_WATERMARK_ARRAY_T" AS VARRAY(65536) OF SYS.BC_DEPENDENCY_WATERMARK_T

/
--------------------------------------------------------
--  DDL for Type BC_DEPENDENCY_WATERMARK_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_DEPENDENCY_WATERMARK_T" AS OBJECT(
  CHAIN#      NUMBER,
  CHAIN_GUID  RAW(16),
  BLOCK#      NUMBER,
  ENTRY#      NUMBER);

/
--------------------------------------------------------
--  DDL for Type BC_EXEC_CONTEXT_OPN_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_EXEC_CONTEXT_OPN_ARRAY_T" AS VARRAY(4096) OF SYS.BC_EXEC_CONTEXT_OPN_T

/
--------------------------------------------------------
--  DDL for Type BC_EXEC_CONTEXT_OPN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_EXEC_CONTEXT_OPN_T" AS OBJECT
(
  OPERATION_TYPE    NUMBER,
  OPERATION_DEPTH   NUMBER,
  SCHEMA_NAME       VARCHAR2(128),
  PACKAGE_NAME      VARCHAR2(128),
  NAME              VARCHAR2(128),
  SHORT_SQL         VARCHAR2(4000),
  LONG_SQL_OFFSET   NUMBER,
  LONG_SQL_LENGTH   NUMBER,
  SMALL_MISC        RAW(2000),
  LARGE_MISC_OFFSET NUMBER,
  LARGE_MISC_LENGTH NUMBER)

/
--------------------------------------------------------
--  DDL for Type BC_EXEC_CONTEXT_TXN_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_EXEC_CONTEXT_TXN_ARRAY_T" AS VARRAY(4096) OF SYS.BC_EXEC_CONTEXT_TXN_T

/
--------------------------------------------------------
--  DDL for Type BC_EXEC_CONTEXT_TXN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_EXEC_CONTEXT_TXN_T" AS OBJECT
(
  TRANSACTION_ID               RAW(16),
  CHAIN#                       NUMBER,
  CHAIN_GUID                   RAW(16),
  PROMOTION_TS                 TIMESTAMP,
  BLOCK#                       NUMBER,
  START_OPERATIONS_INDEX       NUMBER,
  END_OPERATIONS_INDEX         NUMBER,
  START_DEPENDENT_TRAN_INDEX   NUMBER,
  END_DEPENDENT_TRAN_INDEX     NUMBER
)

/
--------------------------------------------------------
--  DDL for Type BC_GLOBAL_TRAN_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_GLOBAL_TRAN_ARRAY_T" AS VARRAY(65536) OF SYS.BC_GLOBAL_TRAN_T

/
--------------------------------------------------------
--  DDL for Type BC_GLOBAL_TRAN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_GLOBAL_TRAN_T" AS OBJECT(
  CHAIN#       NUMBER,
  PROMOTION_TS TIMESTAMP);

/
--------------------------------------------------------
--  DDL for Type BC_MARKER_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_MARKER_ARRAY_T" AS VARRAY(1) OF BC_MARKER_T

/
--------------------------------------------------------
--  DDL for Type BC_MARKER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_MARKER_T" AS OBJECT
(
  EPOCH#                NUMBER,
  PEER_ID               NUMBER,
  MARKER_TYPE           RAW(1),
  SPARE1                NUMBER,
  SPARE2                RAW(2000)
)

/
--------------------------------------------------------
--  DDL for Type BC_VOTE_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_VOTE_ARRAY_T" AS VARRAY(256) OF BC_VOTE_T

/
--------------------------------------------------------
--  DDL for Type BC_VOTE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BC_VOTE_T" AS OBJECT
(
  TRANSACTION_ID       RAW(16),
  CHAIN#               NUMBER,
  CHAIN_GUID           RAW(16),
  PROMOTION_TS         TIMESTAMP,
  ERROR#               NUMBER,
  ERROR_MESSAGE        VARCHAR2(4000)
)

/
-- Unable to render TYPE DDL for object SYS.BFILE with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.BINARY ROWID with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.BINARY_DOUBLE with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.BINARY_FLOAT with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type BITMAPAGGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."BITMAPAGGIMP" 
  authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT BitmapAggImp,
                                          outopn IN RAW,
                                          inpopn IN RAW)
    return pls_integer
    is language c
    name "BitmapAggInitialize"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      sctx,
      sctx INDICATOR STRUCT,
      sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY BitmapAggImp,
                                       value IN AnyData)
    return pls_integer
    is language c
    name "BitmapAggIterate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self INDICATOR STRUCT,
      self DURATION OCIDuration,
      value,
      value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY BitmapAggimp,
                                         returnValue OUT BLOB,
                                         flags IN number)
    return pls_integer
    is language c
    name "BitmapAggTerminate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self INDICATOR STRUCT,
      returnValue,
      returnValue INDICATOR sb2,
      returnValue DURATION OCIDuration,
      flags,
      flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY BitmapAggImp,
                                     valueB IN BitmapAggimp)
    return pls_integer
    is language c
    name "BitmapAggMerge"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self INDICATOR STRUCT,
      self DURATION OCIDuration,
      valueB,
      valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY BitmapAggImp)
    return pls_integer
    is language c
    name "KciCtxAggWrap"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self INDICATOR STRUCT,
      self DURATION OCIDuration,
      return INT
    )
);

/
-- Unable to render TYPE DDL for object SYS.BLOB with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.CANONICAL with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type CANSYNCREFARRAYTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CANSYNCREFARRAYTYPE" AS VARRAY(256) OF
Sys.CanSyncRefMessage;

/
--------------------------------------------------------
--  DDL for Type CANSYNCREFMESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CANSYNCREFMESSAGE" FORCE IS OBJECT (
          schema_name        VARCHAR2(128),
          table_name         VARCHAR2(128),
          mv_schema_name     VARCHAR2(128),
          mv_name            VARCHAR2(128),
          eligible           VARCHAR2(1),
          seq_num            NUMBER,
          msg_number         NUMBER,
          message            VARCHAR2(4000));

/
--------------------------------------------------------
--  DDL for Type CATRSIAGGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CATRSIAGGIMP" 
  authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx                 OUT CATRSIAggImp,
                                          outopn                IN RAW,
                                          inpopn                IN RAW,
                                          index_name            IN VARCHAR2,
                                          query                 IN VARCHAR2,
                                          result_set_descriptor IN CLOB,
                                          part_name             IN VARCHAR2,
                                          format                IN NUMBER,
                                          parallel_degree       IN NUMBER
                                          )
    return pls_integer
    is language c
    name "CATRSIAggInitialize"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      sctx,
      sctx                  INDICATOR STRUCT,
      sctx                  DURATION  OCIDuration,
      outopn                          OCIRaw,
      inpopn                          OCIRaw,
      index_name                      OCIString,
      index_name            INDICATOR sb4,
      query                           OCIString,
      query                 INDICATOR sb4,
      result_set_descriptor           OCILobLocator,
      result_set_descriptor INDICATOR sb4,
      part_name                       OCIString,
      part_name             INDICATOR sb4,
      format                          OCINumber,
      format                INDICATOR sb4,
      parallel_degree                 OCINumber,
      parallel_degree       INDICATOR sb4,
      return                          INT
    ),

  member function ODCIAggregateIterate(self  IN OUT NOCOPY CATRSIAggImp,
                                       value IN            CLOB)
    return pls_integer
    is language c
    name "CATRSIAggIterate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self  INDICATOR STRUCT,
      self  DURATION  OCIDuration,
      value,
      value INDICATOR sb2,
      return          INT
    ),

  member function ODCIAggregateTerminate(self        IN OUT NOCOPY CATRSIAggimp,
                                         returnValue OUT           CLOB,
                                         flags       IN            number)
    return pls_integer
    is language c
    name "CATRSIAggTerminate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self        INDICATOR STRUCT,
      returnValue,
      returnValue INDICATOR sb2,
      returnValue DURATION  OCIDuration,
      flags,
      flags       INDICATOR sb2,
      return                INT
    ),

  member function ODCIAggregateMerge(self   IN OUT NOCOPY CATRSIAggImp,
                                     valueB IN            CATRSIAggimp)
    return pls_integer
    is language c
    name "CATRSIAggMerge"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self   INDICATOR STRUCT,
      self   DURATION  OCIDuration,
      valueB,
      valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY CATRSIAggImp)
    return pls_integer
    is language c
    name "CATRSIAggWrap"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self,
      self   INDICATOR STRUCT,
      self   DURATION  OCIDuration,
      return INT
    )
);

/
-- Unable to render TYPE DDL for object SYS.CFILE with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.CHAR with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type CHNF$_DESC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_DESC" as object(
   registration_id number,
   transaction_id  raw(8),
   dbname          varchar2(30),
   event_type      number,
   numtables       number,
   table_desc_array   chnf$_tdesc_array,
   query_desc_array   chnf$_qdesc_array)

/
--------------------------------------------------------
--  DDL for Type CHNF$_QDESC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_QDESC" as object(
    queryid number,
    queryop number,
    table_desc_array chnf$_tdesc_array)

/
--------------------------------------------------------
--  DDL for Type CHNF$_QDESC_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_QDESC_ARRAY" as VARRAY(1073741824) of chnf$_qdesc

/
--------------------------------------------------------
--  DDL for Type CHNF$_RDESC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_RDESC" as object(
   opflags number,
   row_id varchar2(2000))

/
--------------------------------------------------------
--  DDL for Type CHNF$_RDESC_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_RDESC_ARRAY" as VARRAY(1073741824) of chnf$_rdesc

/
--------------------------------------------------------
--  DDL for Type CHNF$_REG_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_REG_INFO" as object (
       callback varchar2(64),
       qosflags number,
       timeout number,
       operations_filter number,
       transaction_lag number,
       ntfn_grouping_class        NUMBER,    -- ntfn grouping class
       ntfn_grouping_value        NUMBER,    -- ntfn grouping value
       ntfn_grouping_type         NUMBER,    -- ntfn grouping type
       ntfn_grouping_start_time   TIMESTAMP WITH TIME ZONE, -- grp start time
       ntfn_grouping_repeat_count NUMBER,    -- ntfn grp repeat count
       CONSTRUCTOR FUNCTION chnf$_reg_info(
         callback varchar2,
         qosflags number,
         timeout number)
       RETURN SELF AS RESULT ,   -- basic type without any frills
       CONSTRUCTOR FUNCTION chnf$_reg_info(
         callback varchar2,
         qosflags number,
         timeout number,
         operations_filter number,
         transaction_lag number)  -- 10gR2 type for backward compat
       RETURN SELF AS RESULT,
       CONSTRUCTOR FUNCTION chnf$_reg_info(
         callback varchar2,
         qosflags number,
         timeout number,
         operations_filter number,
         ntfn_grouping_class        NUMBER,
         ntfn_grouping_value        NUMBER,
         ntfn_grouping_type         NUMBER,
         ntfn_grouping_start_time   TIMESTAMP WITH TIME ZONE,
         ntfn_grouping_repeat_count NUMBER)
         RETURN SELF AS RESULT
         )                    -- depracating the transaction_lag param
 alter type     "SYS"."CHNF$_REG_INFO" modify attribute callback varchar2(257)
  cascade
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."CHNF$_REG_INFO" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
97c 21b
aVwiwup1rYFuv5/hDPcx3GaEMIAwg81cLdxqfC8BuepoUPsURi/v469SzXcVAFv4ccNvKOPh
DPfOtTdToZ7cJU0mNpmRWl0SuzFJmhKeO577WFg7jykyA0FA0MGcpWGTnR3HtqaPOaSTcvpU
yBytPtbdwRawrxh6FomLIZtmjd6Qfz9bS5Gncljte2T3EoYayb4d0m1ZtOhZJ6hfsEUjOS8e
K8jE59wRk2Fp0ZCxjjflT1ldnvYQXXHPkINC4iC/AFXPnIqDKY0hEWbeo82cdxFRfAJLVhmn
mQne09/MceiYukBKebvfiYDEn66+WtOESPCWjos39otoN2hs64d2hWN9GB2+SnVjL7sOBlGx
I6lI6agEREh6CQ0yFDzkJ5LMYrhvJJ0er+iDpIcMPau0/6+qhRWk9UZjun1PIc487lxzVLe1
TcZbi3yiWUB8olkbfKJZ4iQ/lxVRqVvpTs3THLIYP95lGHsaEraetfMAm2Tr1krj3ih7ZlNM
9Vnx/g7vJe0spONzkdOaSU/koHyv

/
--------------------------------------------------------
--  DDL for Type CHNF$_REG_INFO_OC4J
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_REG_INFO_OC4J" as object (
       network_ip_address varchar2(128),
       network_port number,
       qosflags number,
       timeout number,
       operations_filter number,
       transaction_lag number)

/
--------------------------------------------------------
--  DDL for Type CHNF$_TDESC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_TDESC" as object(
   opflags number,
   table_name varchar2(64),
   numrows number,
   row_desc_array chnf$_rdesc_array)
 alter type "SYS"."CHNF$_TDESC" modify attribute table_name varchar2(257)
  cascade

/
--------------------------------------------------------
--  DDL for Type CHNF$_TDESC_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CHNF$_TDESC_ARRAY" as VARRAY(1073741824) of chnf$_tdesc

/
-- Unable to render TYPE DDL for object SYS.CLOB with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type COAD_ADVICE_REC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COAD_ADVICE_REC" force as OBJECT (
     owner       dbms_id,
     apiObject   dbms_id,
     sqlObjOwn   dbms_id,
     sqlObject   varchar2(261),
     adviceType  number(38,0),
     disposition clob,
     sqlText     clob,
     dropText    clob )

/
--------------------------------------------------------
--  DDL for Type COAD_ADVICE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COAD_ADVICE_T" force is table of coad_advice_rec

/
--------------------------------------------------------
--  DDL for Type COLDICTREC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COLDICTREC" FORCE AS OBJECT(
  col_name   dbms_id,  -- bug # 19366477 - changed from VARCHAR2(30) to dbms_id
  col_type   number,
  col_def    varchar2(32767),
  col_null   number,
  col_flag   number,
  col_prop   number,
  col_unum   number,
  col_inum   number,
  col_obj    number,
  col_scale  number,
  h_bcnt     number,
  h_pfreq    number,
  col_len    number,
  cu_time    date,
  cu_ep      number,
  cu_ejp     number,
  cu_rp      number,
  cu_lp      number,
  cu_nejp    number,
  cu_np      number
);

/
--------------------------------------------------------
--  DDL for Type COLDICTTAB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COLDICTTAB" AS TABLE OF COLDICTREC;

/
--------------------------------------------------------
--  DDL for Type COLHISTREC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COLHISTREC" FORCE AS OBJECT(
    cind    integer,                    -- index into CRec structure
    bval    integer,                    -- bucket value
    edval   varchar2(240),              -- endpoint dump value
    enval   number,                     -- endpoint normalized value
    eaval   raw(64),                    -- endpoint actual value
    maxrep  number                      -- used to build freq hisotgrams
);

/
--------------------------------------------------------
--  DDL for Type COLHISTTAB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."COLHISTTAB" AS TABLE OF COLHISTREC;

/
-- Unable to render TYPE DDL for object SYS.CONTIGUOUS ARRAY with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type CREATE_TABLE_COST_COLINFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CREATE_TABLE_COST_COLINFO" is object
  (
                         col_type varchar(200),
                         col_size number
  )

/
--------------------------------------------------------
--  DDL for Type CREATE_TABLE_COST_COLUMNS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CREATE_TABLE_COST_COLUMNS" is varray(50000) of create_table_cost_colinfo

/
--------------------------------------------------------
--  DDL for Type CREC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CREC" FORCE AS OBJECT(
    name    dbms_id,                    -- bug # 19366477 - changed from
    type    number,                     -- c.type#
    sel     dbms_quoted_id,             -- select list item
    def     varchar2(32767),            -- c.default$
    alias   varchar2(30),               -- alias (null if unnecessary)
    nlable  number,                     -- c.null$
    unq     number,                     -- unique if not null
    ucol    number,                     -- c.col#
    icol    number,                     -- c.intcol#
    fixlen  number,                     -- fixed column length
    maxlen  number,                     -- max column length
    hind    integer,                    -- index into first ColHistTab entry
    pfreq   number,                     -- avg frequency based on previously
    gather  integer,                    -- flags indicating basic stats
    hgath   integer,                    -- flags indicating histograms
    bktnum  integer,                    -- # buckets for this histogram
    hreq    integer,                    -- histogram collection required
    freq    integer,                    -- frequency histogram if true
    aclonly integer,                    -- 3620168: only get avg col len
    snnv    number,                     -- sample number of non-null values
    sndv    number,                     -- sample number of distinct values
    snnvdv  number,                     -- sample non-null for dv
    slsv    number,                     -- linearly scalable values in sample
    nnv     number,                     -- number of non-null values
    nv      number,                     -- number of null values
    ndv     number,                     -- number of distinct values
    acl     number,                      -- average column length
    ccnt    number,                     -- > 0 if have histograms
    dens    number,                     -- density
    minval  raw(64),                    -- minimum
    maxval  raw(64),                    -- maximum
    nmin    number,                     -- normalized minimum
    nmax    number,                     -- normalized maximum
    dmin    varchar2(240),              -- 'dump'ed minimum
    dmax    varchar2(240)               -- 'dump'ed maximum
  );

/
--------------------------------------------------------
--  DDL for Type CSVLIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CSVLIST" as table of varchar2(300)

/
--------------------------------------------------------
--  DDL for Type CTAB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CTAB" AS TABLE OF CREC;

/
--------------------------------------------------------
--  DDL for Type CTXAGGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CTXAGGIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT CtxAggimp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "KciCtxAggInitialize"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY CtxAggimp,
                                       value IN AnyData) return pls_integer
    is language c
    name "KciCtxAggIterate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY CtxAggimp,
                                         returnValue OUT BLOB,
                                         flags IN number)
                  return pls_integer
    is language c
    name "KciCtxAggTerminate"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY CtxAggimp,
                                     valueB IN CtxAggimp) return pls_integer
    is language c
    name "KciCtxAggMerge"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY CtxAggimp)
                  return pls_integer
    is language c
    name "KciCtxAggWrap"
    library kci_ctxagg_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type CURSOR_CACHE_OBJECT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."CURSOR_CACHE_OBJECT" authid current_user
  under generic_plan_object
(sql_id       varchar2(13),
 child_number number,
 constructor function cursor_cache_object(sql_id varchar2,
                                          child_number number default null)
   return self as result,
 overriding member function get_plan_rows return sql_plan_table_type)
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."CURSOR_CACHE_OBJECT" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
6ec 3d1
fefEGqlMMZm8x2x97cMydrmaCRAwg2NcVSATfC+ax7UYt5IvZukQfRpcJ6Bb4G5A9Gf2WYN6
k0Ywsv0PRIB5M7G7dEYaTIUbsum0F5pzub8scc6bQRXbA6cvednFlumOYP0+mz0oiD5Lc22Z
pga+Ihf77hzW3o/TSBLRyKk6HLbbFILFNPp48lPuJFcVYXA4ZWWCMYHnebU6qIIFLUb9R0mJ
NZhU9Sc5y4CzUkAqBIx6cNHOd1isKYx9HhIavXxrv2G61SkFChLG9QK7RF9pU3OesYZqXAy2
rhNVsz3ab024VtDQBH0AMrPT6uRCmZd1eTG5pEfeeQVDKUrAzMc4GYzovtCmALHGaG5Xw7hW
HYc8N6Z6NoliRKoGTMXwcrF4D0hAYus8b9xrETx7D4bRbA3XW3HDI4hx4IVU38rocrIGraN8
Iycr7RRRWhVZiToKaZjmqzHfoWBpnRIe2AbDK8VZbSvzm+anaxhOWSCBo4H9eAAWws9igBKo
qteRMaGTdRziFRTLcg4N+f1MpGdqyvCq3t3yQAGg88xBfl5dNghFLCbnDFg+N8VLpwKDXw6F
ClO9xZfVArtLccaI0wmY89if8kFtCXmRPsPOX3x15Qk99odugWQnv7ICUwkBNOawlSshuYY0
MdKc6egCTRh8FRRGzBQK8o5joku7UlHILmLS+JbHkNt7h0yP8zTY8XqSvpaApFC6g9/GuOMs
Jyg89DOkQcOQZSDLDfEth2ONMOs7MIFWjRGwb58BAWj8GwDqvp0kxLMb3Dy0x7UdZXw7AinT
J7JAsGoIdQLv4MLb35h2XxMo0ny8uMJ6zNO4njPP3GIF21Xu2XlcfpwSTPmDA92xHU1Y3owo
jAqEG9KHcmNKsYZfRY8IiAEijwUAZjQs7wfM/sbOJ64kFYd2OJZZSQ7hwe/5EjTHuKkk4SIi
imOf1MJY2buw0UH8piJzOYZVZHo=

/
-- Unable to render TYPE DDL for object SYS.DATE with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type DBMS_AW$_COLUMNLIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_AW$_COLUMNLIST_T" AS TABLE OF VARCHAR2(300)

/
--------------------------------------------------------
--  DDL for Type DBMS_AW$_DIMENSION_SOURCES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_AW$_DIMENSION_SOURCES_T" 
   AS TABLE OF dbms_aw$_dimension_source_t

/
--------------------------------------------------------
--  DDL for Type DBMS_AW$_DIMENSION_SOURCE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_AW$_DIMENSION_SOURCE_T" AS OBJECT
   (dimname     VARCHAR2(300),
    columnname  VARCHAR2(300),
    sourcevalue VARCHAR2(32767),
    dimtype     NUMBER(3,0),
    hiercols    dbms_aw$_columnlist_t,
    partby      NUMBER(10,0))

/
--------------------------------------------------------
--  DDL for Type DBMS_CLRPARAMTABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CLRPARAMTABLE" AS TABLE OF DBMS_CLRType;

/
--------------------------------------------------------
--  DDL for Type DBMS_CLRTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CLRTYPE" FORCE AS OBJECT (
  paramType             NUMBER(2),
  paramNull             NUMBER(2),
  paramDirection        NUMBER(2),
  typemapping           NUMBER(4),
  intParam              INTEGER,
  floatParam            BINARY_FLOAT,
  doubleParam           BINARY_DOUBLE,
  numberParam           NUMBER,
  dateParam             DATE,
  timestampParam        TIMESTAMP,
  timestampTZParam      TIMESTAMP WITH TIME ZONE,
  timestampLTZParam     TIMESTAMP WITH LOCAL TIME ZONE,
  intervalDSParam       INTERVAL DAY TO SECOND,
  intervalYMParam       INTERVAL YEAR TO MONTH,
  charParam             VARCHAR2(32767),
  varcharParam          VARCHAR2(32767),
  longParam             VARCHAR2(32760),
  ncharParam            NVARCHAR2(32767),
  nvarcharParam         NVARCHAR2(32767),
  rawParam              RAW(32767),
  longRawParam          RAW(32760),
  clobParam             CLOB,
  nclobParam            NCLOB,
  bfileParam            BFILE,
  blobParam             BLOB,
  rowidParam            VARCHAR2(18),
  xmltypeParam          XMLType,
  CONSTRUCTOR FUNCTION DBMS_CLRType(paramType IN BINARY_INTEGER,
    paramDirection IN BINARY_INTEGER, typemapping IN BINARY_INTEGER)
    RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."DBMS_CLRTYPE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
41f 199
m6WGBxMZmszs729iboPhfjA4VcUwgwK3AK5qfC9AWPjVSDa9qC0Jf87VryU6dpByeWol9JCN
qq5u498nLQOiYU/BAE+2gNSvN0qfNgqEe/2ROjr54U+fphsJ0/9gZoSc+uPQ9T3oj4YOVAJl
4a4OAD4cckHbgUpPsOGmA3AAmGzPIDWhWyp0QZIS5CEfOElYvfFqy8Ps6D6MVmInsRLsY+YP
4nM07WoBwp3zFu9v7oFvcf1zbQ8rK/xFhvq6Luol9am+Z3+XP9V3OMNcEQs8fSeJwFBKCpNs
PRrOj/FNfH6em74mcFU+LEoonnmDZdRpgkcH5UEIDlMCfwkPEEI7ynmOyTJ+zTHdOYzixHep
RU6BEw79NUqAIPaljktotKqlmxONLe+Ymo3GapbiOkT1

/
--------------------------------------------------------
--  DDL for Type DBMS_CUBE_UTIL_DFLT_MSR_R
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CUBE_UTIL_DFLT_MSR_R" force
  as object (owner             dbms_id,
             cube_name         dbms_id,
             default_measure   dbms_id )

/
--------------------------------------------------------
--  DDL for Type DBMS_CUBE_UTIL_DFLT_MSR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CUBE_UTIL_DFLT_MSR_T" force
  as table of dbms_cube_util_dflt_msr_r

/
--------------------------------------------------------
--  DDL for Type DBMS_CUBE_UTIL_EXT_MD_R
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CUBE_UTIL_EXT_MD_R" force
  as object (owner             dbms_id,
             dimension_name    dbms_id,
             hierarchy_name    dbms_id,
             default_member    varchar2(4000),
             depth_count       number,
             depth             number,
             depth_cardinality number)

/
--------------------------------------------------------
--  DDL for Type DBMS_CUBE_UTIL_EXT_MD_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_CUBE_UTIL_EXT_MD_T" force
  as table of dbms_cube_util_ext_md_r

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_CONTEXT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_CONTEXT_T" 
    authid definer
as object (
    principal   varchar2(32),
    acl         varchar2(1024),
    owner       varchar2(32),
    asof        timestamp,
    read_only   integer
);

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_LIST_ITEMS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_LIST_ITEMS_T" 
    as table of dbms_dbfs_content_list_item_t;

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_LIST_ITEM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_LIST_ITEM_T" 
    authid definer
as object (
    path        varchar2(1024),
    item_name   varchar2(256),
    item_type   integer
);

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_PROPERTIES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_PROPERTIES_T" as
    table of dbms_dbfs_content_property_t;

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_PROPERTY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_PROPERTY_T" 
    authid definer
as object (
    propname    varchar2(32),
    propvalue   varchar2(1024),
    typecode    integer
);

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_CONTENT_RAW_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_CONTENT_RAW_T" 
    as table of raw(32767);

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_HS_ITEM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_HS_ITEM_T" 
    authid definer
as object (
    storename  varchar2(ORA_MAX_NAME_LEN),
    storeowner varchar2(ORA_MAX_NAME_LEN),
    path        varchar2(1024),
    contentfilename   varchar2(1024)
);

/
--------------------------------------------------------
--  DDL for Type DBMS_DBFS_HS_LITEMS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DBFS_HS_LITEMS_T" 
    as table of dbms_dbfs_hs_item_t;

/
--------------------------------------------------------
--  DDL for Type DBMS_DEBUG_VC2COLL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_DEBUG_VC2COLL" is table of varchar2(1000)

/
--------------------------------------------------------
--  DDL for Type DBMS_LOBUTIL_DEDUPSET_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_LOBUTIL_DEDUPSET_T" AS OBJECT
(
    ismem   VARCHAR(1),     -- is this lob a member of a dedup set? (Y/N)
    setid   RAW(10),        -- deduplication setid
    lobid   RAW(10),        -- this lobid
    nmem    NUMBER,         -- number of members in set
    fhash   RAW(80),        -- full hash of set
    phash   RAW(80)         -- prefix hash of set
);

/
--------------------------------------------------------
--  DDL for Type DBMS_LOBUTIL_INODE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_LOBUTIL_INODE_T" AS OBJECT
(
    lobid   RAW(10),    -- lobid
    flags   NUMBER,     -- inode flags
    length  NUMBER,     -- lob length
    version NUMBER,     -- lob version
    extents NUMBER,     -- #extents in inode
    lhb     NUMBER      -- lhb dba
);

/
--------------------------------------------------------
--  DDL for Type DBMS_LOBUTIL_LOBEXTENTS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_LOBUTIL_LOBEXTENTS_T" 
    AS
    TABLE OF dbms_lobutil_lobextent_t;

/
--------------------------------------------------------
--  DDL for Type DBMS_LOBUTIL_LOBEXTENT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_LOBUTIL_LOBEXTENT_T" FORCE AS OBJECT
(
    rid     VARCHAR(32),    -- rowid proxy
    row#    NUMBER,         -- rownum proxy
    lobid   RAW(10),        -- lobid
    extent# NUMBER,         -- extent# [0 .. ] for a lobmap
    hole    VARCHAR(1),     -- is the extent a hole? (y/n)
    cont    VARCHAR(1),     -- is the extent a superchunk continuation? (y/n)
    over    VARCHAR(1),     -- is the chunk an overallocation? (y/n)
    rdba    NUMBER,         -- rdba of extent start
    nblks   NUMBER,         -- #blocks in extent
    offset  NUMBER,         -- logical offset of extent start
    length  NUMBER          -- logical length of extent
);

/
--------------------------------------------------------
--  DDL for Type DBMS_LOBUTIL_LOBMAP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_LOBUTIL_LOBMAP_T" AS OBJECT
(
    lobid   RAW(10),    -- lobid
    eflag   NUMBER,     -- extent flags
    rdba    NUMBER,     -- extent header rdba
    nblks   NUMBER,     -- #blocks in extent
    offset  NUMBER,     -- offset of extent header
    length  NUMBER      -- logical length of extent
);

/
--------------------------------------------------------
--  DDL for Type DBMS_MAX_STRING_SIZE_REC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MAX_STRING_SIZE_REC" force as object
( type         varchar2(128),
  object_owner dbms_id,
  object_name  dbms_id,
  column_name  dbms_id,
  reason       varchar2(4000)
) not persistable;

/
--------------------------------------------------------
--  DDL for Type DBMS_MAX_STRING_SIZE_TBL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MAX_STRING_SIZE_TBL" force
 as table of (dbms_max_string_size_rec)
 not persistable;

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_FUNCTION_R
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_FUNCTION_R" FORCE AS OBJECT(
    FUNCTION_NAME VARCHAR2(128),
    CAPTION VARCHAR2(128),
    DESCRIPTION VARCHAR2(1000),
    PARAM_LIST VARCHAR2(1000),
    INTERFACE_NAME VARCHAR2(128),
    object VARCHAR2(128))

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_FUNCTION_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_FUNCTION_T" AS TABLE OF
    DBMS_MDX_ODBO_FUNCTION_R

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_KEYWORD_R
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_KEYWORD_R" FORCE AS OBJECT(
    KEYWORD_NAME VARCHAR2(128))

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_KEYWORD_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_KEYWORD_T" AS TABLE OF
    DBMS_MDX_ODBO_KEYWORD_R

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_PROPVAL_R
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_PROPVAL_R" FORCE AS OBJECT(
    PROPERTY_VALUE NUMBER)

/
--------------------------------------------------------
--  DDL for Type DBMS_MDX_ODBO_PROPVAL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_MDX_ODBO_PROPVAL_T" AS TABLE OF
    DBMS_MDX_ODBO_PROPVAL_R

/
--------------------------------------------------------
--  DDL for Type DBMS_OBJECTS_UTILS_TINFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OBJECTS_UTILS_TINFO" as object (
name       dbms_id,
objid      number,
toid       raw(16),
hashcode   raw(17),
version    number,
stime      date
);

/
--------------------------------------------------------
--  DDL for Type DBMS_OBJECTS_UTILS_TNAME
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OBJECTS_UTILS_TNAME" force as object (
schema  varchar2(128),
typname varchar2(128)
);

/
--------------------------------------------------------
--  DDL for Type DBMS_OBJECTS_UTILS_TNAMEARR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OBJECTS_UTILS_TNAMEARR" as table of
dbms_objects_utils_tname;

/
--------------------------------------------------------
--  DDL for Type DBMS_OBJECTS_UTILS_TSELEM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OBJECTS_UTILS_TSELEM" force as object (
objid     number,
source    varchar2(4000)
);

/
--------------------------------------------------------
--  DDL for Type DBMS_OBJECTS_UTILS_TSOURCE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OBJECTS_UTILS_TSOURCE" as varray(100) of
dbms_objects_utils_tselem;

/
--------------------------------------------------------
--  DDL for Type DBMS_OPTIM_BUGVALOBTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OPTIM_BUGVALOBTYPE"   FORCE as object(fix number, val number) NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type DBMS_OPTIM_FCTABTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_OPTIM_FCTABTYPE"   as table of (dbms_optim_bugValObType) NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type DBMSOUTPUT_LINESARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMSOUTPUT_LINESARRAY" IS
  VARRAY(2147483647) OF VARCHAR2(32767);

/
--------------------------------------------------------
--  DDL for Type DBMS_RESULT_CACHE_NSP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_RESULT_CACHE_NSP" is VARRAY(100) OF VARCHAR2(100);

/
--------------------------------------------------------
--  DDL for Type DBMS_RESULT_CACHE_SUM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_RESULT_CACHE_SUM" is VARRAY(100) OF NUMBER;

/
--------------------------------------------------------
--  DDL for Type DBMSSTATNUMTAB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMSSTATNUMTAB" AS TABLE OF Number;

/
--------------------------------------------------------
--  DDL for Type DBMS_UADV_ARR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_UADV_ARR" as VARRAY(100) of NUMBER;

/
--------------------------------------------------------
--  DDL for Type DBMS_XA_XID
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XA_XID" FORCE as OBJECT (
  FORMATID NUMBER,
  GTRID RAW(64),
  BQUAL RAW(64),
  constructor function DBMS_XA_XID(GTRID in NUMBER)
    return self as result,
  constructor function DBMS_XA_XID(GTRID in RAW, BQUAL in RAW)
    return self as result,
  constructor function DBMS_XA_XID(
      FORMATID in NUMBER,
      GTRID in RAW,
      BQUAL in RAW default HEXTORAW('00000000000000000000000000000001'))
    return self as result
)
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."DBMS_XA_XID" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
355 171
gDqnF0l1hQJlIb9MQFAyHZO6yDcwgzsJr9wdqC+BiupHO3klIblchvtvVKGfNQeoVQD3TXO1
D32mDeIuCycry3wdTosIHFDS5TUjKjfxhFqMWoxcyhUAZx5Myl9iQja2TAw8mEI9Re9dox9b
JlJqpqZ3jrM1UO3uHG5AtLa0aC78/0UJia6/1IbK4+7Qci8mrhYzmCs28l23oNyPidjvVd5x
ZBwi7GrBEuvY366assU6bIMOLNEIY8DLjSDM0oiSUYBvSTNZCPhXXuo3rTzcCMCYLjz7gnlr
8bF+9N6ZTNWvKq7yuFyKYqOZy4/PzDyTtcYz9ZtqX+sZaNNpg+PYtZYgA9vGZM5PWZfrVfPr
wP9R

/
--------------------------------------------------------
--  DDL for Type DBMS_XA_XID_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XA_XID_ARRAY" as TABLE of DBMS_XA_XID

/
--------------------------------------------------------
--  DDL for Type DBMS_XPLAN_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XPLAN_TYPE" FORCE
  as object (plan_table_output varchar2(4000));

/
--------------------------------------------------------
--  DDL for Type DBMS_XPLAN_TYPE_TABLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XPLAN_TYPE_TABLE" 
  as table of dbms_xplan_type;

/
--------------------------------------------------------
--  DDL for Type DBMS_XS_NSATTR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XS_NSATTR" FORCE AS OBJECT
(
  --- Member variables
  namespace        varchar2(130),  /* Namespace name, 128 + 2 = 130 char
                                      long to allow case sensitive (double
                                      quoted) 128 char namespace names   */
  attribute        varchar2(4000),                     /* Attribute name */
  attribute_value  varchar2(4000),                    /* Attribute value */

  --- Constructor for DBMS_XS_NSATTR type
  --- Only namespace name is mandatory
  CONSTRUCTOR FUNCTION DBMS_XS_NSATTR(
     namespace         IN VARCHAR2,
     attribute         IN VARCHAR2 DEFAULT NULL,
     attribute_value   IN VARCHAR2 DEFAULT NULL)
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."DBMS_XS_NSATTR" AS
  CONSTRUCTOR FUNCTION DBMS_XS_NSATTR(
     namespace         IN VARCHAR2,
     attribute         IN VARCHAR2 DEFAULT NULL,
     attribute_value   IN VARCHAR2 DEFAULT NULL)
  RETURN SELF AS RESULT
  AS
  BEGIN
    SELF.namespace := namespace;
    SELF.attribute := attribute;
    SELF.attribute_value := attribute_value;
    RETURN;
  END;
END;

/
--------------------------------------------------------
--  DDL for Type DBMS_XS_NSATTRLIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBMS_XS_NSATTRLIST" AS VARRAY(1000) OF DBMS_XS_NSATTR;

/
--------------------------------------------------------
--  DDL for Type DBURITYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DBURITYPE" 
  authid current_user under sys.UriType
(
 -- url varchar2(4000),
  spare raw(2000),
  overriding member function getExternalUrl return varchar2 deterministic,
  overriding member function getUrl return varchar2 deterministic,
  -- returns the clob value of the pointed to URL
  overriding member function getClob RETURN clob,
  overriding member function getBlob RETURN blob,
  overriding member function getBlob(csid IN NUMBER) RETURN blob,
  static function createuri(dburi in varchar2) return dburitype,
  -- new fcns in 9.2
  overriding member function getXML return sys.XMLType,
  constructor function DBUriType(url in varchar2, spare in raw := null)
    return self as result,
  overriding member function getContentType RETURN varchar2,
  overriding member function getClob(content OUT varchar2) RETURN clob,
  overriding member function getBlob(content OUT varchar2) RETURN blob,
  overriding member function getXML(content OUT varchar2)
    RETURN sys.XMLType
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."DBURITYPE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
ec7 522
yh8/dK4PhCmStPSJHJJiXV74tFQwg1UrVSDrfC/BvqqV3pahooMQ50CiOIVSaEdmUsXGN4He
4S1bGvsLqyXIM8bHn4rboQPRDq8dVXcbvJiac7lqIgrX7DUJ6P1at5KSA5JCMvvdCjF0prXZ
v1nyQcD3Na8YRqFUPazFh56FdVFCWKmR5afhR4KD+z/AZsLskXQW5wl8tPj5Q8aBsIoGQIc/
+FOxTaWi095u8j9KIKVBCl4OY2mKWYiNKvcR2HXYyqAef8NWDzdz7mZDiU0J5mORLlx+R+TQ
Q6c88QT/bEO5OocBKCqtGFXFo+CpQt4Us8AzcEjTlnj6iWgUtV5IG2NJGpSu87aiO0OzVEUU
CvxxN5O67I2NKSF8srDq06dSs7c0z83sgl+nAI6JcPKUYeRRyiBYOUz6wnzl1Hs51yYNZfWr
C+3bontrmw1HkCnaZik+94DI/KOUcaXyUicLHuO6zXCdiRQurJjaRnW5KPZyGso6LPiVidjn
lYN5b9hRkde4qIr39OgDrdWjbz3oo48K3P6n9gTMo2n650BeXTi6nREpo2kTiJ5eyxvtbEZl
QQc+LfCV6wPi7bFCMv+zFAvCPgCBlbol8vMm/7Fs0Upa9xq38Kh4d6uRgMV6Iz9+E8u/YSkO
vOQxr683XIVYU08wnHDBW7oi56d5hc6XRBy9OO2HguTUg9QvNL3gdSyjW88BIa6Ppnc+x0PA
NC8O5bbWyk5U9qOCE6A3HfbokDDpQs34ghwp49k/UbtbGYQh/LZ/47zNb0sPY1XdHEfrhHLW
CLM3XzB9Pd2LR6wocIbLEbm9ixCqzactS7xfQ5QeJsljxTWJC+XhcmhcxGV87XJLIDyCq3gI
snqBfwGwGJZkhw3Ct7dYBf7oKX9tzrcmXusNfL8gNyL7ahbjjz52q8hMO0iNC3ntA+5zsvXH
UhIDqjI67k6xcNUOYu0FlpyvK3GMlROfUezWUEI+9j1BnrO0VdlKe3ikxq42EOlU0nL6r03S
jSPW9XzTSdTIegRqhVCuHJZAXfPgUMfeF+eYi1XDBrLIPVAcjGN4zoo/3YLm0E6ncYJ4gXff
6mAQY4NmFxSkDacxaWhn0jki03nR92OcyP9nrkRyC3HuqMbSGBS7MjRR/1KYy4YdCTHTR909
TC3gAGVOq+KQOeDF+m18F9t3xd0kEPDWi+gGM/UDzc2vCrKGas5Cjvu564sngldLLjz47/9U
pPiwS8wnZncnkq+33wiBeLXL38ayE3OaUU4GZOt/Y3MH9c8R8Ck7SjitBLFrkh76lmorI+I=


/
--------------------------------------------------------
--  DDL for Type DDL_LCR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DDL_LCR_T" AS OBJECT ("SYS_XDBPD$" "XDB"."XDB$RAW_LIST_T","source_database_name" VARCHAR2(128 CHAR),"command_type" VARCHAR2(4000 CHAR),"current_schema" VARCHAR2(128 CHAR),"ddl_text" CLOB,"object_type" VARCHAR2(4000 CHAR),"object_owner" VARCHAR2(128 CHAR),"object_name" VARCHAR2(128 CHAR),"logon_user" VARCHAR2(128 CHAR),"base_table_owner" VARCHAR2(128 CHAR),"base_table_name" VARCHAR2(128 CHAR),"tag" RAW(2000),"transaction_id" VARCHAR2(4000 CHAR),"scn" NUMBER,"extra_attribute_values" "LCR_EXTRA_ATTRIBUTE_VALUES_T")FINAL INSTANTIABLE 

/
-- Unable to render TYPE DDL for object SYS.DECIMAL with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type DIR_ENTRIES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DIR_ENTRIES_T" force
   as table of (dir_entry_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type DIR_ENTRY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DIR_ENTRY_T" force
 as object (
        path        varchar2(1024),              /* dbms_dbfs_content.path_t */
        item_name   varchar2(256),               /* dbms_dbfs_content.name_t */
        st_ino      integer,
        st_mode     integer,
        st_nlink    integer,
        st_uid      integer,
        st_gid      integer,
        st_size     integer,
        st_blksize  integer,
        st_blocks   integer,
        st_atime    integer,
        st_mtime    integer,
        st_ctime    integer,
        st_atimens  integer,
        st_mtimens  integer,
        st_ctimens  integer
) not persistable;

/
--------------------------------------------------------
--  DDL for Type DIRNAMESMH
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DIRNAMESMH" as varray(2) of varchar2(2000);

/
--------------------------------------------------------
--  DDL for Type DM_CENTROID
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CENTROID" 
                                       as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,mean                  number
  ,mode_value            varchar2(4000)
  ,variance              number)

/
--------------------------------------------------------
--  DDL for Type DM_CENTROIDS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CENTROIDS" 
                                       as table of dm_centroid

/
--------------------------------------------------------
--  DDL for Type DM_CHILD
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CHILD" 
                                       as object
  (id                    number)

/
--------------------------------------------------------
--  DDL for Type DM_CHILDREN
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CHILDREN" 
                                       as table of dm_child

/
--------------------------------------------------------
--  DDL for Type DM_CLUSTER
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CLUSTER" 
                                       as object
  (id                    number
  ,cluster_id            varchar2(4000)
  ,record_count          number
  ,parent                number
  ,tree_level            number
  ,dispersion            number
  ,split_predicate       dm_predicates
  ,child                 dm_children
  ,centroid              dm_centroids
  ,histogram             dm_histograms
  ,rule                  dm_rule)

/
--------------------------------------------------------
--  DDL for Type DM_CLUSTERS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CLUSTERS" 
                                       as table of dm_cluster

/
--------------------------------------------------------
--  DDL for Type DM_CONDITIONAL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CONDITIONAL" 
                                       as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,attribute_str_value   varchar2(4000)
  ,attribute_num_value   number
  ,conditional_probability number)

/
--------------------------------------------------------
--  DDL for Type DM_CONDITIONALS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_CONDITIONALS" 
                                       as table of dm_conditional

/
--------------------------------------------------------
--  DDL for Type DM_COST_ELEMENT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_COST_ELEMENT" 
                                       as object (
  actual      varchar2(4000),
  predicted   varchar2(4000),
  cost        number)

/
--------------------------------------------------------
--  DDL for Type DM_COST_MATRIX
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_COST_MATRIX" 
                                       as table of dm_cost_element

/
--------------------------------------------------------
--  DDL for Type DM_EM_COMPONENT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_EM_COMPONENT" 
                                       as object
  (info_type             VARCHAR2(30)
  ,component_id          NUMBER
  ,cluster_id            NUMBER
  ,attribute_name        VARCHAR2(4000)
  ,covariate_name        VARCHAR2(4000)
  ,attribute_value       VARCHAR2(4000)
  ,value                 NUMBER
  )

/
--------------------------------------------------------
--  DDL for Type DM_EM_COMPONENT_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_EM_COMPONENT_SET" 
                                       as table of dm_em_component

/
--------------------------------------------------------
--  DDL for Type DM_EM_PROJECTION
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_EM_PROJECTION" 
                                       as object
  (feature_name          VARCHAR2(4000)
  ,attribute_name        VARCHAR2(4000)
  ,attribute_subname     VARCHAR2(4000)
  ,attribute_value       VARCHAR2(4000)
  ,coefficient           NUMBER
  )

/
--------------------------------------------------------
--  DDL for Type DM_EM_PROJECTION_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_EM_PROJECTION_SET" 
                                       as table of dm_em_projection

/
--------------------------------------------------------
--  DDL for Type DM_GLM_COEFF
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_GLM_COEFF" 
                                       as object
  (class                 varchar2(4000)
  ,attribute_name        VARCHAR2(4000)
  ,attribute_subname    VARCHAR2(4000)
  ,attribute_value       VARCHAR2(4000)
  ,feature_expression    VARCHAR2(4000)
  ,coefficient           NUMBER
  ,std_error             NUMBER
  ,test_statistic        NUMBER
  ,p_value               NUMBER
  ,vif                   NUMBER
  ,std_coefficient       NUMBER
  ,lower_coeff_limit     NUMBER
  ,upper_coeff_limit     NUMBER
  ,exp_coefficient       BINARY_DOUBLE
  ,exp_lower_coeff_limit BINARY_DOUBLE
  ,exp_upper_coeff_limit BINARY_DOUBLE
  )

/
--------------------------------------------------------
--  DDL for Type DM_GLM_COEFF_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_GLM_COEFF_SET" 
                                       as table of dm_glm_coeff

/
--------------------------------------------------------
--  DDL for Type DM_HISTOGRAM_BIN
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_HISTOGRAM_BIN" 
                                       as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,bin_id                number
  ,lower_bound           number
  ,upper_bound           number
  ,label                 varchar2(4000)
  ,count                 number)

/
--------------------------------------------------------
--  DDL for Type DM_HISTOGRAMS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_HISTOGRAMS" 
                                       as table of dm_histogram_bin

/
--------------------------------------------------------
--  DDL for Type DM_ITEM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_ITEM" 
                                       as object (
  attribute_name        varchar2(4000),
  attribute_subname     varchar2(4000),
  attribute_num_value   number,
  attribute_str_value   varchar2(4000))

/
--------------------------------------------------------
--  DDL for Type DM_ITEMS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_ITEMS" 
                                       as table of dm_item

/
--------------------------------------------------------
--  DDL for Type DM_ITEMSET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_ITEMSET" 
                                       as object
  (itemset_id            integer
  ,items                 dm_items
  ,support               number
  ,number_of_items       number)

/
--------------------------------------------------------
--  DDL for Type DM_ITEMSETS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_ITEMSETS" 
                                       as table of dm_itemset

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_GLOBAL_DETAIL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_GLOBAL_DETAIL" 
                                       as object
  (global_detail_name    VARCHAR2(30)
  ,global_detail_value   number)

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_GLOBAL_DETAILS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_GLOBAL_DETAILS" 
                                       as table of dm_model_global_detail

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_SETTING
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_SETTING" 
                                       as object
  (setting_name          varchar2(30)
  ,setting_value         varchar2(128))
 alter type "SYS"."DM_MODEL_SETTING" 
 modify attribute setting_value varchar2(4000) cascade

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_SETTINGS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_SETTINGS" 
                                      
  as table of dm_model_setting

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_SIGNATURE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_SIGNATURE" 
                                      
  as table of dm_model_signature_attribute

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_SIGNATURE_ATTRIBUTE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_SIGNATURE_ATTRIBUTE" 
                                       as object
  (attribute_name        varchar2(30)
  ,attribute_type        varchar2(106))
 alter type "SYS"."DM_MODEL_SIGNATURE_ATTRIBUTE" 
 modify attribute attribute_name varchar2(130) cascade

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_TEXT_DF
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_TEXT_DF" 
                                       as object
  (attribute_name      varchar2(30)
  ,feature_name        varchar2(4000)
  ,frequency           number)
 alter type "SYS"."DM_MODEL_TEXT_DF" 
 modify attribute attribute_name varchar2(130) cascade

/
--------------------------------------------------------
--  DDL for Type DM_MODEL_TEXT_DFS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_MODEL_TEXT_DFS" 
                                      
  as table of DM_MODEL_TEXT_DF

/
--------------------------------------------------------
--  DDL for Type DM_NB_DETAIL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NB_DETAIL" 
                                       as object
  (target_attribute_name varchar2(30)
  ,target_attribute_str_value varchar2(4000)
  ,target_attribute_num_value number
  ,prior_probability     number
  ,conditionals          dm_conditionals)
 alter type "SYS"."DM_NB_DETAIL" 
 modify attribute target_attribute_name varchar2(130) cascade

/
--------------------------------------------------------
--  DDL for Type DM_NB_DETAILS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NB_DETAILS" 
                                       as table of dm_nb_detail

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_BINARY_DOUBLE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_BINARY_DOUBLE" 
                                       as object
  (attribute_name        varchar2(4000)
  ,value                 binary_double)

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_BINARY_DOUBLES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_BINARY_DOUBLES" 
                                      
  as table of dm_nested_binary_double

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_BINARY_FLOAT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_BINARY_FLOAT" 
                                       as object
  (attribute_name        varchar2(4000)
  ,value                 binary_float)

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_BINARY_FLOATS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_BINARY_FLOATS" 
                                      
  as table of dm_nested_binary_float

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_CATEGORICAL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_CATEGORICAL" 
                                       as object
  (attribute_name        varchar2(4000)
  ,value                 varchar2(4000))

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_CATEGORICALS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_CATEGORICALS" 
                                      
  as table of dm_nested_categorical

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_NUMERICAL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_NUMERICAL" 
                                       as object
  (attribute_name        varchar2(4000)
  ,value                 number)

/
--------------------------------------------------------
--  DDL for Type DM_NESTED_NUMERICALS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NESTED_NUMERICALS" 
                                      
  as table of dm_nested_numerical

/
--------------------------------------------------------
--  DDL for Type DM_NMF_ATTRIBUTE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NMF_ATTRIBUTE" 
                                       as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,attribute_value       varchar2(4000)
  ,coefficient           number)

/
--------------------------------------------------------
--  DDL for Type DM_NMF_ATTRIBUTE_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NMF_ATTRIBUTE_SET" 
                                       as table of dm_nmf_attribute

/
--------------------------------------------------------
--  DDL for Type DM_NMF_FEATURE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NMF_FEATURE" 
                                       as object
  (feature_id            number
  ,mapped_feature_id     varchar2(4000)
  ,attribute_set         dm_nmf_attribute_set)

/
--------------------------------------------------------
--  DDL for Type DM_NMF_FEATURE_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_NMF_FEATURE_SET" 
                                       as table of dm_nmf_feature

/
--------------------------------------------------------
--  DDL for Type DM_PREDICATE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_PREDICATE" 
                                      
authid current_user as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,conditional_operator  char(2) /* =, <>, <, >, <=, >= */
  ,attribute_num_value   number
  ,attribute_str_value   varchar2(4000)
  ,attribute_support     number
  ,attribute_confidence  number)

/
--------------------------------------------------------
--  DDL for Type DM_PREDICATES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_PREDICATES" 
                                       as table of dm_predicate

/
--------------------------------------------------------
--  DDL for Type DM_RANKED_ATTRIBUTE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_RANKED_ATTRIBUTE" 
                                       as object
  (attribute_name        varchar2(4000),
   attribute_subname     varchar2(4000),
   importance_value      number,
   rank                  number(38))

/
--------------------------------------------------------
--  DDL for Type DM_RANKED_ATTRIBUTES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_RANKED_ATTRIBUTES" 
                                      
  as table of dm_ranked_attribute

/
--------------------------------------------------------
--  DDL for Type DM$RQMOD_DETAILIMPL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM$RQMOD_DETAILIMPL" 
AUTHID CURRENT_USER AS OBJECT (
  typ                            SYS.AnyType,
  key                            RAW(4),

  -- ODCITableDescribe --------------------------------------------------------
  --
  STATIC FUNCTION ODCITableDescribe(
    typ1                           OUT SYS.AnyType,
    mod_nam                        VARCHAR2,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    view_num                       NUMBER default -1)
  RETURN PLS_INTEGER,

  STATIC FUNCTION StubTableDescribe(
    typ1                           OUT SYS.AnyType,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    exp_nam                        VARCHAR2)
  RETURN PLS_INTEGER,

  -- ODCITablePrepare ---------------------------------------------------------
  --
  STATIC FUNCTION ODCITablePrepare(
    sctx                           OUT dm$rqMod_DetailImpl,
    tf_info                        SYS.ODCITabFuncInfo,
    mod_nam                        VARCHAR2,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    view_num                       NUMBER default -1)
  RETURN PLS_INTEGER,

  STATIC FUNCTION StubTablePrepare(
    sctx                           OUT dm$rqMod_DetailImpl,
    tf_info                        SYS.ODCITabFuncInfo,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    exp_nam                        VARCHAR2)
  RETURN PLS_INTEGER,

  -- ODCITableStart -----------------------------------------------------------
  --
  STATIC FUNCTION ODCITableStart(
    sctx                           IN OUT dm$rqMod_DetailImpl,
    mod_nam                        VARCHAR2,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    view_num                       NUMBER default -1)
  RETURN PLS_INTEGER,

  STATIC FUNCTION StubTableStart(
    sctx                           IN OUT dm$rqMod_DetailImpl,
    mod_cur                        SYS_REFCURSOR,
    par_cur                        SYS_REFCURSOR,
    out_qry                        VARCHAR2,
    env_val                        ora_mining_varchar2_nt,
    exp_nam                        VARCHAR2)
  RETURN PLS_INTEGER,

  -- ODCITableFetch -----------------------------------------------------------
  --
  MEMBER FUNCTION ODCITableFetch(
    self                           IN OUT dm$rqMod_DetailImpl,
    nrows                          NUMBER,
    rws                            OUT SYS.AnyDataSet)
  RETURN PLS_INTEGER,

  MEMBER FUNCTION StubTableFetch(
    self                           IN OUT dm$rqMod_DetailImpl,
    nrows                          NUMBER,
    rws                            OUT SYS.AnyDataSet)
  RETURN PLS_INTEGER,

  -- ODCITableClose -----------------------------------------------------------
  --
  MEMBER FUNCTION ODCITableClose(
    self                           dm$rqMod_DetailImpl)
  RETURN PLS_INTEGER,

  MEMBER FUNCTION StubTableClose(
    self                           dm$rqMod_DetailImpl)
  RETURN PLS_INTEGER
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."DM$RQMOD_DETAILIMPL" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
29f0 cf9
IObrPU/BOt3tvsCWYYw8oAKuPXkwg82jeSAFhfO5F3MYO/OpXY04YoEJjgi+punifgYWCRuc
n2jKyhH0Sj3ruhZ7v94Qte0DII4PlDEtUlMGX8p/voIDgnJ6gpjZsr5BcCHSzfYhuryXIvCx
A7TcTpG8uKcTRGVqhyio+UkUG1JWIRh6bVe8B88FwOOt9S3whNW4QFREqEaFgRrQRark4w6l
eyFZu6sULf/11LykEotTDMEldNjHggS47vSI2yuO9b3WCFfd78jnc6n23W4I6bgQdToMWw+V
h3dDdF90Uql+emXvnA6xELKg4VlR3YS2eF+k0I+Cdt0MSV25OYsxtKLJos9yLPjMBLfd0ua3
NzAVoqWYvSgPI1E/qs/P2GvEsHyQHsBrZqnlL6R2BoLGC+YAqOfsl99MGut2Lrd54sXyURYW
MVFyod/tDMI3gyzkhOtQG/qbQiIPZAZcwlkyif2aawV+7aLlrBwcIz00f3QsHMhRa3Hu3PTd
zQgKj6wbs9Tb9XEXelLwyKJqxQAWgvVYIpCSJv5QC6o2K1ZIijFJ7W/J37A/ZYIPdX7pi/6Z
v8BHdPf2Ixf3QkD3RHLignRZdW7Ur/GsmvMwW+98mWCAMbAhB9Oux9pV3AM6LiM2hOrLrYCn
KGCa9xyZiJG9y+YaGMR7Br4L53tBzVQbNzC/vol8zdQjsriIxai9drtZlkEM1BRv5hqx7P7C
rGc2UFDcyxFet6bWE6yZa+kZEAKZYhqL3PfzkXBdu+5GqBtj3GmzJEVoOExIsYXL3lZlayGc
RUfy9InhyNYTR4yj2SD/6LWx/yH6CVSNy0hZejpW++n2DmIUwloACESEFF2yAprqhNY3qXai
Z8YFcq8ke7fnqpo5X/JM7LnqGqwvkXUNyz7Dyv812I8yCXTCdLGSQ4/Xmg2QRm3t4SgIPHQ/
26/LbH/qLwu78bfffIYthvv9C94hM+cyOxA2M/B7CY4uSDPm90bTUM+FVpsLKMY4z/M6NgUt
C06z7hnM9rtNVQ69BUWbr9kwBsdPQEpbVWP8dwF0fDjEaqUBig9CdDsAjOKEe0AAFh0V8gpl
78g2jtpuAq+nRLjEpZS6MCIXog5g+g01/ZFZ5CwtweSZCn6FdIR2L4ZmZUwXXakL7kTvpCvp
PvYPTIFZpLIykSmFPK1KFS4XNjrA5l06RvNv98eKvQvTzMpHpRow6spEZNeD9p/TrQkcHJ/g
KCil5omJ/Qbo3gNVIWKOszNcbKzONz2JQWmtpdX0hB520C6hPIQApX7jzhrq4ixpMFUkPgGE
Bgmg6CRe9GV8qJ8tRMZbWeeWqHgViav54izn+syP0PcpRcKDVHctaXQCUD2toupUC5ldPsFG
edOTTUApQTrPUNKK8kVCj7ABph5mz4c4o6ma4aGt/GrWb7KBOoTLysktIwJSLWa8cc493FlY
Ibq8g+QHHEq/o+Ay3SuiyvkIBAVKvZ2UW6WBc8XqnevOr0U/4tFztIbOBnQSOXfCeFOpnVzz
qYeBhB4yO5um7VSInym3DJUks1KtQlX5SLuc/GZMEEe7dylVc/xJLvgejwq8qpj+MrX9vrQq
YH02NtDwglm0l+jFNc+50H8hHWF3JhAuITfR3rQw5hICbwlNdCE7evAOYUOAS+fm/HX2winE
TljLrYlKqHivvVXclcuSXOzwRwXeKiBjc+P9JfyO3D3b5L1Nly5A2IS0fZcU/rNlOkTc0hCg
kyD49fcPmuT9OY5Es5Y10i4qMZ7mOnuHVZYgJVlMVZZvqw18UP0grxkOhBM/QtMJ9dOoQOMs
60NplPP20kxMeK5ve+z5oKPv1KGQtdYiSW34oAHCrOIH68ItZu02Rng5RC7Kvwtp2DZwpWcN
l913XIie023bFoz7rhKlMOGritos8oN2zOnkeuOytbh1O6o5b+NUU4x5Yowa/wVmXrFQkoKl
gArsfs2EaPXrxSOjXyrvLAOBczlVzzUlO36nyWPBE9RHJJpjk56lTl2QlyHFTHOZxWFXzo0z
VGcKVa9rvDrxXR5QYlwAgz2ymqtqGEMwuPnDAmZd67TNyHWhjQwVmw5cLo1hA/X+lLLVn0qV
4vPLcEkylC0rPFx15A8O0Q6FcoW+dlDyOfJD6r9wsc7sgr0MbNoBj9VTS6c+2J9R45dzF3Ly
rdeLE25elpNWBopeRw95EwxjcJ6JvXz8ju3NjJEqhKwqIFue/Cqn5kKPX+ZUAZ5kgWab3LQc
zTSD9epapIw6ih/tZs+dLgPta2+vl32SfT8qD2QWYE3H6D/H6GQ4g3UR3WeNBNXyuPttJNKG
UUo4njuMQOlb2ukQY7Y/NYY55Kx5O2gFlCC/Av5F6z32Zmyx2fD3ViLiA0I/xF+c3kFH8Xp/
p049z4F/vO0PLintSn8LnEKVThIZ720AAHlOLHStq5rYFw+gM4HWG4QEluhVUbLTpEulGlpF
JQXZweHwy2gR9vGrATR9MyZ3Z3BUhCQOne2t4v5kudfMOhMoVevZpVzv+JFWsYKkiEBra7Vh
yI3yphrUzScYPzDXr4mHCVauo/XC9fZHSCYwoZh76hOrDMF5Objl0uy50n3np5PJ8vhcKeVz
SQKBRk1UaW153JUf+skDzlEl2yBDcexKGCl42Y1Kp4Ktx2PrPusyg6nJrRK1HIkiz8iPZ3mr
aHqUsU16tac8uPY/bXeU45mvXoV6pR1fzKRFtVnorX4qSrovIKb/5IufP2P7pvCR9aSppVac
imhj+lmUae2qmr+oGgs7LvifkKiURbbsZFDfczZsYYcQiezsPMNnEXg4n4IPCN7JxG7vfnt8
/u4d6dCyw1deeVQBOY3nw4dS2auBKDakSVmSvi/Yiu0V7k9LOnjPLT3REEaq0s1LNAjuB3vt
wIxqIipFP+NDovCytQuk6M40bsSUiZVbSKXITNztA6VGHCpDNevWM4Wdt1+P2yecA8rQ3X/L
4SR84eu9LVfTTur8HrvQ+CAZijwqfySCHtZjytiRjatXfUCKQmRJHL+GpSWcCxljU54Rrn4e
xtKazodiR2uwAMY7o5B96VWXITIZWAAezaNzey4a28R22bAyPg/1/8yYQdrOIkhfMbLDTiJI
RvQy4pe7gIwgyjQfzuo4xHudVe5RryKvl6ona3Oo210Tu9mrnNIhtEwHXRZL5/X8TEN77UpM
Lh6/bVW3CsCJi+uY1grTyO6qxMNsgDTUCGcUaxUnMKCM3V1dDXY6+Iw6/yvr1sA88dic6Ki/
uXyb7VnKrotGDVQg6xfuoiprjgckcyij+zqH

/
--------------------------------------------------------
--  DDL for Type DM_RQMODEL_RAW_NT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_RQMODEL_RAW_NT" 
                                       as table of RAW(2000)

/
--------------------------------------------------------
--  DDL for Type DM_RULE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_RULE" 
                                       as object
  (rule_id               integer
  ,antecedent            dm_predicates
  ,consequent            dm_predicates
  ,rule_support          number
  ,rule_confidence       number
  ,rule_lift             number
  ,antecedent_support    number
  ,consequent_support    number
  ,number_of_items       integer)

/
--------------------------------------------------------
--  DDL for Type DM_RULES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_RULES" 
                                       as table of dm_rule

/
--------------------------------------------------------
--  DDL for Type DM_SVD_MATRIX
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVD_MATRIX" 
                                       as object
  (matrix_type           CHAR(1)
  ,feature_id            NUMBER
  ,mapped_feature_id     VARCHAR2(4000)
  ,attribute_name        VARCHAR2(4000)
  ,attribute_subname     VARCHAR2(4000)
  ,case_id               VARCHAR2(4000)
  ,value                 NUMBER
  ,variance              number
  ,pct_cum_variance      NUMBER
  )

/
--------------------------------------------------------
--  DDL for Type DM_SVD_MATRIX_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVD_MATRIX_SET" 
                                       as table of dm_svd_matrix

/
--------------------------------------------------------
--  DDL for Type DM_SVM_ATTRIBUTE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVM_ATTRIBUTE" 
                                       as object
  (attribute_name        varchar2(4000)
  ,attribute_subname     varchar2(4000)
  ,attribute_value       varchar2(4000)
  ,coefficient           number)

/
--------------------------------------------------------
--  DDL for Type DM_SVM_ATTRIBUTE_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVM_ATTRIBUTE_SET" 
                                       as table of dm_svm_attribute

/
--------------------------------------------------------
--  DDL for Type DM_SVM_LINEAR_COEFF
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVM_LINEAR_COEFF" 
                                       as object
  (class                 varchar2(4000)
  ,attribute_set         dm_svm_attribute_set)

/
--------------------------------------------------------
--  DDL for Type DM_SVM_LINEAR_COEFF_SET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_SVM_LINEAR_COEFF_SET" 
                                       as table of dm_svm_linear_coeff

/
--------------------------------------------------------
--  DDL for Type DM_TRANSFORM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_TRANSFORM" 
                                       as object (
  attribute_name        varchar2(4000),
  attribute_subname     varchar2(4000),
  expression            clob,
  reverse_expression    clob)

/
--------------------------------------------------------
--  DDL for Type DM_TRANSFORMS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DM_TRANSFORMS" 
                                       as table of dm_transform

/
-- Unable to render TYPE DDL for object SYS.DOUBLE PRECISION with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type DS_VARRAY_4_CLOB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."DS_VARRAY_4_CLOB" 
as   varray(2000000000) of varchar2(4000 char)

/
--------------------------------------------------------
--  DDL for Type EXPLAINMVARRAYTYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."EXPLAINMVARRAYTYPE" AS VARRAY(200) OF SYS.ExplainMVMessage

/
--------------------------------------------------------
--  DDL for Type EXPLAINMVMESSAGE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."EXPLAINMVMESSAGE" FORCE AS OBJECT (
   MVOWNER              VARCHAR(128),  -- NULL for SELECT based EXPLAIN_MVIEW
   MVNAME               VARCHAR(128),  -- NULL for SELECT based EXPLAIN_MVIEW
   CAPABILITY_NAME      VARCHAR(30),  -- A descriptive name of the particular
                                      -- capability:
                                      -- REWRITE
                                      --   Can do at least full text match
                                      --   rewrite
                                      -- REWRITE_PARTIAL_TEXT_MATCH
                                      --   Can do at leat full and partial
                                      --   text match rewrite
                                      -- REWRITE_GENERAL
                                      --   Can do all forms of rewrite
                                      -- REFRESH
                                      --   Can do at least complete refresh
                                      -- REFRESH_FROM_LOG_AFTER_INSERT
                                      --   Can do fast refresh from an mv log
                                      --   or change capture table at least
                                      --   when update operations are
                                      --   restricted to INSERT
                                      -- REFRESH_FROM_LOG_AFTER_ANY
                                      --   can do fast refresh from an mv log
                                      --   or change capture table after any
                                      --   combination of updates
                                      -- EUT
                                      --   Can do Enhanced Update Tracking on
                                      --   the table named in the RELATED_NAME
                                      --   column.  EUT is needed for fast
                                      --   refresh after partitioned
                                      --   maintenance operations on the table
                                      --   named in the RELATED_NAME column
                                      --   and to do non-stale tolerated
                                      --   rewrite when the mv is partially
                                      --   stale with respect to the table
                                      --   named in the RELATED_NAME column.
                                      --   EUT can also sometimes enable fast
                                      --   refresh of updates to the table
                                      --   named in the RELATED_NAME column
                                      --   when fast refresh from an mv log
                                      --   or change capture table is not
                                      --   possilbe.
   POSSIBLE             VARCHAR(1),   -- T = capability enabled
                                      -- F = capability disabled
   RELATED_TEXT         VARCHAR(2000),-- Owner.table.column, alias name, etc.
                                      -- related to this message.  The
                                      -- specific meaning of this column
                                      -- depends on the MSGNO column.  See
                                      -- the documentation for
                                      -- DBMS_MVIEW.EXPLAIN_MVIEW() for details
   RELATED_NUM          NUMBER,       -- When there is a numeric value
                                      -- associated with a row, it goes here.
                                      -- The specific meaning of this column
                                      -- depends on the MSGNO column.  See
                                      -- the documentation for
                                      -- DBMS_MVIEW.EXPLAIN_MVIEW() for details
   MSGNO                NUMBER,      -- When available, QSM message #
                                      -- explaining why disabled or more
                                      -- details when enabled.
   MSGTXT               VARCHAR(2000),-- Text associated with MSGNO.
   SEQ                  NUMBER)      -- Useful in ORDER BY clause when
                                      -- selecting from this table.

/
--------------------------------------------------------
--  DDL for Type FI_CATEGORICALS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."FI_CATEGORICALS" as table of varchar2(4000);

/
--------------------------------------------------------
--  DDL for Type FI_NUMERICALS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."FI_NUMERICALS" as table of number;

/
--------------------------------------------------------
--  DDL for Type FLASHBACKTBLIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."FLASHBACKTBLIST" AS VARRAY(100) of VARCHAR2(261)

/
-- Unable to render TYPE DDL for object SYS.FLOAT with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type FTPURITYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."FTPURITYPE" 
  authid current_user under sys.UriType
(
 -- url varchar2(4000),
  overriding member function getExternalUrl return varchar2 deterministic,
  overriding member function getUrl return varchar2 deterministic,
  -- returns the lob value of the pointed URL
  overriding member function getClob RETURN clob,
  overriding member function getBlob RETURN blob,
  overriding member function getBlob(csid IN NUMBER) RETURN blob,
  static function createFtpUri(ftpurl in varchar2) return ftpuritype,
  -- new fcns in 9.2
  overriding member function getXML return sys.XMLType,
  constructor function FtpUriType(url in varchar2) return self
                                  as result,
  overriding member function getContentType RETURN varchar2,
  overriding member function getClob(content OUT varchar2) RETURN clob,
  overriding member function getBlob(content OUT varchar2) RETURN blob,
  overriding member function getXML(content OUT varchar2)
    RETURN sys.XMLType
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."FTPURITYPE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
6b4 291
ZU7p9yHYqvdlwaRonUuGm3i8WGYwg+3Dr9xofC/NQp3gSBNaCgFt5Svgla+fG21j20qKf2aw
QWcGYeZxxQgIX80hvWnKw6ChGleGWP4ZV4KEEAfKeT2EEKp0v8TSHjCyFWQrS6zOtAz13OqD
dg6VK1HWewTpg6tXyibU8rhar4ha9s0LL0vXB0DxeXI59Ft5JWBsurW3O7pDaS/TYZAyFYHp
SrTImVS5W19GE3hRvS4ND+0Kof8h+iQR8bWi62aTAptF4XndRlMP+apYIPZ04jqkIz5uRS+5
jsUbwDvfg7crVmUGruw5u4HXcwiKXZFzpd0v2TqlGC3wEfnseFdMmek8gbrS8vWFQAb0dcC+
7Aqfw+4SnUOuGNcIng29Lpf1qFPCQFBp5s9B/El/GuHZIXAd8M5DA8tzdGU60VhxWTkM+UcF
kSz5D3xxNKUU4ALwz76YJ/zgYmPqtrozRBczdRaA1B/4HZe3CV31enh+2FX0I2+bqwrG6Is6
eqDfHUP1qNzWs5jOYQXNl1IjplnRF8Fn3MTp1maQM+y7gzFvwt1dTfbnTAfipTXChWY5SLxI
vJxsbmrs6dS54UVngkELJQ3wUVhwHDOMbssShaj9zsp1FmTBr38nItvx6FKX1JWcgPMtsFY=


/
--------------------------------------------------------
--  DDL for Type GENERIC_PLAN_OBJECT
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENERIC_PLAN_OBJECT" authid current_user as object
(plan_source number,
 member function get_plan_rows return sql_plan_table_type) not final

/
--------------------------------------------------------
--  DDL for Type GENINTERFACESTUB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENINTERFACESTUB" FORCE AS OBJECT(
  remoteObjectPointer NUMBER,
  realInterfaceName VARCHAR2(32767)
);

/
--------------------------------------------------------
--  DDL for Type GENINTERFACESTUBSEQUENCE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENINTERFACESTUBSEQUENCE" FORCE AS VARRAY(32767) OF GenInterfaceStub;

/
--------------------------------------------------------
--  DDL for Type GENOLAPIEXCEPTION
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENOLAPIEXCEPTION" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
d
65 9a
0I24su/0MLdR8jV9HUTZbqrgKhUwg5n0dLhcuK7XTnKhVoX1O1rcYhb6R3JeuHQrpb+bwDLL
s48JaaXH0jJc58d0wDO4dGUlfN9leIKxd/sYmFM52ltCOUYwkvhrDMfexc46BxZTQpKtklSC
pqbEGqsR

/
--------------------------------------------------------
--  DDL for Type GENRAWSEQUENCE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENRAWSEQUENCE" FORCE AS VARRAY(32767) OF RAW(32767);

/
--------------------------------------------------------
--  DDL for Type GENWSTRINGSEQUENCE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GENWSTRINGSEQUENCE" FORCE AS VARRAY(32767) OF NVARCHAR2(10922);

/
--------------------------------------------------------
--  DDL for Type GRANT_PATH
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."GRANT_PATH" AS VARRAY(150) OF VARCHAR2(128);

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTCOLUMNS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTCOLUMNS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT         VARCHAR2(510),
  TABLE_SCHEM       VARCHAR2(256),
  TABLE_NAME        VARCHAR2(256),
  COLUMN_NAME       VARCHAR2(256),
  DATA_TYPE         NUMBER,
  COLUMN_SIZE       NUMBER,
  BUFFER_LENGTH     NUMBER,
  DECIMAL_DIGITS    NUMBER,
  REMARKS           VARCHAR2(2000),
  ORDINAL_POSITION  NUMBER,
  IS_NULLABLE       VARCHAR2(256)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTCOLUMNS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTCOLUMNS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_OPTColumns_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTFOREIGNKEYS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTFOREIGNKEYS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  PKTABLE_CAT   VARCHAR2(510),
  PKTABLE_SCHEM VARCHAR2(256),
  FKTABLE_SCHEM VARCHAR2(256),
  FKTABLE_NAME  VARCHAR2(256),
  FKCOLUMN_NAME VARCHAR2(256),
  KEY_SEQ       NUMBER,
  DELETE_RULE   NUMBER,
  FK_NAME       VARCHAR2(256),
  PK_NAME       VARCHAR2(256)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTFOREIGNKEYS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTFOREIGNKEYS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_OPTForeignKeys_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTPROCEDURES_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTPROCEDURES_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  PROCEDURE_CAT     VARCHAR2(128),
  PROCEDURE_SCHEM   VARCHAR2(128),
  PROCEDURE_NAME    VARCHAR2(128)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTPROCEDURES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTPROCEDURES_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_OPTProcedures_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTSTATISTICS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTSTATISTICS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT        VARCHAR2(510),
  TABLE_SCHEM      VARCHAR2(256),
  TABLE_NAME       VARCHAR2(256),
  NON_UNIQUE       NUMBER,
  INDEX_NAME       VARCHAR2(256),
  TYPE             NUMBER,
  ORDINAL_POSITION NUMBER,
  COLUMN_NAME      VARCHAR2(256),
  ASC_OR_DESC      VARCHAR2(1),
  CARDINALITY      NUMBER
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_OPTSTATISTICS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_OPTSTATISTICS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_OPTStatistics_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLCOLUMNS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLCOLUMNS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT         VARCHAR2(510),
  TABLE_SCHEM       VARCHAR2(256),
  TABLE_NAME        VARCHAR2(256),
  COLUMN_NAME       VARCHAR2(256),
  DATA_TYPE         NUMBER,
  TYPE_NAME         VARCHAR2(128),
  COLUMN_SIZE       NUMBER,
  BUFFER_LENGTH     NUMBER,
  DECIMAL_DIGITS    NUMBER,
  NUM_PREC_RADIX    NUMBER,
  NULLABLE          NUMBER,
  REMARKS           VARCHAR2(2000),
  COLUMN_DEF        VARCHAR2(256),
  SQL_DATA_TYPE     NUMBER,
  SQL_DATETIME_SUB  NUMBER,
  CHAR_OCTET_LENGTH NUMBER,
  ORDINAL_POSITION  NUMBER,
  IS_NULLABLE       VARCHAR2(256)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLCOLUMNS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLCOLUMNS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLColumns_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLFOREIGNKEYS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLFOREIGNKEYS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  PKTABLE_CAT   VARCHAR2(510),
  PKTABLE_SCHEM VARCHAR2(256),
  PKTABLE_NAME  VARCHAR2(256),
  PKCOLUMN_NAME VARCHAR2(256),
  FKTABLE_CAT   VARCHAR2(510),
  FKTABLE_SCHEM VARCHAR2(256),
  FKTABLE_NAME  VARCHAR2(256),
  FKCOLUMN_NAME VARCHAR2(256),
  KEY_SEQ       NUMBER,
  UPDATE_RULE   NUMBER,
  DELETE_RULE   NUMBER,
  FK_NAME       VARCHAR2(256),
  PK_NAME       VARCHAR2(256),
  DEFERRABILITY NUMBER
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLFOREIGNKEYS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLFOREIGNKEYS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLForeignKeys_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLPRIMARYKEYS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLPRIMARYKEYS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT   VARCHAR2(510),
  TABLE_SCHEM VARCHAR2(256),
  TABLE_NAME  VARCHAR2(256),
  COLUMN_NAME VARCHAR2(256),
  KEY_SEQ     NUMBER,
  PK_NAME     VARCHAR2(256)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLPRIMARYKEYS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLPRIMARYKEYS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLPrimaryKeys_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLPROCEDURES_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLPROCEDURES_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  PROCEDURE_CAT     VARCHAR2(128),
  PROCEDURE_SCHEM   VARCHAR2(128),
  PROCEDURE_NAME    VARCHAR2(128),
  NUM_INPUT_PARAMS  NUMBER,
  NUM_OUTPUT_PARAMS NUMBER,
  NUM_RESULT_SETS   NUMBER,
  REMARKS           VARCHAR2(2000),
  PROCEDURE_TYPE    NUMBER
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLPROCEDURES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLPROCEDURES_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLProcedures_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLSTATISTICS_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLSTATISTICS_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT        VARCHAR2(510),
  TABLE_SCHEM      VARCHAR2(256),
  TABLE_NAME       VARCHAR2(256),
  NON_UNIQUE       NUMBER,
  INDEX_QUALIFIER  VARCHAR2(256),
  INDEX_NAME       VARCHAR2(256),
  TYPE             NUMBER,
  ORDINAL_POSITION NUMBER,
  COLUMN_NAME      VARCHAR2(256),
  ASC_OR_DESC      VARCHAR2(1),
  CARDINALITY      NUMBER,
  PAGES            NUMBER,
  FILTER_CONDITION VARCHAR2(256)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLSTATISTICS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLSTATISTICS_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLStatistics_O

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLTABLES_O
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLTABLES_O" FORCE
AUTHID CURRENT_USER
AS OBJECT (
  TABLE_CAT   VARCHAR2(510),
  TABLE_SCHEM VARCHAR2(256),
  TABLE_NAME  VARCHAR2(256),
  TABLE_TYPE  VARCHAR2(256),
  REMARKS     VARCHAR2(2000)
)

/
--------------------------------------------------------
--  DDL for Type HS$_DDTF_SQLTABLES_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HS$_DDTF_SQLTABLES_T" FORCE
AS TABLE OF
  SYS.HS$_DDTF_SQLTables_O

/
--------------------------------------------------------
--  DDL for Type HTTPURITYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."HTTPURITYPE" 
  authid current_user under sys.UriType
(
  -- url varchar2(4000),
  overriding member function getExternalUrl return varchar2 deterministic,
  overriding member function getUrl return varchar2 deterministic,
  -- returns the lob value of the pointed URL
  overriding member function getClob RETURN clob,
  overriding member function getBlob RETURN blob,
  overriding member function getBlob(csid IN NUMBER) RETURN blob,
  static function createUri(httpuri in varchar2) return httpuritype,
  -- new fcns in 9.2
  overriding member function getXML return sys.XMLType,
  constructor function HttpUriType(url in varchar2)
    return self as result,
  overriding member function getContentType RETURN varchar2,
  overriding member function getClob(content OUT varchar2) RETURN clob,
  overriding member function getBlob(content OUT varchar2) RETURN blob,
  overriding member function getXML(content OUT varchar2)
    RETURN sys.XMLType
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."HTTPURITYPE" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
1890 552
XGUwTawGXpyO3vrxMa4hMKSYRAkwg81UriAFe3SarU+sxLSpDzxvHd9WtDWfdaJ1eULxaN9J
Tzk0vzH9GSOIUCgkCacBbC7roFWEmDtiL0nTocwUquQLmN4vwA203ZL8/Pb4miQz+LFypiVZ
phuPImeQjDzAqB6Uw1RDTTgxPAKN5UCUg1HDrRGgO+KvEJxAWKk8WbqjxN+/mW8K6D1sbplM
2AIiDBlubm4ax67k9CxQg8K6ugVHETi0f9f/St6SOwJLrE81jzHKfMaN2EkAzIdYSvV1lKsC
6Svm3mt4oWQPyTJth/QIhNGoa4Dgg2hUkIn84TLmRbCIbsml3wIofHMTdDP5gR7envL+cfm7
b+K/Nx66cjnIrEwLpDBbHe21ptJ9MhUljyKsuHpxD4B3gaz1T66sLpN3cFcXiUoruiHfCMLk
PR33NQUtAlx5S++d1VWU9lYi8b4iAS+I2Tpsb50YV1iD643yKvnh95mVUQMw3jG9Lot2Kfrv
B0wR3swhskwnuG+JVGSKe1J0us/PxyKXVaSWmX5XZ1U8RDEwehPn2g2KcUeAPJqD0OI47A51
KJuHjToWo/cEecvnHrIi7F1T60YhhSTj20z8fHRO50BCKGoEAkjNqkBrbx/QNY8g+3qpD/sj
iib4ZtBsL5qKKGCPzMpZnu8+bydNuhmu0B1DJY3c5z3CB66ghLkzld+IjKkCU3WNp/zO2NMs
9+nRDeV2Y4bXqSqeWdpvetGYuIoSPKh53azI2NWTDAsB7iDf5XMhZzN7uVstmnTGhw+7N7tS
Mw4lAkVvQ3PNm3dA9wzMVGN4giECEchv8X+UzYKxh6d5/egoggYBlF8X38lgJK0YIFSKG/SW
FNLVvXV9MrhbLOug5YPgeVVCmPmZBBBnPnqwyN1T7wAArRK3GVy/jKM6JTD5ifzEYuy9PMP+
ab866ArpArySLm2qnXEQ+cCBH64A69i/D3v+6eT/0/NmB1NICiNyUa31Lwh/KOUNqDnrkPp5
CnsA7l3UEvBvCvJnr+q21VnoDcJV0wL3QvSQLeYFJrHurvx8TwyqOmfjOhZZhArkZSwiZURo
Ao7Ts4ZdzjWbuOIwIoZDACXbEJpE7Rr0T99AIhuhNEctcnheuLUQfMx2/PxbYBgs1kPAYVWJ
SWu9Emf+u5oG09JCppmr/n567UvtffqEkrKQcxlroRRmiKLpwa5oVedzYiguhgh/H+8wmu5+
vS/UW9Q2QFbZWu15SA6YSiGRLgoBjYlGyzODifk6eabSVyxlugzIUITx4NSKIRITRYrbJ0Ua
wo2cIyw627ZO7ZnMb4oD2nRIgoLqaAD+FgtqCMYKLOmIu8Q=

/
--------------------------------------------------------
--  DDL for Type INDEXREBUILDLIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."INDEXREBUILDLIST" IS TABLE OF SYS.IndexRebuildRecord

/
--------------------------------------------------------
--  DDL for Type INDEXREBUILDRECORD
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."INDEXREBUILDRECORD" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
d
fd ef
SVsTJcSzLjw7rrDYrpHrBSqQRlcwgzLwAJkVfC9AkPjVSFmvY5D1WbeEXlpmsR4HXjUTNS9E
NaXBE2kWRAinhkHBQ4ciTy9HC54snpz+zSLMUyIPtoU5z1yM4C+IqQaObfgWoY4632aGEgc2
UKHyoI7pvhMCt98BqkaSSSEc54xSOzvI06ia1cb24NqMW1S3Ooe3QGzE1wnKMwgSdqmD/Xir
sFJUcfcXOouZL/va5Q==

/
-- Unable to render TYPE DDL for object SYS.INTEGER with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.INTERVAL DAY TO SECOND with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.INTERVAL YEAR TO MONTH with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type IREC
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."IREC" FORCE AS OBJECT(
    iobjn  number,
    dist   number
);

/
--------------------------------------------------------
--  DDL for Type ITAB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ITAB" AS TABLE OF IREC;

/
--------------------------------------------------------
--  DDL for Type ITEMSET
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ITEMSET" AS OBJECT(
       itemset_id NUMBER,
       support NUMBER,
       length NUMBER,
       total_tranx   NUMBER,
       item  SYS.AnyData);

/
--------------------------------------------------------
--  DDL for Type ITEMSETS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."ITEMSETS" AS TABLE OF itemset;

/
--------------------------------------------------------
--  DDL for Type JDOM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JDOM_T" FORCE
                                        AUTHID DEFINER AS
 OPAQUE VARYING (*) USING library DBMS_JDOM_LIB
(
  /* parse from string */
  STATIC FUNCTION  parse(jsn IN varchar2) return JDOM_T,
  STATIC FUNCTION  parse(jsn IN CLOB) return JDOM_T,
  STATIC FUNCTION  parse(jsn IN BLOB) return JDOM_T,
  STATIC FUNCTION  parse(jsn IN BLOB, format IN VARCHAR2) return JDOM_T,
  -- Parse CLOB will accept an NCLOB as input

  /* Parse from NVARCHAR2 */
  STATIC FUNCTION  parseN(jsn IN varchar2 character set any_cs) return JDOM_T,
  -- ### Won't work for non-Unicode character sets

  /* load from a JSON datatype */
  STATIC FUNCTION  load(jsn IN JSON) return JDOM_t,

  /* create empty object/array*/
  STATIC FUNCTION  create_Obj return JDOM_T,
  STATIC FUNCTION  create_Arr return JDOM_T,

  /* serialize, convert */
  MEMBER FUNCTION  stringify                          return VARCHAR2,
  MEMBER FUNCTION  to_String                          return VARCHAR2,
  MEMBER FUNCTION  to_Clob(c CLOB)                    return CLOB,
  MEMBER FUNCTION  to_Blob(b BLOB)                    return BLOB,
  MEMBER FUNCTION  to_Blob(b BLOB, format VARCHAR2)   return BLOB,
  MEMBER FUNCTION  to_NClob(n NCLOB)                  return NCLOB,
  MEMBER FUNCTION  to_Json                            return JSON,

  MEMBER FUNCTION  to_Boolean   return BOOLEAN,
  MEMBER FUNCTION  to_Number    return NUMBER,
  MEMBER FUNCTION  to_Date      return DATE,
  MEMBER FUNCTION  to_Timestamp return TIMESTAMP,

  /* introspection */
  MEMBER FUNCTION  is_Object    return BOOLEAN,
  MEMBER FUNCTION  is_Array     return BOOLEAN,

  MEMBER FUNCTION  is_Scalar    return BOOLEAN,
  MEMBER FUNCTION  is_String    return BOOLEAN,
  MEMBER FUNCTION  is_Number    return BOOLEAN,
  MEMBER FUNCTION  is_Number(typ in VARCHAR2) return BOOLEAN,
  MEMBER FUNCTION  is_Boolean   return BOOLEAN,
  MEMBER FUNCTION  is_True      return BOOLEAN,
  MEMBER FUNCTION  is_False     return BOOLEAN,
  MEMBER FUNCTION  is_Null      return BOOLEAN,
  MEMBER FUNCTION  is_Date      return BOOLEAN,
  MEMBER FUNCTION  is_Timestamp return BOOLEAN,
  MEMBER FUNCTION  is_Binary    return BOOLEAN,

  MEMBER FUNCTION  get_Size RETURN NUMBER,

  MEMBER FUNCTION  clone RETURN JDOM_T,

  /* error handling, can be combined like flags (3 = 1+2) */
  /* 0: raise no error  */
  /* 1: raise error on missing key */
  /* 2: raise on type mismatch  */
  MEMBER FUNCTION  on_Error(val NUMBER) RETURN BOOLEAN,

  /* object functions */
  MEMBER FUNCTION  put(key VARCHAR2, val VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, nval NUMBER) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, bval BOOLEAN) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, yval DATE) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, tval TIMESTAMP) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, fval BINARY_FLOAT) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, dval BINARY_DOUBLE) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, zval TIMESTAMP WITH TIME ZONE)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, val CLOB) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, val BLOB) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, val JSON) RETURN BOOLEAN,
  MEMBER FUNCTION  put(key VARCHAR2, val JDOM_T) RETURN BOOLEAN,

  MEMBER FUNCTION  put_Null(key VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  putN_Null(key VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put_NString(key VARCHAR2 character set any_cs,
                               val VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put_Raw(key VARCHAR2 character set any_cs, val RAW)
                   RETURN BOOLEAN,

  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        nval NUMBER) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        bval BOOLEAN) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        yval DATE) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        tval TIMESTAMP) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        fval BINARY_FLOAT) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        dval BINARY_DOUBLE) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        zval TIMESTAMP WITH TIME ZONE) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        val JDOM_T) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        val JSON) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        val CLOB) RETURN BOOLEAN,
  MEMBER FUNCTION  putN(key VARCHAR2 character set any_cs,
                        val BLOB) RETURN BOOLEAN,

  MEMBER FUNCTION  put_NCLOB(key VARCHAR2 character set any_cs,
                             val NCLOB) RETURN BOOLEAN,

  MEMBER FUNCTION  get(key VARCHAR2) RETURN JDOM_T,
  MEMBER FUNCTION  get_String(key VARCHAR2) RETURN VARCHAR2,
  MEMBER FUNCTION  get_Number(key VARCHAR2) RETURN NUMBER,
  MEMBER FUNCTION  get_Double(key VARCHAR2) RETURN BINARY_DOUBLE,
  MEMBER FUNCTION  get_Float(key VARCHAR2) RETURN BINARY_FLOAT,
  MEMBER FUNCTION  get_Boolean(key VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  get_Date(key VARCHAR2) RETURN DATE,
  MEMBER FUNCTION  get_Timestamp(key VARCHAR2) RETURN TIMESTAMP,
  MEMBER FUNCTION  get_TimestampTZ(key VARCHAR2)
                   RETURN TIMESTAMP WITH TIME ZONE,
  MEMBER FUNCTION  get_Clob(key VARCHAR2, c CLOB) RETURN CLOB,
  MEMBER FUNCTION  get_Blob(key VARCHAR2, b BLOB) RETURN BLOB,
  MEMBER FUNCTION  get_Json(key VARCHAR2) RETURN JSON,
  MEMBER FUNCTION  get_Raw(key VARCHAR2) RETURN RAW,

  MEMBER FUNCTION  get_NString(key VARCHAR2 character set any_cs)
                   RETURN NVARCHAR2,

  MEMBER FUNCTION  has_Key(key VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  get_Keys RETURN JSON_KEY_LIST,
  MEMBER FUNCTION  get_Type(key VARCHAR2) RETURN VARCHAR2,
  MEMBER FUNCTION  remove(key VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  rename_Key(keyOld VARCHAR2, keyNew VARCHAR2) RETURN BOOLEAN,

  MEMBER FUNCTION  getN(key VARCHAR2 character set any_cs) RETURN JDOM_T,
  MEMBER FUNCTION  getN_Json(key VARCHAR2 character set any_cs) RETURN JSON,
  MEMBER FUNCTION  getN_Clob(key VARCHAR2 character set any_cs, c CLOB)
                   RETURN CLOB,
  MEMBER FUNCTION  getN_Blob(key VARCHAR2 character set any_cs, b BLOB)
                   RETURN BLOB,

  MEMBER FUNCTION  get_NClob(key VARCHAR2 character set any_cs, n NCLOB)
                   RETURN NCLOB,

  MEMBER FUNCTION  getN_String(key VARCHAR2 character set any_cs)
                   RETURN VARCHAR2,
  MEMBER FUNCTION  getN_Number(key VARCHAR2 character set any_cs)
                   RETURN NUMBER,
  MEMBER FUNCTION  getN_Double(key VARCHAR2 character set any_cs)
                   RETURN BINARY_DOUBLE,
  MEMBER FUNCTION  getN_Float(key VARCHAR2 character set any_cs)
                   RETURN BINARY_FLOAT,
  MEMBER FUNCTION  getN_Boolean(key VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  getN_Date(key VARCHAR2 character set any_cs)
                   RETURN DATE,
  MEMBER FUNCTION  getN_Timestamp(key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP,
  MEMBER FUNCTION  getN_Raw(key VARCHAR2 character set any_cs)
                   RETURN RAW,
  MEMBER FUNCTION  getN_TimestampTZ(key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP WITH TIME ZONE,

  MEMBER FUNCTION  has_KeyN(key VARCHAR2 character set any_cs) RETURN BOOLEAN,
  MEMBER FUNCTION  getN_Type(key VARCHAR2 character set any_cs)
                   RETURN VARCHAR2,
  MEMBER FUNCTION  get_Keys_As_Nchar RETURN JSON_NKEY_LIST,

  MEMBER FUNCTION  remove_KeyN(key VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  rename_KeyN(keyOld VARCHAR2 character set any_cs,
                               keyNew VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,

  /* array functions */
  MEMBER FUNCTION  append(val VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val NUMBER) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val BOOLEAN) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val DATE) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val TIMESTAMP) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val BINARY_FLOAT) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val BINARY_DOUBLE) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val TIMESTAMP WITH TIME ZONE) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val CLOB) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val BLOB) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val JSON) RETURN BOOLEAN,
  MEMBER FUNCTION  append(val JDOM_T) RETURN BOOLEAN,
  MEMBER FUNCTION  append_Null RETURN BOOLEAN,

  MEMBER FUNCTION  append_Raw(val RAW) RETURN BOOLEAN,
  MEMBER FUNCTION  append_NString(val VARCHAR2 character set any_cs)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  append_NCLOB(val NCLOB) RETURN BOOLEAN,

  MEMBER FUNCTION  put(pos NUMBER, val VARCHAR2, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val NUMBER, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val BOOLEAN, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val DATE, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val TIMESTAMP, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val BINARY_FLOAT, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val BINARY_DOUBLE, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val TIMESTAMP WITH TIME ZONE,
                       overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val CLOB, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val BLOB, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val JSON, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put(pos NUMBER, val JDOM_T, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put_Null(pos NUMBER, overwrite BOOLEAN) RETURN BOOLEAN,

  MEMBER FUNCTION  put_NString(pos NUMBER,
                               val VARCHAR2 character set any_cs,
                               overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put_Raw(pos NUMBER, val RAW, overwrite BOOLEAN)
                   RETURN BOOLEAN,
  MEMBER FUNCTION  put_NCLOB(pos NUMBER, val NCLOB, overwrite BOOLEAN)
                   RETURN BOOLEAN,

  MEMBER FUNCTION  get(pos NUMBER)              RETURN JDOM_T,
  MEMBER FUNCTION  get_String(pos NUMBER)       RETURN VARCHAR2,
  MEMBER FUNCTION  get_NString(pos NUMBER)      RETURN NVARCHAR2,
  MEMBER FUNCTION  get_Raw(pos NUMBER)          RETURN RAW,
  MEMBER FUNCTION  get_Number(pos NUMBER)       RETURN NUMBER,
  MEMBER FUNCTION  get_Double(pos NUMBER)       RETURN BINARY_DOUBLE,
  MEMBER FUNCTION  get_Float(pos NUMBER)        RETURN BINARY_FLOAT,
  MEMBER FUNCTION  get_Boolean(pos NUMBER)      RETURN BOOLEAN,
  MEMBER FUNCTION  get_Date(pos NUMBER)         RETURN DATE,
  MEMBER FUNCTION  get_Timestamp(pos NUMBER)    RETURN TIMESTAMP,
  MEMBER FUNCTION  get_TimestampTZ(pos NUMBER)
                   RETURN TIMESTAMP WITH TIME ZONE,
  MEMBER FUNCTION  get_Clob(pos NUMBER, c CLOB) RETURN CLOB,
  MEMBER FUNCTION  get_Blob(pos NUMBER, b BLOB) RETURN BLOB,
  MEMBER FUNCTION  get_NClob(pos NUMBER, n NCLOB) RETURN NCLOB,
  MEMBER FUNCTION  get_Json(pos NUMBER)         RETURN JSON,

  MEMBER FUNCTION  get_Type(pos NUMBER)         RETURN VARCHAR2,
  MEMBER FUNCTION  remove(pos NUMBER)           RETURN BOOLEAN,

  /* modification ('select' is called 'redact') */
  MEMBER FUNCTION  patch(spec VARCHAR2)       RETURN BOOLEAN,
  MEMBER FUNCTION  mergepatch(patch VARCHAR2) RETURN BOOLEAN,
  MEMBER FUNCTION  redact(spec VARCHAR2)      RETURN BOOLEAN,
  MEMBER FUNCTION  patch(spec JDOM_T)         RETURN BOOLEAN,
  MEMBER FUNCTION  mergepatch(patch JDOM_T)   RETURN BOOLEAN,
  MEMBER FUNCTION  redact(spec JDOM_T)        RETURN BOOLEAN

)  NOT PERSISTABLE
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JDOM_T" AS
 -- parses string to dom
 STATIC FUNCTION parse(jsn IN varchar2) RETURN JDOM_T is EXTERNAL
    name "parse" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn OCIString, jsn INDICATOR sb4,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 STATIC FUNCTION parseN(jsn IN varchar2 character set any_cs)
                 RETURN JDOM_T is EXTERNAL
    name "parseN" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn OCIString, jsn INDICATOR sb4, jsn CHARSETID ub2,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 STATIC FUNCTION parse(jsn IN CLOB) RETURN JDOM_T is EXTERNAL
    name "parseClob" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn OCILobLocator, jsn INDICATOR sb4,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 STATIC FUNCTION parse(jsn IN BLOB) RETURN JDOM_T is EXTERNAL
    name "parseBlob" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn OCILobLocator, jsn INDICATOR sb4,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 STATIC FUNCTION parse(jsn IN BLOB, format IN varchar2) RETURN JDOM_T
    is EXTERNAL
    name "parseBlobFrm" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn OCILobLocator, jsn INDICATOR sb4,
               format OCIString, format INDICATOR sb4,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 STATIC FUNCTION  load(jsn IN JSON) return JDOM_T
    is EXTERNAL
    name "loadJson" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               jsn, jsn INDICATOR sb4,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

 -- creates an empty dom (object)
 STATIC FUNCTION create_Obj RETURN JDOM_T is EXTERNAL
    name "createObj" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  -- creates an empty dom (array)
 STATIC FUNCTION create_Arr RETURN JDOM_T is EXTERNAL
    name "createArr" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context,
               RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION stringify RETURN VARCHAR2 is EXTERNAL
    name "stringify" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context, self, self INDICATOR sb2,
               RETURN INDICATOR sb4, RETURN OCIString);

  MEMBER FUNCTION to_String RETURN VARCHAR2 is EXTERNAL
    name "toString" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context, self, self INDICATOR sb2,
               RETURN INDICATOR sb4, RETURN OCIString);

  MEMBER FUNCTION to_Number RETURN NUMBER IS EXTERNAL
     name "toNumber" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Clob(c CLOB) return CLOB IS EXTERNAL
     name "toClob" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                c OCILobLocator, c INDICATOR sb2,
                RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Blob(b BLOB) return BLOB IS EXTERNAL
     name "toBlob" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                b OCILobLocator, b INDICATOR sb2,
                RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Blob(b BLOB, format VARCHAR2) return BLOB IS EXTERNAL
     name "toBlobWFormat" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                b OCILobLocator, b INDICATOR sb2, format,
                RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_NClob(n NCLOB) return NCLOB IS EXTERNAL
     name "toNClob" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                n OCILobLocator, n INDICATOR sb2,
                RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Json return JSON IS EXTERNAL
     name "toJson" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN DURATION OCIDuration, RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Boolean RETURN BOOLEAN IS EXTERNAL
     name "toBoolean" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Date RETURN DATE IS EXTERNAL
     name "toDate" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION to_Timestamp RETURN TIMESTAMP IS EXTERNAL
     name "toTStamp" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return OCIDateTime);

  MEMBER FUNCTION is_Object RETURN BOOLEAN is EXTERNAL
     name "isObject" library DBMS_JDOM_LIB WITH CONTEXT
    parameters(context, self, self INDICATOR sb2,
               RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_Array RETURN BOOLEAN is EXTERNAL
     name "isArray" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_Scalar RETURN BOOLEAN is EXTERNAL
     name "isScalar" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_String RETURN BOOLEAN is EXTERNAL
     name "isString" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   -- This continues to call the old entry point for compatibility
   MEMBER FUNCTION is_Number RETURN BOOLEAN is EXTERNAL
     name "isNumber" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_Number(typ in VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "isNumberTyped" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                typ OCIString, typ INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_Boolean RETURN BOOLEAN is EXTERNAL
     name "isBoolean" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_True RETURN BOOLEAN is EXTERNAL
     name "isTrue" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION is_False RETURN BOOLEAN is EXTERNAL
     name "isFalse" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION is_Null RETURN BOOLEAN is EXTERNAL
     name "isNull" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION is_Date RETURN BOOLEAN is EXTERNAL
     name "isDate" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION is_Timestamp RETURN BOOLEAN is EXTERNAL
     name "isTStamp" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

  MEMBER FUNCTION is_Binary RETURN BOOLEAN is EXTERNAL
     name "isBinary" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION  get_Size RETURN NUMBER  is EXTERNAL
     name "getSize" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCINumber);

   MEMBER FUNCTION clone RETURN JDOM_T is EXTERNAL
     name "clone" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                return DURATION OCIDuration, return INDICATOR sb4, return);

   MEMBER FUNCTION on_Error(val NUMBER)  RETURN BOOLEAN is EXTERNAL
     name "onError" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCINumber, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    -- returns TRUE iff object has the requested key
    MEMBER FUNCTION has_Key(key VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "hasKey_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    -- returns TRUE iff object has the requested key
    MEMBER FUNCTION has_KeyN(key VARCHAR2 character set any_cs)
           RETURN BOOLEAN is EXTERNAL
     name "hasNkey_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION get_Keys RETURN JSON_KEY_LIST is EXTERNAL
     name "getKeys_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION get_Keys_As_Nchar RETURN JSON_NKEY_LIST is EXTERNAL
     name "getNkeys_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION rename_Key(keyOld VARCHAR2, keyNew VARCHAR2)
        RETURN BOOLEAN is EXTERNAL
     name "renameKey_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                keyOld OCIString, keyOld INDICATOR sb2,
                keyNew OCIString, keyNew INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION rename_KeyN(keyOld VARCHAR2 character set any_cs,
                                keyNew VARCHAR2 character set any_cs)
                    RETURN BOOLEAN is EXTERNAL
     name "renameNkey_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                keyOld OCIString, keyOld INDICATOR sb2, keyOld CHARSETID ub2,
                keyNew OCIString, keyNew INDICATOR sb2, keyNew CHARSETID ub2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION get_Type(key VARCHAR2) RETURN VARCHAR2 is EXTERNAL
     name "getType_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIString);

    MEMBER FUNCTION get_Type(pos NUMBER) RETURN VARCHAR2 is EXTERNAL
     name "getType_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIString);

    MEMBER FUNCTION getN_Type(key VARCHAR2 character set any_cs)
           RETURN VARCHAR2 is EXTERNAL
     name "getType_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIString);

    MEMBER FUNCTION remove(key VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "remove_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION remove_KeyN(key VARCHAR2 character set any_cs)
           RETURN BOOLEAN is EXTERNAL
     name "remove_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, return);

     MEMBER FUNCTION remove(pos NUMBER) RETURN BOOLEAN is EXTERNAL
     name "remove_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    -- the putters should be procedures instead of functions
   MEMBER FUNCTION put(key VARCHAR2, val VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "setString_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                val OCIString, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, nval NUMBER) RETURN BOOLEAN is EXTERNAL
     name "setNumber_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                nval OCINumber, nval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, bval BOOLEAN) RETURN BOOLEAN is EXTERNAL
     name "setBoolean_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                bval, bval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, yval DATE) RETURN BOOLEAN is EXTERNAL
     name "setDate_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                yval OCIDate, yval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, tval TIMESTAMP)
                    RETURN BOOLEAN IS EXTERNAL
     name "setTStamp_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                tval OCIDateTime, tval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, zval TIMESTAMP WITH TIME ZONE)
                    RETURN BOOLEAN IS EXTERNAL
     name "setTStamp_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                zval OCIDateTime, zval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, fval BINARY_FLOAT)
                    RETURN BOOLEAN IS EXTERNAL
     name "setFloat_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                fval float NATIVE, fval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, dval BINARY_DOUBLE) RETURN BOOLEAN
        IS EXTERNAL
     name "setDouble_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                dval double NATIVE, dval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

     MEMBER FUNCTION put(key VARCHAR2, val CLOB) RETURN BOOLEAN IS EXTERNAL
     name "setClob_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, val BLOB) RETURN BOOLEAN IS EXTERNAL
    name "setBlob_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, val JSON) RETURN BOOLEAN IS EXTERNAL
    name "setJson_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                val, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(key VARCHAR2, val JDOM_T) RETURN BOOLEAN IS EXTERNAL
     name "set_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                val, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put_Null(key VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "setNull_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN_Null(key VARCHAR2 character set any_cs)
                    RETURN BOOLEAN is EXTERNAL
     name "setNull_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION put_NString(key VARCHAR2 character set any_cs,
                               val VARCHAR2 character set any_cs)
                   RETURN BOOLEAN is EXTERNAL
     name "setNString_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val OCIString, val INDICATOR sb2, val CHARSETID ub2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION put_Raw(key VARCHAR2 character set any_cs, val RAW)
                   RETURN BOOLEAN is EXTERNAL
     name "setRaw_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val OCIRaw, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   -- put with NVARCHAR key

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         nval NUMBER) RETURN BOOLEAN is EXTERNAL
     name "setNumber_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                nval OCINumber, nval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         bval BOOLEAN) RETURN BOOLEAN is EXTERNAL
     name "setBoolean_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                bval, bval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         yval DATE) RETURN BOOLEAN is EXTERNAL
     name "setDate_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                yval OCIDate, yval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         tval TIMESTAMP)  RETURN BOOLEAN IS EXTERNAL
     name "setTStamp_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                tval OCIDateTime, tval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         zval TIMESTAMP WITH TIME ZONE)
                    RETURN BOOLEAN IS EXTERNAL
     name "setTStamp_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                zval OCIDateTime, zval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         fval BINARY_FLOAT) RETURN BOOLEAN IS EXTERNAL
     name "setFloat_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                fval float NATIVE, fval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs,
                         dval BINARY_DOUBLE) RETURN BOOLEAN
        IS EXTERNAL
     name "setDouble_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                dval double NATIVE, dval INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs, val JDOM_T)
                    RETURN BOOLEAN IS EXTERNAL
     name "setNkey_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs, val JSON)
                    RETURN BOOLEAN IS EXTERNAL
    name "setJson_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

     MEMBER FUNCTION putN(key VARCHAR2 character set any_cs, val CLOB)
                     RETURN BOOLEAN IS EXTERNAL
     name "setClob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION putN(key VARCHAR2 character set any_cs, val BLOB)
                    RETURN BOOLEAN IS EXTERNAL
    name "setBlob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION put_NCLOB(key VARCHAR2 character set any_cs, val NCLOB)
                   RETURN BOOLEAN is EXTERNAL
     name "setClob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    -- put with pos
    MEMBER FUNCTION put(pos NUMBER, val VARCHAR2, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIString, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val NUMBER, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setNumber_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCINumber, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val BOOLEAN, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setBoolean_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION put(pos NUMBER, val DATE, overwrite BOOLEAN)
                   RETURN BOOLEAN is EXTERNAL
     name "setDate_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIDate, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val TIMESTAMP, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setTStamp_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIDateTime, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val TIMESTAMP WITH TIME ZONE,
                        overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setTStamp_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIDateTime, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val BINARY_FLOAT, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setFloat_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val float NATIVE, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val BINARY_DOUBLE, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setDouble_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val double NATIVE, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val CLOB, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val BLOB, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setBlob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val JSON, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setJson_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put(pos NUMBER, val JDOM_T, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "set_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put_Null(pos NUMBER, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setNull_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put_NString(pos NUMBER,
                                val VARCHAR2 character set any_cs,
                                overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setNString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIString, val INDICATOR sb2, val CHARSETID ub2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put_Raw(pos NUMBER, val RAW, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setRaw_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCIRaw, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);


   -- append (end of array)
    MEMBER FUNCTION append(val JDOM_T) RETURN BOOLEAN is EXTERNAL
     name "add_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "addString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIString, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val NUMBER) RETURN BOOLEAN is EXTERNAL
     name "addNumber_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCINumber, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val BOOLEAN) RETURN BOOLEAN is EXTERNAL
     name "addBoolean_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val , val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val DATE) RETURN BOOLEAN is EXTERNAL
     name "addDate_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIDate, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val TIMESTAMP) RETURN BOOLEAN is EXTERNAL
     name "addTStamp_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIDateTime, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val TIMESTAMP WITH TIME ZONE)
                    RETURN BOOLEAN is EXTERNAL
     name "addTStamp_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIDateTime, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val BINARY_FLOAT) RETURN BOOLEAN is EXTERNAL
     name "addFloat_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val float NATIVE, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val BINARY_DOUBLE) RETURN BOOLEAN is EXTERNAL
     name "addDouble_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val double NATIVE, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val CLOB) RETURN BOOLEAN is EXTERNAL
     name "addClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val BLOB) RETURN BOOLEAN is EXTERNAL
     name "addBlob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append(val JSON) RETURN BOOLEAN is EXTERNAL
     name "addJson_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
               val, val INDICATOR sb2,
               RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append_Null RETURN BOOLEAN is EXTERNAL
     name "addNull_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append_NString(val VARCHAR2 character set any_cs)
                    RETURN BOOLEAN is EXTERNAL
     name "addNString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIString, val INDICATOR sb2, val CHARSETID ub2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append_Raw(val RAW) RETURN BOOLEAN is EXTERNAL
     name "addRaw_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCIRaw, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION put_NCLOB(pos NUMBER, val NCLOB, overwrite BOOLEAN)
                    RETURN BOOLEAN is EXTERNAL
     name "setClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                overwrite, overwrite  INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION append_NCLOB(val NCLOB) RETURN BOOLEAN is EXTERNAL
     name "addClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                val OCILobLocator, val INDICATOR sb2,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION get(key VARCHAR2) RETURN JDOM_T is EXTERNAL
     name "get_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION getN(key VARCHAR2 character set any_cs)
             RETURN JDOM_T is EXTERNAL
     name "get_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, return);

    MEMBER FUNCTION get(pos NUMBER) RETURN JDOM_T is EXTERNAL
     name "get_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, return);

   -- RETURN an Scalar val as VARCHAR2, non string vals will be casted to
   -- to strings. If a key does not exist we RETURN NULL;
   MEMBER FUNCTION get_String(key VARCHAR2) RETURN VARCHAR2 is EXTERNAL
     name "getString_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIString);

   MEMBER FUNCTION getN_String(key VARCHAR2 character set any_cs)
                   RETURN VARCHAR2 is EXTERNAL
     name "getString_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIString);

   MEMBER FUNCTION get_NString(key VARCHAR2 character set any_cs)
                   RETURN NVARCHAR2 is EXTERNAL
     name "getNString_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIString);

   MEMBER FUNCTION get_Raw(key VARCHAR2) RETURN RAW is EXTERNAL
     name "getRaw_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIRaw);

   MEMBER FUNCTION getN_Raw(key VARCHAR2 character set any_cs)
                   RETURN RAW is EXTERNAL
     name "getRaw_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIRaw);

   MEMBER FUNCTION get_String(pos NUMBER) RETURN VARCHAR2 is EXTERNAL
     name "getString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIString);

   MEMBER FUNCTION get_NString(pos NUMBER) RETURN NVARCHAR2 is EXTERNAL
     name "getNString_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIString);

   MEMBER FUNCTION get_Raw(pos NUMBER) RETURN RAW is EXTERNAL
     name "getRaw_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIRaw);

   MEMBER FUNCTION get_Number(key VARCHAR2) RETURN NUMBER is EXTERNAL
     name "getNumber_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCINumber);

   MEMBER FUNCTION get_Number(pos NUMBER) RETURN NUMBER is EXTERNAL
     name "getNumber_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCINumber);

   MEMBER FUNCTION getN_Number(key VARCHAR2 character set any_cs)
                   RETURN NUMBER is EXTERNAL
     name "getNumber_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCINumber);

   MEMBER FUNCTION get_Double(key VARCHAR2) RETURN BINARY_DOUBLE is EXTERNAL
     name "getDouble_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Double(pos NUMBER) RETURN BINARY_DOUBLE is EXTERNAL
     name "getDouble_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Double(key VARCHAR2 character set any_cs)
                   RETURN BINARY_DOUBLE is EXTERNAL
     name "getDouble_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Float(key VARCHAR2) RETURN BINARY_FLOAT is EXTERNAL
     name "getFloat_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Float(pos NUMBER) RETURN BINARY_FLOAT is EXTERNAL
     name "getFloat_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Float(key VARCHAR2 character set any_cs)
                   RETURN BINARY_FLOAT is EXTERNAL
     name "getFloat_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Date(key VARCHAR2) RETURN DATE is EXTERNAL
     name "getDate_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDate);

   MEMBER FUNCTION get_Date(pos NUMBER) RETURN DATE is EXTERNAL
     name "getDate_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDate);

   MEMBER FUNCTION getN_Date(key VARCHAR2 character set any_cs)
                   RETURN DATE is EXTERNAL
     name "getDate_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIDate);

   MEMBER FUNCTION get_Timestamp(key VARCHAR2) RETURN TIMESTAMP is EXTERNAL
     name "getTStamp_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION get_Timestamp(pos NUMBER) RETURN TIMESTAMP is EXTERNAL
     name "getTStamp_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION getN_Timestamp(key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP is EXTERNAL
     name "getTStamp_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION get_TimestampTZ(key VARCHAR2)
                   RETURN TIMESTAMP WITH TIME ZONE is EXTERNAL
     name "getTSTZ_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION get_TimestampTZ(pos NUMBER)
                   RETURN TIMESTAMP WITH TIME ZONE is EXTERNAL
     name "getTSTZ_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION getN_TimestampTZ(key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP WITH TIME ZONE is EXTERNAL
     name "getTSTZ_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN OCIDateTime);

   MEMBER FUNCTION get_Boolean(key VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "getBoolean_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Boolean(pos NUMBER) RETURN BOOLEAN is EXTERNAL
     name "getBoolean_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Boolean(key VARCHAR2 character set any_cs)
                   RETURN BOOLEAN is EXTERNAL
     name "getBoolean_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Clob(key VARCHAR2, c CLOB)
                   RETURN CLOB is EXTERNAL
     name "getClob_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                c OCILobLocator, c INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Blob(key VARCHAR2, b BLOB)
                   RETURN BLOB is EXTERNAL
     name "getBlob_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                b OCILobLocator, b INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Json(key VARCHAR2)
     RETURN JSON is EXTERNAL
     name "getJson_Obj" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Clob(key VARCHAR2 character set any_cs, c CLOB)
                   RETURN CLOB is EXTERNAL
     name "getClob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                c OCILobLocator, c INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Blob(key VARCHAR2 character set any_cs, b BLOB)
                   RETURN BLOB is EXTERNAL
     name "getBlob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                b OCILobLocator, b INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION getN_Json(key VARCHAR2 character set any_cs)
                   RETURN JSON is EXTERNAL
     name "getJson_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_NClob(key VARCHAR2 character set any_cs, n NCLOB)
                   RETURN NCLOB is EXTERNAL
     name "getNClob_Nkey" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                key OCIString, key INDICATOR sb2, key CHARSETID ub2,
                n OCILobLocator, n INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_Clob(pos NUMBER, c CLOB)
                   RETURN CLOB is EXTERNAL
     name "getClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                c OCILobLocator, c INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

    MEMBER FUNCTION get_Blob(pos NUMBER, b BLOB)
                    RETURN BLOB is EXTERNAL
     name "getBlob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                b OCILobLocator, b INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION get_NClob(pos NUMBER, n NCLOB)
                   RETURN NCLOB is EXTERNAL
     name "getNClob_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                n OCILobLocator, n INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

    MEMBER FUNCTION get_Json(pos NUMBER)
                    RETURN JSON is EXTERNAL
     name "getJson_Arr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                pos OCINumber, pos INDICATOR sb2,
                RETURN DURATION OCIDuration,
                RETURN INDICATOR sb4, RETURN);

   MEMBER FUNCTION patch(spec VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "patchStr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                spec OCIString, spec INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION mergepatch(patch VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "mergePatchStr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                patch OCIString, patch INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION redact(spec VARCHAR2) RETURN BOOLEAN is EXTERNAL
     name "selectStr" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                spec OCIString, spec INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION patch(spec JDOM_T) RETURN BOOLEAN is EXTERNAL
     name "patchPls" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                spec, spec INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION mergepatch(patch JDOM_T) RETURN BOOLEAN is EXTERNAL
     name "mergePatchPls" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                patch, patch INDICATOR sb2,
                RETURN INDICATOR sb4, return);

   MEMBER FUNCTION redact(spec JDOM_T) RETURN BOOLEAN is EXTERNAL
     name "selectPls" library DBMS_JDOM_LIB WITH CONTEXT
     parameters(context, self, self INDICATOR sb2,
                spec, spec INDICATOR sb2,
                RETURN INDICATOR sb4, return);

END;

/
--------------------------------------------------------
--  DDL for Type JOB
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOB" FORCE AS OBJECT
(
  -- Job name and classification
  job_name              VARCHAR2(100),  /* 3*M_IDEN + 10 */
  job_class             VARCHAR2(32),
  job_style             VARCHAR2(17),

  -- Program/template related attributes
  -- Lightweight jobs cannot have inlined program
  job_template          VARCHAR2(100),
  program_action        VARCHAR2(4000),
  action_type           VARCHAR2(20),

  -- Schedule related attributes
  -- Lightweight jobs cannot have start_date, end_date or
  -- schedule_limit set.
  schedule_name         VARCHAR2(65),
  repeat_interval       VARCHAR2(4000),
  schedule_limit        INTERVAL DAY TO SECOND,
  start_date            TIMESTAMP WITH TIME ZONE,
  end_date              TIMESTAMP WITH TIME ZONE,
  event_condition       VARCHAR2(4000),
  queue_spec            VARCHAR2(261),

  -- Argument related attributes
  number_of_args        NUMBER,
  arguments             SYS.JOBARG_ARRAY,

  -- Misc other attributes
  -- Of these only priority, logging_level, restartable and
  -- stop_on_window_exit are settable for lightweight jobs
  priority              NUMBER,
  job_weight            NUMBER,
  max_run_duration      INTERVAL DAY TO SECOND,
  max_runs              NUMBER,
  max_failures          NUMBER,
  logging_level         NUMBER,
  restartable           VARCHAR2(5),
  stop_on_window_exit   VARCHAR2(5),
  raise_events          NUMBER,
  comments              VARCHAR2(4000),
  auto_drop             VARCHAR2(5),
  enabled               VARCHAR2(5),
  follow_default_tz     VARCHAR2(5),
  parallel_instances    VARCHAR2(5),
  aq_job                VARCHAR2(5),
  instance_id           NUMBER,
  -- named program and named schedule
  CONSTRUCTOR FUNCTION job
  (
    job_name            IN     VARCHAR2,
    job_style           IN     VARCHAR2 DEFAULT 'REGULAR',
    job_template        IN     VARCHAR2 DEFAULT NULL,
    program_action      IN     VARCHAR2 DEFAULT NULL,
    action_type         IN     VARCHAR2 DEFAULT NULL,
    schedule_name       IN     VARCHAR2 DEFAULT NULL,
    repeat_interval     IN     VARCHAR2 DEFAULT NULL,
    event_condition     IN     VARCHAR2 DEFAULT NULL,
    queue_spec          IN     VARCHAR2 DEFAULT NULL,
    start_date          IN     TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    end_date            IN     TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    number_of_args      IN     NATURAL DEFAULT NULL,
    arguments           IN     SYS.JOBARG_ARRAY DEFAULT NULL,
    job_class           IN     VARCHAR2 DEFAULT 'DEFAULT_JOB_CLASS',
    schedule_limit      IN     INTERVAL DAY TO SECOND DEFAULT NULL,
    priority            IN     NATURAL DEFAULT NULL,
    job_weight          IN     NATURAL DEFAULT NULL,
    max_run_duration    IN     INTERVAL DAY TO SECOND DEFAULT NULL,
    max_runs            IN     NATURAL DEFAULT NULL,
    max_failures        IN     NATURAL DEFAULT NULL,
    logging_level       IN     NATURALN DEFAULT 64,
    restartable         IN     BOOLEAN DEFAULT FALSE,
    stop_on_window_exit IN     BOOLEAN DEFAULT FALSE,
    raise_events        IN     NATURAL DEFAULT NULL,
    comments            IN     VARCHAR2 DEFAULT NULL,
    auto_drop           IN     BOOLEAN DEFAULT TRUE,
    enabled             IN     BOOLEAN DEFAULT FALSE,
    follow_default_tz   IN     BOOLEAN DEFAULT FALSE,
    parallel_instances  IN     BOOLEAN DEFAULT FALSE,
    aq_job              IN     BOOLEAN DEFAULT FALSE,
    instance_id         IN     NATURAL DEFAULT NULL
  )
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JOB" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
fbf 4d4
H+xFR2e2NCBW3yB86ILcYXrIdKcwg5DqLscFyi/NrZ2suuyIGwfcsAcjI93TpynKaaaVUtHk
taqz6VRLyumnHli0/7kS1SIzhjFMW9xKRe3xnZJadRBmGrOXe4Lf3P3Aq1yGRiuvmeK7pYAV
v2RUcr0/vSoQNILrblg6NbYlRQpd/Volm7b9Y+9yQL+MkYutx6S7W/p2ndlcjIn33wRViDwS
b7HtnG/uGQKGMI/eYa1On4k0V9D4IWpb/24fl1JO/12Hq6rBl0JTTytd11Ww7fDPXRnLNKgo
zdd/hs9t0CSzbn2tzvg3cUbarrXxrjvOg1Fculs6T3wnitBoMBCbR/VhdIx1/bJ2hpcN7EiK
7lCKl2rNPbzm8fs25qufTGsHdn4UA5/q+Rm8ztsj4vGiGIdTZfLyN29vjyEtenG7J4eZeUaY
4qSGsfgoDL64s5BV79hBEDCCxZqsJGyDjJm8RC3QYldL3FmFs7iYT2wysb09Qr2UZrGTxbM/
c25tuJe4n4nZ8SQnYq3Zbra3p3IBa1soOwZmwwqWQapG1e2ugllUubCeP3AL8LkfKZiwE/Dc
+Dx9OAIrZPOjAE/VKm7pDIXLb4MxoQy9W38XnfhogP0EfpPAvUwvuTUq6xCasC3EaQ9ds+n/
KAhRVY3wZyNCnq3h0USh0a58doSXpqaK6w5ul5lax0m9gMp3d+wojyLAhaF0+HMXRIiA/Pz2
QQMhcsyjX+mjLtqSMlYhmhGtDREA8N9Rwx3jUbPmszQOJikg28X9e9c77IthDAoZvvNIudCO
gXpFfZH64WudSgITL2ITmZV5Cwut1UysbwCp6IMZo6HFkXvqSUw8BSupAY2zur3Mcba6qOhh
CTTGReUirB5DpY4SFHfZ9vH0yP4t4fEpaVFRolY4tzsVlcxxBhu6AgzCf4TB5iZBhyaVZfUh
ZiFv9GwhdS9LiQKIo7TzvDzWWMxCPEHzXJWXhBtbyZE1B1D648ihAwFofhVN8kpmuCk1dhrp
gnr988LTz4hMV+DZ3b+Jjg/J2O7xQcWWwN/qiDLraWzfq/PAaxNlvJ9ik5/0YZTFvYzTrRPz
RY6iiIe0bTZHo+dJD8Jv3qCOZ1dPniDvDWJlpNnK0hSR1JxY9XRFRzErXfbD0VdMSZkVVgHy
YLEizqTTP0CP9ZPllHdxb9w0BxZUUDkbHeZwefE4hSNTKT0O6RW/TZVqXjD4MyhhZ5jt

/
--------------------------------------------------------
--  DDL for Type JOBARG
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOBARG" FORCE AS OBJECT
(
  arg_position          NUMBER,
  arg_text_value        VARCHAR2(4000),
  arg_anydata_value     SYS.ANYDATA,
  arg_operation         VARCHAR2(5),
  -- Set text argument
  CONSTRUCTOR FUNCTION jobarg
  (
    arg_position        IN     POSITIVEN,
    arg_value           IN     VARCHAR2
  )
  RETURN SELF AS RESULT,
  -- Set anydata argument
  CONSTRUCTOR FUNCTION jobarg
  (
    arg_position        IN     POSITIVEN,
    arg_value           IN     SYS.ANYDATA
  )
  RETURN SELF AS RESULT,
  -- If arg_reset is TRUE then the argument at that position is reset,
  -- otherwise it is set to a NULL value.
  CONSTRUCTOR FUNCTION jobarg
  (
    arg_position        IN     POSITIVEN,
    arg_reset           IN     BOOLEAN DEFAULT FALSE
  )
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JOBARG" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
47e 189
VWKY3FROeSrUPaES18Yk85SruGcwg9e3LkjWfC9gmLk+yYBmXFZFdPzg3YTmkfD3AGA4Pfia
UR2f8oWuPVyjDGAL+L2qPzmIEqyDWPNK4mCdW3RkpvCGyiLfBnqg9/0pdhdn6niD+6D5ikx9
iw1oRcNjKTfOzRN2UGCsYwHAZ5p2UJ3VxD25oVEX55G6slFqLzt95Hbl6BDGTpmwgcANtbkL
jbCjC+ZJ+r1lVyjiFl2zDo/hwKAzGFIAQnq7VDbxZvs+zsO2E/xYOWoEl27kWNO7U74I/lrS
LPLDiBTE0/bBVqjWa29cb6ARHXN4kJnrDR8H9x1jNiiycnGfWSlwnUXQTxVxz59jh+tnh/+1
m+gWYZQaVbQRtJjE2gCHvKatKi/O

/
--------------------------------------------------------
--  DDL for Type JOBARG_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOBARG_ARRAY" FORCE AS TABLE OF JOBARG;

/
--------------------------------------------------------
--  DDL for Type JOB_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOB_ARRAY" AS TABLE OF JOB;

/
--------------------------------------------------------
--  DDL for Type JOBATTR
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOBATTR" FORCE AS OBJECT
(
  job_name              VARCHAR2(100),  /* 3*M_IDEN + 10 */
  attr_name             VARCHAR2(30),
  char_value            VARCHAR2(4000),
  char_value2           VARCHAR2(4000),
  args_value            SYS.JOBARG_ARRAY,
  num_value             NUMBER,
  timestamp_value       TIMESTAMP WITH TIME ZONE,
  interval_value        INTERVAL DAY TO SECOND,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     VARCHAR2,
    attr_value2         IN     VARCHAR2 DEFAULT NULL
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     NUMBER
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     BOOLEAN
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     TIMESTAMP WITH TIME ZONE
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     INTERVAL DAY TO SECOND
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2,
    attr_value          IN     SYS.JOBARG_ARRAY
  )
  RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION jobattr
  (
    job_name            IN     VARCHAR2,
    attr_name           IN     VARCHAR2
  )
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JOBATTR" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
d65 203
NXlwCEEwN+dhwrgoSQP6YI8a8Ycwg80rLiDWfHRVQp0Vxi7s6PCG5aThdd9euOXbKdvRc7W1
4Mt5PnxwE8WNn6vTLIvtdXqdV6wKKuYnTp4ZfuV1pBaqmciTm4rm1Dw18xYLeSndL87c3OMI
p8P0UHshPcTwwDHyvl1rG9TMEItXUoxZ3Sy2t39mXVRNcAQWBO/WuUP1ha/zMCECfYlQmTUZ
sexecSflA4DkLcz+m4MWTHbujBuvEw7p47e09q18/BHI8fWtofiESCnQQlF1b1prdpVUnH2T
jR7MQBtgSY8vOOrlzl+JltHAoePOjlV0PJ/l+fADHQG7MRmESXP5TkHoPKvD9YdeMrNB02S4
nJ+FzcFV5yEcgK2uEstD8TqqzG68Fqs3peJCXAelOL0XEXM3o08yHXWDpWRoQ2rSqOqUS5Qu
ZcbPOdCdPAjgVkF+gdWltOoig++SxJetXNePSMQz1v/cKiUmPA8tmAO1og9n0HOfjPCcE67D
fSyv

/
--------------------------------------------------------
--  DDL for Type JOBATTR_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOBATTR_ARRAY" AS TABLE OF JOBATTR;

/
--------------------------------------------------------
--  DDL for Type JOB_DEFINITION
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOB_DEFINITION" AS OBJECT
(
  -- Job name and classification
  job_name                VARCHAR2(394),  /* 3*M_IDEN + 10 */
  job_class               VARCHAR2(128),
  job_style               VARCHAR2(17),

  -- Program/template related attributes
  -- Lightweight jobs cannot have inlined program
  program_name            VARCHAR2(394),  /* 3*M_IDEN + 10 */
  job_action              VARCHAR2(4000),
  job_type                VARCHAR2(20),

  -- Schedule related attributes
  -- Lightweight jobs cannot have start_date, end_date or
  -- schedule_limit set.
  schedule_name           VARCHAR2(261), /* 2*M_IDEN + 5 */
  repeat_interval         VARCHAR2(4000),
  schedule_limit          INTERVAL DAY TO SECOND,
  start_date              TIMESTAMP WITH TIME ZONE,
  end_date                TIMESTAMP WITH TIME ZONE,
  event_condition         VARCHAR2(4000),
  queue_spec              VARCHAR2(394),  /* 3*M_IDEN + 10 */

  -- Argument related attributes
  number_of_arguments     NUMBER,
  arguments               SYS.JOBARG_ARRAY,

  -- Misc other attributes
  -- Of these only priority, logging_level, restartable and
  -- stop_on_window_close are settable for lightweight jobs
  job_priority            NUMBER,
  job_weight              NUMBER,
  max_run_duration        INTERVAL DAY TO SECOND,
  max_runs                NUMBER,
  max_failures            NUMBER,
  logging_level           NUMBER,
  restartable             VARCHAR2(5),
  stop_on_window_close    VARCHAR2(5),
  raise_events            NUMBER,
  comments                VARCHAR2(4000),
  auto_drop               VARCHAR2(5),
  enabled                 VARCHAR2(5),
  follow_default_timezone VARCHAR2(5),
  parallel_instances      VARCHAR2(5),
  aq_job                  VARCHAR2(5),
  instance_id             NUMBER,
  credential_name         VARCHAR2(65),
  destination             VARCHAR2(4000),
  database_role           VARCHAR2(20),
  allow_runs_in_restricted_mode  VARCHAR2(5),
  restart_on_recovery     VARCHAR2(5),
  restart_on_failure      VARCHAR2(5),
  connect_credential_name         VARCHAR2(65),
  store_output            VARCHAR2(5),
  -- named program and named schedule
  CONSTRUCTOR FUNCTION job_definition
  (
    job_name                IN     VARCHAR2,
    job_style               IN     VARCHAR2 DEFAULT 'REGULAR',
    program_name            IN     VARCHAR2 DEFAULT NULL,
    job_action              IN     VARCHAR2 DEFAULT NULL,
    job_type                IN     VARCHAR2 DEFAULT NULL,
    schedule_name           IN     VARCHAR2 DEFAULT NULL,
    repeat_interval         IN     VARCHAR2 DEFAULT NULL,
    event_condition         IN     VARCHAR2 DEFAULT NULL,
    queue_spec              IN     VARCHAR2 DEFAULT NULL,
    start_date              IN     TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    end_date                IN     TIMESTAMP WITH TIME ZONE DEFAULT NULL,
    number_of_arguments     IN     NATURAL DEFAULT NULL,
    arguments               IN     SYS.JOBARG_ARRAY DEFAULT NULL,
    job_class               IN     VARCHAR2 DEFAULT 'DEFAULT_JOB_CLASS',
    schedule_limit          IN     INTERVAL DAY TO SECOND DEFAULT NULL,
    job_priority            IN     NATURAL DEFAULT NULL,
    job_weight              IN     NATURAL DEFAULT NULL,
    max_run_duration        IN     INTERVAL DAY TO SECOND DEFAULT NULL,
    max_runs                IN     NATURAL DEFAULT NULL,
    max_failures            IN     NATURAL DEFAULT NULL,
    logging_level           IN     NATURALN DEFAULT 64,
    restartable             IN     BOOLEAN DEFAULT FALSE,
    stop_on_window_close    IN     BOOLEAN DEFAULT FALSE,
    raise_events            IN     NATURAL DEFAULT NULL,
    comments                IN     VARCHAR2 DEFAULT NULL,
    auto_drop               IN     BOOLEAN DEFAULT TRUE,
    enabled                 IN     BOOLEAN DEFAULT FALSE,
    follow_default_timezone IN     BOOLEAN DEFAULT FALSE,
    parallel_instances      IN     BOOLEAN DEFAULT FALSE,
    aq_job                  IN     BOOLEAN DEFAULT FALSE,
    instance_id             IN     NATURAL DEFAULT NULL,
    credential_name         IN     VARCHAR2 DEFAULT NULL,
    destination             IN     VARCHAR2 DEFAULT NULL,
    database_role           IN     VARCHAR2 DEFAULT NULL,
    allow_runs_in_restricted_mode IN BOOLEAN DEFAULT FALSE,
    restart_on_recovery     IN     BOOLEAN DEFAULT FALSE,
    restart_on_failure      IN     BOOLEAN DEFAULT FALSE,
    connect_credential_name IN     VARCHAR2 DEFAULT NULL,
    store_output            IN     BOOLEAN DEFAULT TRUE
  )
  RETURN SELF AS RESULT
);
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JOB_DEFINITION" wrapped
a000000
1
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
abcd
e
2a9b 9fb
r7sVIMMN3G+xz1oVOVbqLBDcXXAwg9ejDCBo3y+5MZ3mxFVECWrcbjZ9PPtT07HJ5vSe6TEx
h/XFg+EAb32au8hmPiKBWnmgRPxW+iBBbqgHGttjlZX0XJwGgtqylCK3QOcV7OEy6unMwui2
NJZEhpW+IPIqBh37DQe1mT1VDqsfr6oazLV6qIciZvkz8ES/BuYIelOmrU2wUbRS5FBe27/v
QtkxHYAyFJaAGdKJ3KyzEYAtkAlaIJS6Ppib8+oAlWtF2Yl2xAT0NyHhTkmieGkGSWjj+4tk
ZkEt2YkPEmiGa/ZSvjHcN1MExRS48QnIqx0aSG0XZhxcA84CKldjEF5szs8osOhkrnUoinrK
+VCxj4n/Q3fKs8e4fll9au+URQy/svP7FnBHs2y2fGzpTMTf1IHQr9O5rM5rGhtm4JGMjOEq
NtV7VrAAjGnZvYaicdOeQxCovU9/QjCOoQybRiqS36W8iMUEv2q4Covsrpz0B0JE/+NQQYZI
tqgBKCgaQgQWFNPX09+nm2qQ+lSNRH2OVnnsudsElRFm2u+DOLcA2KRUgnq36OByL6bYah4W
rWakHMPUIILCkTLF2+oae/xE/cX/gyEBTVaKqLSRYfUuXI4e56TVcl8JpW2h01jSxcGcPro2
i15ZOKQC+t7ytp7ZiX0KWdQG2qAqUTkJeW208Yaei0bK/CAf2ccJNX33OekSBZ7yNvttykBX
jAXfFhqLougbV7/Ir3KhPrgqd9gJXoIfYQvlhXXByM6udQ8re7Frd/rtn6NwEN64vf0Lj0Mq
E/2GMHDtERItZQY3ubhsDQK+SHBSjBdN5Rqbpqk/XDj0RaRo4IURS51zMFcVV4tuCDVguDuM
YXs9VVCZ5jiUnegJ+FJbeydIzt5o/kwSM794eHgYmr1qwuh0nvkwGiRVB0TbUl/8A7ocyOIR
tH2M5noG9zvhAj0HojlNVAZIqhKqErSkKqYnpnAyNMCq+PzcPx38vHl/mgXi1ly0gPnk3uVs
mTZ+hjjFeEVSmAWUKwUhb6y81CqGH1gdwKGrWIetG4vn/4/IkB7zC8SChvgF1qDXC8dZ7hnF
aP+s2B8BkFFmQE3FBiNo1QSAbHe2GJX5zcaYKLuaMOTLrcTWJO2DBVnYIYM+O7ZOkMRIwcBo
6M6Y/rs81Rx9F2bq5RwxieceOzldixfDOAqQxB7NaHIEJyh/I0DLRIYbVP70vV8RIQNq8nIU
dP866Rgw6WRHV5VyJfhwRDDMhLXkhsSatZL46jq/Cju/HnmQeFrsbntvAQYiAXms5Kpwn99t
D90GPT4iweycbSekUDijkjrF/hOnnw8puFHY5FHJGRSYWwkNLkQXhCsVNbceLkfWjyBTij0t
yQFgBPycrviBmI1Sjar7tpLZ4qrueW2ZkWhk6rwLYtKgSxvWI8fA7Rg+Q2qpMBguTUIXvdar
YpO/7c7mfskUf2wje9j/x4d/Cp8neyv/YDwg/XGB8v8xFy63n1tEMFP0gKCIRfCvE/CnRpgb
oWRTT5a5Ujzvr4GTyD0ZY1R8yQuzvqaZyrOynCRIrbT92Dbt7Q6XUJe8KRVE49Mfq1AKltVx
7XPWcxWgmJkBiuXk5o7RIBg8ugcbAtK8jfVTSajEmdD1pxKFmvJaRyvdJGI1W1CzXBTIDpEU
wYLxyKc4EQA+Pq0rCWXm0yWbm3QHZ8mj5fY4e8K3whc7Dc9mssB7FmLktHLjLplhkb30QlgL
bIhJVCv1Gwnvy6Fii9Jp7H0aQfdBf4ezAZE5Pa+rPxny8RcePcv2xsDvKfnDIGgfM87NDoGa
blRH3Kd7WM/FSHfozU9cPOp4uigRZEIrMUgX5XvE4/bk8PXmk/zOBnQFHPecLba5WTBJ4mSw
yxh7zGnUo7/aZg5qeXUP8QXBFMQAOvM2EllZ6Kt9QXYaUGsBVTD4QrtfEMvU0/SkIerc2wdd
okdJ4yHvnGbeE1RtgUgO8n3L+B8UN5K1o4FX9kmNhgS3eIqxM4I2EDmNndD5pc4WCsZc76a0
DEOPJVz7NLo53VPNqdC8ICVf1CumzFuKfVPYQHPv03A0y1sEQYmmq/VjU0psQdkrgVNQKQAP
FX7ZN7QHIzrgDqqYaq/aqbzZ38G2Wylu3KYhDXZaJ3OmflEFqJsOPqnqSvz0fM2m6Pbysqu6
yxTFdaYEM5Wl/zcyr0ti+CHboKR1tdyyV2Rq+0Uo8abH7DNj2xCYn/GjxrQhG3h0Orxj/p6w
p1rmPU4F/66jD1H+NnX3ijg83i/32Ovbej7/FuDKHoG4Psl3pYeIhEQ0r0Sz85+HEeRDNeYw
dKMrZi63XsnS7Pit1nHZbmEdAyyWptvkYRts0HSGrHCAb4n+N4K5gk8hRvFZtax2H9/vbP46
hBYqB7pQ4Ep+YAo61iVTD9TIRExljoIn27AaUp7GuWP0QWkDUog/gsqG/7ubUYJzazeePF3I
hIo/+vs23OtEQr/a04ufWeJYc+bvm7RWI/r3bdu9tW+Sbcs68EaSjzWnRJtyKLWmRppOaQ==


/
--------------------------------------------------------
--  DDL for Type JOB_DEFINITION_ARRAY
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JOB_DEFINITION_ARRAY" AS TABLE OF JOB_DEFINITION;

/
-- Unable to render TYPE DDL for object SYS.JSON with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type JSON_ARRAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_ARRAY_T" FORCE AUTHID CURRENT_USER
                       UNDER JSON_Element_T(
   dummy NUMBER,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn VARCHAR2)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn JDOM_T)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn CLOB)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn BLOB)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn JSON)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn BLOB,
                        format IN VARCHAR2) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, e JSON_ELEMENT_T)
                        RETURN SELF AS RESULT,

   -- override the 'parse' functions to directly RETURN Json_Array_T
   STATIC      FUNCTION  parse(jsn VARCHAR2 character set any_cs)
                         RETURN Json_Array_T,
   STATIC      FUNCTION  parse(jsn CLOB) RETURN Json_Array_T,
   STATIC      FUNCTION  parse(jsn BLOB) RETURN Json_Array_T,
   STATIC      FUNCTION  parse(jsn BLOB,format IN VARCHAR2) RETURN Json_Array_T,
   STATIC      FUNCTION  load(jsn JSON) RETURN Json_Array_T,

   MEMBER      FUNCTION  clone(self IN JSON_ARRAY_T) RETURN JSON_ARRAY_T,

   MEMBER      FUNCTION  get(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN JSON_Element_T,
   MEMBER      FUNCTION  get_String(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN VARCHAR2,
   MEMBER      FUNCTION  get_NString(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN NVARCHAR2,
   MEMBER      FUNCTION  get_Raw(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN RAW,
   MEMBER      FUNCTION  get_Number(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN NUMBER,
   MEMBER      FUNCTION  get_Double(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN BINARY_DOUBLE,
   MEMBER      FUNCTION  get_Float(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN BINARY_FLOAT,
   MEMBER      FUNCTION  get_Boolean(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN BOOLEAN,
   MEMBER      FUNCTION  get_Date(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN DATE,
   MEMBER      FUNCTION  get_Timestamp(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN TIMESTAMP,
   MEMBER      FUNCTION  get_TimestampTZ(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN TIMESTAMP WITH TIME ZONE,

   MEMBER      FUNCTION  get_Clob(self IN JSON_ARRAY_T, pos NUMBER) RETURN CLOB,
   MEMBER      PROCEDURE get_Clob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                                  c IN OUT NOCOPY CLOB),
   MEMBER      FUNCTION  get_Blob(self IN JSON_ARRAY_T, pos NUMBER) RETURN BLOB,
   MEMBER      PROCEDURE get_Blob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                                  b IN OUT NOCOPY BLOB),
   MEMBER      FUNCTION  get_NClob(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN NCLOB,
   MEMBER      PROCEDURE get_NClob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                                   n IN OUT NOCOPY NCLOB),
   MEMBER      FUNCTION  get_Json(self IN JSON_ARRAY_T, pos NUMBER) RETURN JSON,
   MEMBER      PROCEDURE get_Json(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                                  j IN OUT NOCOPY JSON),

 -- append at the end of array (no position needed)
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                                val VARCHAR2 character set any_cs),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val NUMBER),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val BOOLEAN),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val DATE),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val TIMESTAMP),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                                val BINARY_FLOAT),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                                val BINARY_DOUBLE),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                                val TIMESTAMP WITH TIME ZONE),
   MEMBER      PROCEDURE append(val CLOB),
   MEMBER      PROCEDURE append(val BLOB),
   MEMBER      PROCEDURE append(val JSON),
   MEMBER      PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                                val JSON_Element_T),

   MEMBER      PROCEDURE append_Null(self IN OUT NOCOPY JSON_ARRAY_T),
   MEMBER      PROCEDURE append_NCLOB(self IN OUT NOCOPY JSON_ARRAY_T,
                                      val NCLOB),
   MEMBER      PROCEDURE append_Raw(self IN OUT NOCOPY JSON_ARRAY_T,
                                    val RAW),

   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val VARCHAR2 character set any_cs,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val NUMBER, overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val BOOLEAN, overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val DATE, overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val TIMESTAMP, overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val BINARY_FLOAT,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val TIMESTAMP WITH TIME ZONE,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             val BINARY_DOUBLE,
                             overwrite BOOLEAN DEFAULT FALSE),

   -- ### Why don't these have "self' as a first argument?
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val CLOB,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val BLOB,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val JSON,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val JSON_Element_T,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put_Null(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put_Raw(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val RAW,
                             overwrite BOOLEAN DEFAULT FALSE),
   MEMBER      PROCEDURE put_NCLOB(self IN OUT NOCOPY JSON_ARRAY_T,
                             pos NUMBER, val NCLOB,
                             overwrite BOOLEAN DEFAULT FALSE),

   MEMBER      PROCEDURE remove(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER),
   MEMBER      FUNCTION  get_Type(self IN JSON_ARRAY_T, pos NUMBER)
                         RETURN VARCHAR2
) FINAL
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JSON_ARRAY_T" AS

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T)
                                       RETURN SELF AS RESULT AS
   BEGIN
     self.dom :=  jdom_t.create_Arr;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn JDOM_T)
                        RETURN SELF AS RESULT AS
    inv_type exception;
    pragma exception_init(inv_type, -40587);
   BEGIN
     IF (jsn.is_Array) THEN
       self.dom := jsn;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn VARCHAR2)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
      inv_type exception;
      pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Array) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn CLOB)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
      inv_type exception;
      pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Array) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn BLOB)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Array) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn JSON)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.load(jsn);
     IF (dom.is_Array) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T, jsn BLOB,
                        format IN VARCHAR2) RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn, format);
     IF (dom.is_Array) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Array_T(self IN OUT JSON_ARRAY_T,
                                     e Json_Element_T) RETURN SELF AS RESULT AS
     inv_type exception;
     pragma exception_init(inv_type, -40587);
  BEGIN
     IF (e.dom.is_Array) THEN
       self.dom := e.dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   STATIC FUNCTION parse(jsn VARCHAR2 character set any_cs)
                   RETURN Json_Array_T AS
     dom JDOM_T;
     obj JSON_Array_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parseN(jsn);
     IF (dom.is_Array) THEN
        obj := JSON_Array_T(dom);
        RETURN obj;
     ELSE
        RAISE inv_type;
        --RETURN NULL;
     END IF;
   END;

   STATIC FUNCTION parse(jsn CLOB) RETURN Json_Array_T AS
     dom JDOM_T;
     obj JSON_Array_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
     ELSE
        RAISE inv_type;
        --RETURN NULL;
     END IF;
   END;

   STATIC FUNCTION parse(jsn BLOB) RETURN Json_Array_T AS
     dom JDOM_T;
     obj JSON_Array_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
     ELSE
        RAISE inv_type;
        --RETURN NULL;
     END IF;
   END;

   STATIC FUNCTION parse(jsn BLOB, format IN VARCHAR2) RETURN Json_Array_T AS
     dom JDOM_T;
     obj JSON_Array_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom := jdom_t.parse(jsn, format);
     IF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
     ELSE
        RAISE inv_type;
        --RETURN NULL;
     END IF;
   END;

   STATIC FUNCTION load(jsn JSON) RETURN Json_Array_T AS
     dom JDOM_T;
     obj JSON_Array_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.load(jsn);
     IF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
     ELSE
        RAISE inv_type;
        --RETURN NULL;
     END IF;
   END;

   MEMBER FUNCTION clone(self IN JSON_ARRAY_T) RETURN JSON_ARRAY_T AS
     arr JSON_Array_T;
   BEGIN
     RETURN JSON_Array_T(dom.clone);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                           val VARCHAR2 character set any_cs) AS
     hack boolean;
   BEGIN
     hack := dom.append_NString(val);
   END;


   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val NUMBER) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val BOOLEAN) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val DATE) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T, val TIMESTAMP) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                           val TIMESTAMP WITH TIME ZONE) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                           val BINARY_FLOAT) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                           val BINARY_DOUBLE) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(val CLOB) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(val BLOB) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(val JSON) AS
     hack boolean;
   BEGIN
     hack := dom.append(val);
   END;

   MEMBER PROCEDURE append(self IN OUT NOCOPY JSON_ARRAY_T,
                           val JSON_Element_T) AS
     hack boolean;
   BEGIN
     hack := dom.append(val.dom);
   END;

   MEMBER PROCEDURE append_Null(self IN OUT NOCOPY JSON_ARRAY_T) AS
     hack boolean;
   BEGIN
     hack := dom.append_Null;
   END;

   MEMBER PROCEDURE append_NCLOB(self IN OUT NOCOPY JSON_ARRAY_T,
                                 val NCLOB) AS
     hack boolean;
   BEGIN
     hack := dom.append_NCLOB(val);
   END;

   MEMBER PROCEDURE append_Raw(self IN OUT NOCOPY JSON_ARRAY_T,
                               val RAW) AS
     hack boolean;
   BEGIN
     hack := dom.append_Raw(val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val VARCHAR2 character set any_cs,
                        overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put_NString(pos, val, overwrite);
   END;


   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val NUMBER, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val BOOLEAN, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val DATE, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val TIMESTAMP, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val TIMESTAMP WITH TIME ZONE,
                        overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val BINARY_FLOAT, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val BINARY_DOUBLE, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER, val CLOB,
                        overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER, val BLOB,
                        overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER, val JSON,
                        overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                        val JSON_Element_T, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put(pos, val.dom, overwrite);
   END;

   MEMBER PROCEDURE put_Null(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put_Null(pos, overwrite);
   END;

   MEMBER PROCEDURE put_Raw(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                            val RAW, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put_Raw(pos, val, overwrite);
   END;

   MEMBER PROCEDURE put_NCLOB(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                              val NCLOB, overwrite BOOLEAN DEFAULT FALSE) AS
     hack boolean;
   BEGIN
     hack := dom.put_NCLOB(pos, val, overwrite);
   END;

   MEMBER FUNCTION get_Type(self IN JSON_ARRAY_T, pos NUMBER) RETURN VARCHAR2 AS
   BEGIN
     RETURN dom.get_Type(pos);
   END;

   MEMBER FUNCTION get(self IN JSON_ARRAY_T, pos NUMBER)
                       RETURN JSON_Element_T AS
     typ  VARCHAR2(10);
   BEGIN
     typ := get_Type(pos);
     IF (typ IS NULL) THEN
       RETURN NULL;
     ELSIF (typ = 'OBJECT') THEN
       RETURN JSON_Object_T(dom.get(pos));
     ELSIF (typ = 'ARRAY') THEN
       RETURN JSON_Array_T(dom.get(pos));
     ELSIF (typ = 'SCALAR') THEN
       RETURN JSON_Scalar_T(dom.get(pos));
     ELSE
       RETURN NULL;
     END IF;
   END;

   MEMBER FUNCTION get_String(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN VARCHAR2 AS
   BEGIN
     RETURN dom.get_String(pos);
   END;

   MEMBER FUNCTION get_NString(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN NVARCHAR2 AS
   BEGIN
     RETURN dom.get_NString(pos);
   END;

   MEMBER FUNCTION get_Raw(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN RAW AS
   BEGIN
     RETURN dom.get_Raw(pos);
   END;

   MEMBER FUNCTION get_Number(self IN JSON_ARRAY_T, pos NUMBER)
            RETURN NUMBER AS
   BEGIN
     RETURN dom.get_Number(pos);
   END;

   MEMBER FUNCTION get_Double(self IN JSON_ARRAY_T, pos NUMBER)
            RETURN BINARY_DOUBLE AS
   BEGIN
     RETURN dom.get_Double(pos);
   END;

   MEMBER FUNCTION get_Float(self IN JSON_ARRAY_T, pos NUMBER)
            RETURN BINARY_FLOAT AS
   BEGIN
     RETURN dom.get_Float(pos);
   END;

   MEMBER FUNCTION get_Boolean(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN BOOLEAN AS
   BEGIN
     RETURN dom.get_Boolean(pos);
   END;

   MEMBER FUNCTION get_Date(self IN JSON_ARRAY_T, pos NUMBER) RETURN DATE AS
   BEGIN
     RETURN dom.get_Date(pos);
   END;

   MEMBER FUNCTION get_Timestamp(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN TIMESTAMP AS
   BEGIN
     RETURN dom.get_Timestamp(pos);
   END;

   MEMBER FUNCTION get_TimestampTZ(self IN JSON_ARRAY_T, pos NUMBER)
                   RETURN TIMESTAMP WITH TIME ZONE AS
   BEGIN
     RETURN dom.get_TimestampTZ(pos);
   END;

   MEMBER FUNCTION get_Clob(self IN JSON_ARRAY_T, pos NUMBER) RETURN CLOB AS
   BEGIN
     RETURN dom.get_Clob(pos, NULL);
   END;

   MEMBER PROCEDURE get_Clob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             c IN OUT NOCOPY CLOB) AS
    inp_null exception;
    pragma exception_init(inp_null, -64403);
   BEGIN
      IF (c IS NOT NULL) THEN
          c := dom.get_Clob(pos, c);
      ELSE
          raise inp_null;
      END IF;
   END;

   MEMBER FUNCTION get_NClob(self IN JSON_ARRAY_T, pos NUMBER) RETURN NCLOB AS
   BEGIN
     RETURN dom.get_NClob(pos, NULL);
   END;

   MEMBER PROCEDURE get_NClob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                              n IN OUT NOCOPY NCLOB) AS
    inp_null exception;
    pragma exception_init(inp_null, -64403);
   BEGIN
      IF (n IS NOT NULL) THEN
          n := dom.get_Clob(pos, n);
      ELSE
          raise inp_null;
      END IF;
   END;

   MEMBER FUNCTION get_Blob(self IN JSON_ARRAY_T, pos NUMBER) RETURN BLOB AS
   BEGIN
     RETURN dom.get_Blob(pos, NULL);
   END;

   MEMBER PROCEDURE get_Blob(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                            b IN OUT NOCOPY BLOB) AS
   BEGIN
     b := dom.get_Blob(pos, b);
   END;

   MEMBER FUNCTION get_Json(self IN JSON_ARRAY_T, pos NUMBER) RETURN JSON AS
   BEGIN
     RETURN dom.get_Json(pos);
   END;

   MEMBER PROCEDURE get_Json(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER,
                             j IN OUT NOCOPY JSON) AS
   BEGIN
     j := dom.get_Json(pos);
   END;

   MEMBER PROCEDURE remove(self IN OUT NOCOPY JSON_ARRAY_T, pos NUMBER) AS
     hack boolean;
   BEGIN
     hack := dom.remove(pos);
   END;
END;

/
--------------------------------------------------------
--  DDL for Type JSONDGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSONDGIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT JsonDgImp, outopn IN RAW,
                                          inpopn IN RAW, format IN NUMBER,
                                          pretty IN NUMBER)
    return pls_integer
    is language c
    name "JsonDgAggInitialize"
    library json_lib
    with context
    parameters (
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      format OCINumber,
      format INDICATOR sb4,
      pretty OCINumber,
      pretty INDICATOR sb4,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY JsonDgImp,
                                       value IN AnyData) return pls_integer
    is language c
    name "JsonDgAggIterate"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY JsonDgImp,
                                         returnValue OUT CLOB,
                                         flags IN number)
                  return pls_integer
    is language c
    name "JsonDgAggTerminate"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY JsonDgImp,
                                     valueB IN JsonDgImp) return pls_integer
    is language c
    name "JsonDgAggMerge"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY JsonDgImp)
                  return pls_integer
    is language c
    name "JsonDgAggWrap"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type JSON_ELEMENT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_ELEMENT_T" FORCE AUTHID CURRENT_USER AS OBJECT(
   dom JDOM_T,
   STATIC FUNCTION  parse(jsn VARCHAR2 character set any_cs)
                    RETURN JSON_Element_T,
   STATIC FUNCTION  parse(jsn CLOB) RETURN JSON_Element_T,
   STATIC FUNCTION  parse(jsn BLOB) RETURN JSON_Element_T,
   STATIC FUNCTION  parse(jsn BLOB, format IN VARCHAR2) RETURN JSON_Element_T,

   STATIC FUNCTION  load(jsn JSON) RETURN JSON_Element_T,

   MEMBER FUNCTION  stringify(self IN JSON_ELEMENT_T)    RETURN VARCHAR2,
   MEMBER FUNCTION  to_String(self IN JSON_ELEMENT_T)    RETURN VARCHAR2,
   MEMBER FUNCTION  to_Boolean(self IN JSON_ELEMENT_T)   RETURN BOOLEAN,
   MEMBER FUNCTION  to_Number(self IN JSON_ELEMENT_T)    RETURN NUMBER,
   MEMBER FUNCTION  to_Date (self IN JSON_ELEMENT_T)     RETURN DATE,
   MEMBER FUNCTION  to_Timestamp(self IN JSON_ELEMENT_T) RETURN TIMESTAMP,
   MEMBER FUNCTION  to_Clob(self IN JSON_ELEMENT_T)      RETURN CLOB,
   MEMBER FUNCTION  to_Blob(self IN JSON_ELEMENT_T)      RETURN BLOB,
   MEMBER FUNCTION  to_Blob(self IN JSON_ELEMENT_T,
                            format IN VARCHAR2)          RETURN BLOB,
   MEMBER FUNCTION  to_NClob(self IN JSON_ELEMENT_T)     RETURN NCLOB,
   MEMBER FUNCTION  to_Json(self IN JSON_ELEMENT_T)      RETURN JSON,

   MEMBER PROCEDURE to_Clob(self IN OUT NOCOPY JSON_ELEMENT_T,
                            c IN OUT NOCOPY CLOB),
   MEMBER PROCEDURE to_Blob(self IN OUT NOCOPY JSON_ELEMENT_T,
                            b IN OUT NOCOPY BLOB),
   MEMBER PROCEDURE to_Blob(self IN OUT NOCOPY JSON_ELEMENT_T,
                            b IN OUT NOCOPY BLOB,
                            format IN VARCHAR2),
   MEMBER PROCEDURE to_NClob(self IN OUT NOCOPY JSON_ELEMENT_T,
                             n IN OUT NOCOPY NCLOB),
   MEMBER PROCEDURE to_Json(self IN OUT NOCOPY JSON_ELEMENT_T,
                            j OUT NOCOPY JSON),

   MEMBER FUNCTION  is_Object(self IN JSON_ELEMENT_T)    RETURN BOOLEAN,
   MEMBER FUNCTION  is_Array(self IN JSON_ELEMENT_T)     RETURN BOOLEAN,
   MEMBER FUNCTION  is_Scalar(self IN JSON_ELEMENT_T)    RETURN BOOLEAN,
   MEMBER FUNCTION  is_String(self IN JSON_ELEMENT_T)    RETURN BOOLEAN,
   MEMBER FUNCTION  is_Number(self IN JSON_ELEMENT_T,
                              typ IN VARCHAR2 default NULL) return BOOLEAN,
   MEMBER FUNCTION  is_Boolean(self IN JSON_ELEMENT_T)   RETURN BOOLEAN,
   MEMBER FUNCTION  is_True(self IN JSON_ELEMENT_T)      RETURN BOOLEAN,
   MEMBER FUNCTION  is_False(self IN JSON_ELEMENT_T)     RETURN BOOLEAN,
   MEMBER FUNCTION  is_Null(self IN JSON_ELEMENT_T)      RETURN BOOLEAN,
   MEMBER FUNCTION  is_Date(self IN JSON_ELEMENT_T)      RETURN BOOLEAN,
   MEMBER FUNCTION  is_Timestamp(self IN JSON_ELEMENT_T) RETURN BOOLEAN,
   MEMBER FUNCTION  is_Binary(self IN JSON_ELEMENT_T)    RETURN BOOLEAN,

   MEMBER FUNCTION  get_Size(self IN JSON_ELEMENT_T)     RETURN NUMBER,
   MEMBER PROCEDURE on_Error(self IN OUT NOCOPY JSON_ELEMENT_T, val NUMBER),

   MEMBER PROCEDURE patch(self IN OUT NOCOPY JSON_ELEMENT_T, spec VARCHAR2),
   MEMBER PROCEDURE mergepatch(self IN OUT NOCOPY JSON_ELEMENT_T,
                               patch VARCHAR2),
   MEMBER PROCEDURE redact(self IN OUT NOCOPY JSON_ELEMENT_T, spec VARCHAR2),
   MEMBER PROCEDURE patch(self IN OUT NOCOPY JSON_ELEMENT_T,
                          spec JSON_Element_T),
   MEMBER PROCEDURE mergepatch(self IN OUT NOCOPY JSON_ELEMENT_T,
                          patch JSON_Element_T),
   MEMBER PROCEDURE redact(self IN OUT NOCOPY JSON_ELEMENT_T,
                           spec JSON_Element_T)
) NOT FINAL NOT INSTANTIABLE NOT PERSISTABLE
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JSON_ELEMENT_T" AS
  STATIC FUNCTION parse(jsn VARCHAR2 character set any_cs)
                  RETURN JSON_Element_T AS
    dom JDOM_T;
    inv_type exception;
    pragma exception_init(inv_type, -40587);
  BEGIN
    dom :=  jdom_t.parseN(jsn);
    IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
    ELSIF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
    ELSE
        raise inv_type;
    END IF;
  END;

  STATIC FUNCTION parse(jsn CLOB) RETURN JSON_Element_T AS
    dom JDOM_T;
    inv_type exception;
    pragma exception_init(inv_type, -40587);
  BEGIN
    dom :=  jdom_t.parse(jsn);
    IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
    ELSIF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
    ELSE
        raise inv_type;
    END IF;
  END;

  STATIC FUNCTION parse(jsn BLOB) RETURN JSON_Element_T AS
    dom JDOM_T;
    inv_type exception;
    pragma exception_init(inv_type, -40587);
  BEGIN
    dom :=  jdom_t.parse(jsn);
    IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
    ELSIF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
    ELSE
        raise inv_type;
    END IF;
  END;

  STATIC FUNCTION parse(jsn BLOB, format IN VARCHAR2) RETURN JSON_Element_T AS
    dom JDOM_T;
    inv_type exception;
    pragma exception_init(inv_type, -40587);
  BEGIN
    dom :=  jdom_t.parse(jsn, format);
    IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
    ELSIF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
    ELSE
        raise inv_type;
    END IF;
  END;

  STATIC FUNCTION load(jsn JSON) RETURN JSON_Element_T AS
    dom JDOM_T;
    inv_type exception;
    pragma exception_init(inv_type, -40587);
  BEGIN
    dom :=  jdom_t.load(jsn);
    IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
    ELSIF (dom.is_Array) THEN
        RETURN JSON_Array_T(dom);
    ELSIF (dom.is_Scalar) THEN
        RETURN JSON_Scalar_T(dom);
    ELSE
        raise inv_type;
    END IF;
  END;

  MEMBER FUNCTION stringify(self IN JSON_ELEMENT_T) RETURN VARCHAR2 AS
  BEGIN
    RETURN dom.stringify;
  END;

  MEMBER FUNCTION to_String(self IN JSON_ELEMENT_T) RETURN VARCHAR2 AS
  BEGIN
    RETURN dom.to_String;
  END;

  MEMBER FUNCTION to_Clob(self IN JSON_ELEMENT_T) RETURN CLOB AS
  BEGIN
    RETURN dom.to_Clob(null);
  END;

  MEMBER PROCEDURE to_Clob(self IN OUT NOCOPY JSON_ELEMENT_T,
                           c IN OUT NOCOPY CLOB) AS
   inp_null exception;
   pragma exception_init(inp_null, -64403);
  BEGIN
     IF (c IS NOT NULL) THEN
       c := dom.to_Clob(c);
     ELSE
       raise inp_null;
     END IF;
  END;

  MEMBER FUNCTION to_Blob(self IN JSON_ELEMENT_T) RETURN BLOB AS
  BEGIN
    RETURN dom.to_Blob(null);
  END;

  MEMBER FUNCTION to_Blob(self IN JSON_ELEMENT_T,
                          format IN VARCHAR2) RETURN BLOB AS
  BEGIN
    RETURN dom.to_Blob(null, format);
  END;

  MEMBER PROCEDURE to_Blob(self IN OUT NOCOPY JSON_ELEMENT_T,
                           b IN OUT NOCOPY BLOB) AS
  BEGIN
    b := dom.to_Blob(b);
  END;

  MEMBER PROCEDURE to_Blob(self IN OUT NOCOPY JSON_ELEMENT_T,
                          b IN OUT NOCOPY BLOB,
                          format IN VARCHAR2) AS
  BEGIN
    b := dom.to_Blob(b, format);
  END;

  MEMBER FUNCTION to_NClob(self IN JSON_ELEMENT_T) RETURN NCLOB AS
  BEGIN
    RETURN dom.to_NClob(null);
  END;

  MEMBER PROCEDURE to_NClob(self IN OUT NOCOPY JSON_ELEMENT_T,
                            n IN OUT NOCOPY NCLOB) AS
   inp_null exception;
   pragma exception_init(inp_null, -64403);
  BEGIN
     IF (n IS NOT NULL) THEN
       n := dom.to_NClob(n);
     ELSE
       raise inp_null;
     END IF;
  END;

  MEMBER FUNCTION to_Json(self IN JSON_ELEMENT_T) RETURN JSON AS
  BEGIN
    RETURN dom.to_Json;
  END;

  MEMBER PROCEDURE to_Json(self IN OUT NOCOPY JSON_ELEMENT_T,
                           j OUT NOCOPY JSON) AS
  BEGIN
    j := dom.to_Json;
  END;

  MEMBER FUNCTION to_Boolean(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.to_Boolean;
  END;

  MEMBER FUNCTION to_Number(self IN JSON_ELEMENT_T) RETURN NUMBER AS
  BEGIN
    RETURN dom.to_Number;
  END;

  MEMBER FUNCTION to_Date(self IN JSON_ELEMENT_T) RETURN DATE AS
  BEGIN
    RETURN dom.to_Date;
  END;

  MEMBER FUNCTION to_Timestamp(self IN JSON_ELEMENT_T) RETURN TIMESTAMP AS
  BEGIN
    RETURN dom.to_Timestamp;
  END;

  MEMBER FUNCTION is_Object(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Object;
  END;

  MEMBER FUNCTION is_Array(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Array;
  END;

  MEMBER FUNCTION is_Scalar(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Scalar;
  END;

  MEMBER FUNCTION is_String(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_String;
  END;

  MEMBER FUNCTION is_Number(self IN JSON_ELEMENT_T,
                            typ VARCHAR2 default NULL) RETURN BOOLEAN AS
  BEGIN
    if (typ is null) then
      RETURN dom.is_Number;
    end if;
    RETURN dom.is_Number(typ);
  END;

  MEMBER FUNCTION is_Boolean(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Boolean;
  END;

  MEMBER FUNCTION is_True(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_True;
  END;

  MEMBER FUNCTION is_False(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_False;
  END;

  MEMBER FUNCTION is_Null(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Null;
  END;

  MEMBER FUNCTION is_Date(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Date;
  END;

  MEMBER FUNCTION is_Timestamp(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Timestamp;
  END;

  MEMBER FUNCTION is_Binary(self IN JSON_ELEMENT_T) RETURN BOOLEAN AS
  BEGIN
    RETURN dom.is_Binary;
  END;

  MEMBER FUNCTION get_Size(self IN JSON_ELEMENT_T) RETURN NUMBER AS
  BEGIN
    RETURN dom.get_Size;
  END;

  MEMBER PROCEDURE on_Error(self IN OUT NOCOPY JSON_ELEMENT_T, val NUMBER) AS
    hack boolean;
  BEGIN
    hack := dom.on_Error(val);
  END;

  MEMBER PROCEDURE patch(self IN OUT NOCOPY JSON_ELEMENT_T, spec VARCHAR2) AS
    hack boolean;
  BEGIN
    hack := dom.patch(spec);
  END;

  MEMBER PROCEDURE mergepatch(self IN OUT NOCOPY JSON_ELEMENT_T,
                              patch VARCHAR2) AS
    hack boolean;
  BEGIN
    hack := dom.mergepatch(patch);
  END;

  MEMBER PROCEDURE redact(self IN OUT NOCOPY JSON_ELEMENT_T, spec VARCHAR2) AS
    hack boolean;
  BEGIN
    hack := dom.redact(spec);
  END;

  MEMBER PROCEDURE patch(self IN OUT NOCOPY JSON_ELEMENT_T,
                         spec JSON_Element_T) AS
    hack boolean;
  BEGIN
    hack := dom.patch(spec.dom);
  END;

  MEMBER PROCEDURE mergepatch(self IN OUT NOCOPY JSON_ELEMENT_T,
                         patch JSON_Element_T) AS
    hack boolean;
  BEGIN
    hack := dom.mergepatch(patch.dom);
  END;

  MEMBER PROCEDURE redact(self IN OUT NOCOPY JSON_ELEMENT_T,
                          spec JSON_Element_T) AS
    hack boolean;
  BEGIN
    hack := dom.redact(spec.dom);
  END;

END;

/
--------------------------------------------------------
--  DDL for Type JSONHDGIMP
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSONHDGIMP" 
   authid current_user as object
(
  key RAW(8),

  static function ODCIAggregateInitialize(sctx OUT JsonHDgImp, outopn IN RAW,
                                          inpopn IN RAW ) return pls_integer
    is language c
    name "JsonDgAggHierInitialize"
    library json_lib
    with context
    parameters (
      context,
      sctx, sctx INDICATOR STRUCT, sctx DURATION OCIDuration,
      outopn OCIRaw,
      inpopn OCIRaw,
      return INT
    ),

  member function ODCIAggregateIterate(self IN OUT NOCOPY JsonHDgImp,
                                       value IN AnyData) return pls_integer
    is language c
    name "JsonDgAggIterate"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      value, value INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateTerminate(self IN OUT NOCOPY JsonHDgImp,
                                         returnValue OUT CLOB,
                                         flags IN number)
                  return pls_integer
    is language c
    name "JsonDgAggHierTerminate"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT,
      returnValue, returnValue INDICATOR sb2, returnValue DURATION OCIDuration,
      flags, flags INDICATOR sb2,
      return INT
    ),

  member function ODCIAggregateMerge(self IN OUT NOCOPY JsonHDgImp,
                                     valueB IN JsonHDgImp) return pls_integer
    is language c
    name "JsonDgAggMerge"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      valueB, valueB INDICATOR STRUCT,
      return INT
    ),

  member function ODCIAggregateWrapContext(self IN OUT NOCOPY JsonHDgImp)
                  return pls_integer
    is language c
    name "JsonDgAggWrap"
    library json_lib
    with context
    parameters (
      context,
      self, self INDICATOR STRUCT, self DURATION OCIDuration,
      return INT
    )
);

/
--------------------------------------------------------
--  DDL for Type JSON_KEY_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_KEY_LIST" FORCE
       AS VARRAY(32767) OF (VARCHAR2(4000)) not persistable;

/
--------------------------------------------------------
--  DDL for Type JSON_NKEY_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_NKEY_LIST" FORCE
       AS VARRAY(32767) OF (NVARCHAR2(2000)) not persistable;

/
--------------------------------------------------------
--  DDL for Type JSON_OBJECT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_OBJECT_T" FORCE AUTHID CURRENT_USER
                                                      UNDER JSON_Element_T(
   dummy NUMBER,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn JDOM_T)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn VARCHAR2)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn CLOB)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn BLOB)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn JSON)
                        RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn BLOB,
                        format IN VARCHAR2) RETURN SELF AS RESULT,
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T,
                        e JSON_ELEMENT_T) RETURN SELF AS RESULT,

   -- override the 'parse' functions to directly RETURN Json_Object_T
   STATIC      FUNCTION  parse(jsn VARCHAR2 character set any_cs)
                         RETURN Json_Object_T,
   STATIC      FUNCTION  parse(jsn CLOB) RETURN Json_Object_T,
   STATIC      FUNCTION  parse(jsn BLOB) RETURN Json_Object_T,
   STATIC      FUNCTION  parse(jsn BLOB, format IN VARCHAR2)
                         RETURN Json_Object_T,
   STATIC      FUNCTION  load(jsn JSON) RETURN Json_Object_T,
   MEMBER      FUNCTION  clone RETURN JSON_OBJECT_T,

   MEMBER      FUNCTION  get(self IN JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs)
                         RETURN JSON_Element_T,
   MEMBER      FUNCTION  get_Object(self IN JSON_OBJECT_T,
                                    key VARCHAR2 character set any_cs)
                         RETURN JSON_OBJECT_T,
   MEMBER      FUNCTION  get_Array(self IN JSON_OBJECT_T,
                                   key VARCHAR2 character set any_cs)
                         RETURN JSON_ARRAY_T,
   MEMBER      FUNCTION  get_String(self IN JSON_OBJECT_T,
                                    key VARCHAR2 character set any_cs)
                         RETURN VARCHAR2,
   MEMBER      FUNCTION  get_NString(self IN JSON_OBJECT_T,
                                     key VARCHAR2 character set any_cs)
                         RETURN NVARCHAR2,
   MEMBER      FUNCTION  get_Raw(self IN JSON_OBJECT_T,
                                 key VARCHAR2 character set any_cs)
                         RETURN RAW,
   MEMBER      FUNCTION  get_Number(self IN JSON_OBJECT_T,
                                    key VARCHAR2 character set any_cs)
                         RETURN NUMBER,
   MEMBER      FUNCTION  get_Double(self IN JSON_OBJECT_T,
                                    key VARCHAR2 character set any_cs)
                         RETURN BINARY_DOUBLE,
   MEMBER      FUNCTION  get_Float(self IN JSON_OBJECT_T,
                                   key VARCHAR2 character set any_cs)
                         RETURN BINARY_FLOAT,
   MEMBER      FUNCTION  get_Boolean(self IN JSON_OBJECT_T,
                                     key VARCHAR2 character set any_cs)
                         RETURN BOOLEAN,
   MEMBER      FUNCTION  get_Date(self IN JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs)
                         RETURN DATE,
   MEMBER      FUNCTION  get_Timestamp(self IN JSON_OBJECT_T,
                                       key VARCHAR2 character set any_cs)
                         RETURN TIMESTAMP,
   MEMBER      FUNCTION  get_TimestampTZ(self IN JSON_OBJECT_T,
                                         key VARCHAR2 character set any_cs)
                         RETURN TIMESTAMP WITH TIME ZONE,
   MEMBER      FUNCTION  get_Clob(self IN JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs)
                         RETURN CLOB,
   MEMBER      PROCEDURE get_Clob(self IN OUT NOCOPY JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs,
                                  c IN OUT NOCOPY CLOB),
   MEMBER      FUNCTION  get_Blob(self IN JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs)
                         RETURN BLOB,
   MEMBER      PROCEDURE get_Blob(self IN OUT NOCOPY JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs,
                                  b IN OUT NOCOPY BLOB),
   MEMBER      FUNCTION  get_NClob(self IN JSON_OBJECT_T,
                                   key VARCHAR2 character set any_cs)
                         RETURN NCLOB,
   MEMBER      PROCEDURE get_NClob(self IN OUT NOCOPY JSON_OBJECT_T,
                                   key VARCHAR2 character set any_cs,
                                   n IN OUT NOCOPY NCLOB),
   MEMBER      FUNCTION  get_Json(self IN JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs)
                                  RETURN JSON,
   MEMBER      PROCEDURE get_Json(self IN OUT NOCOPY JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs,
                                  j OUT NOCOPY JSON),

   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val VARCHAR2 character set any_cs),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val NUMBER),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val BOOLEAN),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val DATE),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val TIMESTAMP),
   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val TIMESTAMP WITH TIME ZONE),

   -- ### This seems to be a PL/SQL bug. If these are declared using
   -- ### put() overloads, they are confused with NUMBER and it
   -- ### won't bind properly, you get a compilation error. But
   -- ### the array put(pos,X) methods don't have a similar problem?
   MEMBER      PROCEDURE put_Float(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val BINARY_FLOAT),
   MEMBER      PROCEDURE put_Double(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val BINARY_DOUBLE),

   -- ### Why don't these have "self' as a first argument?
   MEMBER      PROCEDURE put(key VARCHAR2 character set any_cs, val CLOB),
   MEMBER      PROCEDURE put(key VARCHAR2 character set any_cs, val BLOB),
   MEMBER      PROCEDURE put(key VARCHAR2 character set any_cs, val JSON),

   MEMBER      PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             val JSON_Element_T),
   MEMBER      PROCEDURE put_Null(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs),
   MEMBER      PROCEDURE put_Raw(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs, val RAW),
   MEMBER      PROCEDURE put_NCLOB(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs, val NCLOB),

   MEMBER      FUNCTION  has(self IN JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs)
                         RETURN BOOLEAN,
   MEMBER      PROCEDURE remove(self IN OUT NOCOPY JSON_OBJECT_T,
                                key VARCHAR2 character set any_cs),
   MEMBER      FUNCTION  get_Type(self IN JSON_OBJECT_T,
                                  key VARCHAR2 character set any_cs)
                         RETURN VARCHAR2,
   MEMBER      FUNCTION  get_Keys(self IN JSON_OBJECT_T) RETURN JSON_KEY_LIST,
   MEMBER      FUNCTION  get_Keys_As_Nchar(self IN JSON_OBJECT_T)
                         RETURN JSON_NKEY_LIST,
   MEMBER      PROCEDURE rename_Key(self IN OUT NOCOPY JSON_OBJECT_T,
                                    keyOld VARCHAR2 character set any_cs,
                                    keyNew VARCHAR2 character set any_cs)
) FINAL
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JSON_OBJECT_T" AS
   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T)
                        RETURN SELF AS RESULT AS
   BEGIN
     self.dom :=  jdom_t.create_Obj;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn JDOM_T)
                        RETURN SELF AS RESULT AS
   inv_type exception;
    pragma exception_init(inv_type, -40587);
   BEGIN
     IF (jsn.is_Object) THEN
       self.dom := jsn;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn VARCHAR2)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Object) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn CLOB)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Object) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn BLOB)
                        RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Object) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn BLOB,
                        format IN VARCHAR2) RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn, format);
     IF (dom.is_Object) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

  CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T, jsn JSON)
                       RETURN SELF AS RESULT AS
   dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.load(jsn);
     IF (dom.is_Object) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

  CONSTRUCTOR FUNCTION JSON_Object_T(self IN OUT JSON_OBJECT_T,
                                     e Json_Element_T) RETURN SELF AS RESULT AS
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     IF (e.dom.is_Object) THEN
       self.dom := e.dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   STATIC FUNCTION parse(jsn VARCHAR2 character set any_cs)
                   RETURN Json_Object_T AS
     dom JDOM_T;
     obj JSON_Object_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parseN(jsn);
     IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
     ELSE
        RAISE inv_type;
     END IF;
   END;

   STATIC FUNCTION parse(jsn CLOB) RETURN Json_Object_T AS
     dom JDOM_T;
     obj JSON_Object_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
     ELSE
        RAISE inv_type;
     END IF;
   END;

   STATIC FUNCTION parse(jsn BLOB) RETURN Json_Object_T AS
     dom JDOM_T;
     obj JSON_Object_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn);
     IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
     ELSE
        RAISE inv_type;
     END IF;
   END;

   STATIC FUNCTION parse(jsn BLOB, format IN VARCHAR2) RETURN Json_Object_T AS
     dom JDOM_T;
     obj JSON_Object_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.parse(jsn, format);
     IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
     ELSE
        RAISE inv_type;
     END IF;
   END;

   STATIC FUNCTION load(jsn JSON) RETURN Json_Object_T AS
     dom JDOM_T;
     obj JSON_Object_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.load(jsn);
     IF (dom.is_Object) THEN
        RETURN JSON_Object_T(dom);
     ELSE
        RAISE inv_type;
     END IF;
   END;

   MEMBER FUNCTION clone RETURN JSON_OBJECT_T AS
     obj JSON_Object_T;
   BEGIN
     RETURN JSON_Object_T(dom.clone);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val VARCHAR2 character set any_cs) AS
     hack boolean;
   BEGIN
     hack := dom.put_NString(key, val);
   END;


   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val NUMBER) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, nval => val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val BOOLEAN) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, bval => val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val DATE) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, yval => val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val TIMESTAMP) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, tval => val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val TIMESTAMP WITH TIME ZONE) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, zval => val);
   END;

   MEMBER PROCEDURE put_Float(self IN OUT NOCOPY JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs,
                              val BINARY_FLOAT) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, fval => val);
   END;

   MEMBER PROCEDURE put_Double(self IN OUT NOCOPY JSON_OBJECT_T,
                               key VARCHAR2 character set any_cs,
                               val BINARY_DOUBLE) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key => key, dval => val);
   END;

   MEMBER PROCEDURE put(key VARCHAR2 character set any_cs, val CLOB) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key, val);
   END;

   MEMBER PROCEDURE put(key VARCHAR2 character set any_cs, val BLOB) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key, val);
   END;

   MEMBER PROCEDURE put(key VARCHAR2 character set any_cs, val JSON) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key, val);
   END;

   MEMBER PROCEDURE put(self IN OUT NOCOPY JSON_OBJECT_T,
                        key VARCHAR2 character set any_cs,
                        val JSON_Element_T) AS
     hack boolean;
   BEGIN
     hack := dom.putN(key, val.dom);
   END;

   MEMBER PROCEDURE put_Null(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs) AS
     hack boolean;
   BEGIN
     hack := dom.putN_Null(key);
   END;

   MEMBER PROCEDURE put_Raw(self IN OUT NOCOPY JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs, val RAW) AS
     hack boolean;
   BEGIN
     hack := dom.put_Raw(key, val);
   END;

   MEMBER PROCEDURE put_NCLOB(self IN OUT NOCOPY JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs,
                              val NCLOB) AS
     hack boolean;
   BEGIN
     hack := dom.put_NCLOB(key, val);
   END;

   MEMBER FUNCTION get(self IN JSON_OBJECT_T,
                       key VARCHAR2 character set any_cs)
                   RETURN JSON_Element_T AS
     typ  VARCHAR2(10);
   BEGIN
     typ := get_Type(key);
     IF (typ IS NULL) THEN
       RETURN NULL;
     ELSIF (typ = 'OBJECT') THEN
       RETURN JSON_Object_T(dom.getN(key));
     ELSIF (typ = 'ARRAY') THEN
       RETURN JSON_Array_T(dom.getN(key));
     ELSIF (typ = 'SCALAR') THEN
       return JSON_Scalar_T(dom.getN(key));
     ELSE
       RETURN NULL;
     END IF;
   END;

   MEMBER FUNCTION get_Object(self IN JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs)
                   RETURN JSON_Object_T AS
     obj JSON_Object_T;
     typ  VARCHAR2(10);
   BEGIN
     typ := get_Type(key);
     IF (typ IS NULL) THEN
       RETURN NULL;
     ELSIF (typ = 'OBJECT') THEN
       RETURN JSON_Object_T(dom.get(key));
     ELSE
       RETURN NULL;
     END IF;
   END;

   MEMBER FUNCTION get_Array(self IN JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs)
                   RETURN JSON_Array_T AS
     arr JSON_Array_T;
     typ  VARCHAR2(10);
   BEGIN
     typ := get_Type(key);
     IF (typ IS NULL) THEN
       RETURN NULL;
     ELSIF (typ = 'ARRAY') THEN
      return JSON_Array_T(dom.get(key));
     ELSE
       RETURN NULL;
     END IF;
   END;

   MEMBER FUNCTION get_String(self IN JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs)
                   RETURN VARCHAR2 AS
   BEGIN
      RETURN dom.getN_String(key);
   END;

   MEMBER FUNCTION get_NString(self IN JSON_OBJECT_T,
                               key VARCHAR2 character set any_cs)
                   RETURN NVARCHAR2 AS
   BEGIN
      RETURN dom.get_NString(key);
   END;

   MEMBER FUNCTION get_Raw(self IN JSON_OBJECT_T,
                           key VARCHAR2 character set any_cs) RETURN RAW AS
   BEGIN
      RETURN dom.getN_Raw(key);
   END;

   MEMBER FUNCTION get_Number(self IN JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs)
                   RETURN NUMBER AS
   BEGIN
      RETURN dom.getN_Number(key);
   END;

   MEMBER FUNCTION get_Double(self IN JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs)
                   RETURN BINARY_DOUBLE AS
   BEGIN
      RETURN dom.getN_Double(key);
   END;

   MEMBER FUNCTION get_Float(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs)
                   RETURN BINARY_FLOAT AS
   BEGIN
      RETURN dom.getN_Float(key);
   END;

   MEMBER FUNCTION get_Boolean(self IN JSON_OBJECT_T,
                               key VARCHAR2 character set any_cs)
                   RETURN BOOLEAN AS
   BEGIN
      RETURN dom.getN_Boolean(key);
   END;

   MEMBER FUNCTION get_Date(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs) RETURN DATE AS
   BEGIN
      RETURN dom.getN_Date(key);
   END;

   MEMBER FUNCTION get_Timestamp(self IN JSON_OBJECT_T,
                                 key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP AS
   BEGIN
      RETURN dom.getN_Timestamp(key);
   END;

   MEMBER FUNCTION get_TimestampTZ(self IN JSON_OBJECT_T,
                                   key VARCHAR2 character set any_cs)
                   RETURN TIMESTAMP WITH TIME ZONE AS
   BEGIN
      RETURN dom.getN_TimestampTZ(key);
   END;

   MEMBER FUNCTION get_Clob(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs) RETURN CLOB AS
   BEGIN
      RETURN dom.getN_Clob(key, NULL);
   END;

   MEMBER PROCEDURE get_Clob(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             c IN OUT NOCOPY CLOB) AS
      inp_null exception;
      pragma exception_init(inp_null, -64403);
   BEGIN
      IF (c IS NOT NULL) THEN
          c := dom.getN_Clob(key, c);
      ELSE
          raise inp_null;
      END IF;
   END;

   MEMBER FUNCTION get_Blob(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs) RETURN BLOB AS
   BEGIN
      RETURN dom.getN_Blob(key, NULL);
   END;

   MEMBER PROCEDURE get_Blob(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             b IN OUT NOCOPY BLOB) AS
   BEGIN
      b := dom.getN_Blob(key, b);
   END;

   MEMBER FUNCTION get_NClob(self IN JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs) RETURN NCLOB AS
   BEGIN
      RETURN dom.get_NClob(key, NULL);
   END;

   MEMBER PROCEDURE get_NClob(self IN OUT NOCOPY JSON_OBJECT_T,
                              key VARCHAR2 character set any_cs,
                              n IN OUT NOCOPY NCLOB) AS
   BEGIN
      n := dom.get_NClob(key, n);
   END;

   MEMBER FUNCTION get_Json(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs) RETURN JSON AS
   BEGIN
      RETURN dom.getN_Json(key);
   END;

   MEMBER PROCEDURE get_Json(self IN OUT NOCOPY JSON_OBJECT_T,
                             key VARCHAR2 character set any_cs,
                             j OUT NOCOPY JSON) AS
   BEGIN
      j := dom.getN_Json(key);
   END;

   MEMBER FUNCTION has(self IN JSON_OBJECT_T,
                       key VARCHAR2 character set any_cs) RETURN BOOLEAN AS
   BEGIN
      RETURN dom.has_KeyN(key);
   END;

   MEMBER FUNCTION get_Type(self IN JSON_OBJECT_T,
                            key VARCHAR2 character set any_cs)
                   RETURN VARCHAR2 AS
   BEGIN
     RETURN dom.getN_Type(key);
   END;

   MEMBER FUNCTION get_Keys(self IN JSON_OBJECT_T) RETURN JSON_KEY_LIST AS
   BEGIN
     RETURN dom.get_Keys;
   END;

   MEMBER FUNCTION get_Keys_As_Nchar(self IN JSON_OBJECT_T)
            RETURN JSON_NKEY_LIST AS
   BEGIN
     RETURN dom.get_Keys_As_Nchar;
   END;

   MEMBER PROCEDURE remove(self IN OUT NOCOPY JSON_OBJECT_T,
                           key VARCHAR2 character set any_cs) AS
     hack boolean;
   BEGIN
     hack := dom.remove_KeyN(key);
   END;

   MEMBER PROCEDURE rename_Key(self IN OUT NOCOPY JSON_OBJECT_T,
                               keyOld VARCHAR2 character set any_cs,
                               keyNew VARCHAR2 character set any_cs) AS
     hack boolean;
   BEGIN
     hack := dom.rename_KeyN(keyOld, keyNew);
   END;

END;

/
--------------------------------------------------------
--  DDL for Type JSON_SCALAR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."JSON_SCALAR_T" FORCE AUTHID CURRENT_USER
                                                UNDER JSON_Element_T(
   dummy NUMBER,

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T,
                                      jsn JDOM_T)  RETURN SELF AS RESULT,

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T, jsn JSON)
                                      RETURN SELF AS RESULT,

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T,
                                      e JSON_ELEMENT_T) RETURN SELF AS RESULT,

   MEMBER      FUNCTION  clone(self IN JSON_SCALAR_T) RETURN JSON_SCALAR_T

) FINAL
/
CREATE OR REPLACE NONEDITIONABLE TYPE BODY "SYS"."JSON_SCALAR_T" AS

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T, jsn JDOM_T)
                                      RETURN SELF AS RESULT AS
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     IF (jsn.is_Scalar) THEN
       self.dom := jsn;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T, jsn JSON)
                                      RETURN SELF AS RESULT AS
     dom JDOM_T;
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     dom :=  jdom_t.load(jsn);
     IF (dom.is_Scalar) THEN
       self.dom := dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   CONSTRUCTOR FUNCTION JSON_Scalar_T(self IN OUT JSON_SCALAR_T,
                                      e Json_Element_T) RETURN SELF AS RESULT AS
     inv_type exception;
     pragma exception_init(inv_type, -40587);
   BEGIN
     IF (e.dom.is_Scalar) THEN
       self.dom := e.dom;
     ELSE
       RAISE inv_type;
     END IF;
     RETURN;
   END;

   MEMBER FUNCTION clone(self IN JSON_SCALAR_T) RETURN JSON_Scalar_T AS
     sca JSON_Scalar_T;
   BEGIN
     RETURN JSON_Scalar_T(dom.clone);
   END;
END;

/
--------------------------------------------------------
--  DDL for Type KET$_WINDOW_LIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KET$_WINDOW_LIST" IS TABLE OF ket$_window_type

/
--------------------------------------------------------
--  DDL for Type KET$_WINDOW_TYPE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KET$_WINDOW_TYPE" FORCE IS OBJECT (
   window_name   VARCHAR2(128),
   start_time    TIMESTAMP WITH TIME ZONE,
   duration      INTERVAL DAY TO SECOND)

/
-- Unable to render TYPE DDL for object SYS.KOKED with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOKED1 with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTAD with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTADX with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTMD with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTMI with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTTB with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTTBX with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
-- Unable to render TYPE DDL for object SYS.KOTTD with DBMS_METADATA attempting internal generator.
CREATE TYPE "CREATE" OR REPLACE
null
--------------------------------------------------------
--  DDL for Type KU$_ADD_SNAP_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ADD_SNAP_LIST_T" force as TABLE of (ku$_add_snap_t)
not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_ADD_SNAP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ADD_SNAP_T" force as object
(
  REFGROUP       number,                          /* number of refresh group */
  ref_add_user   varchar2(2000),          /* dbms_refresh.add execute string */
  ref_add_dba    varchar2(2000)          /* dbms_irefresh.add execute string */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ALTER_PROC_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ALTER_PROC_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  obj_num       number,                                     /* object number */
  type_num      number,                                       /* type number */
  schema_obj    ku$_schemaobj_t,                            /* schema object */
  compiler_info ku$_switch_compiler_t
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_DIM_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_DIM_LIST_T" 
 force as table of (ku$_analytic_view_dim_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_DIM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_DIM_T" force as object
(
  av_obj#         number,                       /* obj# of the analytic view */
  dim_obj#        number,                            /* obj# of the hier dim */
  dim_owner       varchar2(128),         /* dim owner (hcs_av_dim$.dim_owner */
  owner_in_ddl    number(1),                     /* whether owner was in DDL */
  name            varchar2(128),          /* dim name (hcs_av_dim$.dim_name) */
  dim_alias       varchar2(128),            /* alias name (hcs_av_dim$.alias */
  ref_distinct    number(1),                      /* is references distinct? */
  key_list        ku$_analytic_view_keys_list_t,       /* analytic view keys */
  hier_list       ku$_analytic_view_hiers_list_t,                   /* hiers */
  clsfctn_list    ku$_hcs_clsfctn_list_t,                 /* classifications */
  order_num       number                          /* order number of the dim */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_HIERS_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_HIERS_LIST_T" 
 force as table of (ku$_analytic_view_hiers_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_HIERS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_HIERS_T" force as object
(
  av_obj#         number,                       /* obj# of the analytic view */
  dim_obj#        number,                            /* obj# of the hier dim */
  hier_owner      varchar2(128),     /* hier owner (hcs_av_hier$.hier_owner) */
  owner_in_ddl    number(1),                     /* whether owner was in DDL */
  hier_name       varchar2(128),       /* hier name (hcs_av_hier$.hier_name) */
  hier_alias      varchar2(128),    /* hier alias  (hcs_av_hier$.hier_alias) */
  is_default      varchar2(1),                                 /* is default */
  order_num       number                         /* order number of the hier */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_KEYS_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_KEYS_LIST_T" 
 force as table of (ku$_analytic_view_keys_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_KEYS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_KEYS_T" force as object
(
  av_obj#         number,                       /* obj# of the analytic view */
  dim_obj#        number,                            /* obj# of the hier dim */
  key_col_name    varchar2(128),/* key column name(hcs_src_col$.src_col_name)*/
  ref_attr_name   varchar2(128),/* ref attr name (hcs_av_key$.ref_attr_name) */
  order_num       number                   /* order number of the key column */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_MEAS_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_MEAS_LIST_T" 
 force as table of (ku$_analytic_view_meas_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_MEAS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_MEAS_T" force as object
(
  av_obj#         number,                       /* obj# of the analytic view */
  meas_id         number,                               /* id of the measure */
  meas_type       number,                                    /* base or calc */
  name            varchar2(128),    /* measure name (hcs_av_meas$.meas_name) */
  src_col_name    varchar2(128),  /* column name (hcs_src_col$.src_col_name) */
  expr            clob,                     /* calculated measure expression */
  aggr            varchar2(128),        /* aggr_function (hcs_av_meas$.aggr) */
  aggr_fn         ku$_hcs_aggr_fn_t,                        /* aggr_function */
  clsfctn_list    ku$_hcs_clsfctn_list_t,                 /* classifications */
  order_num       number                      /* order number of the measure */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ANALYTIC_VIEW_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ANALYTIC_VIEW_T" force as object
(
  obj_num         number,              /* object number of the analytic view */
  schema_obj      ku$_schemaobj_t,                          /* schema object */
  def_meas        varchar2(128),                          /* default measure */
  def_aggr        varchar2(128),                      /* default aggregation */
  def_aggr_fn     ku$_hcs_aggr_fn_t,                  /* default aggregation */
  src_list        ku$_hcs_src_list_t,                     /* list of sources */
  dim_list        ku$_analytic_view_dim_list_t,                /* dimensions */
  meas_list       ku$_analytic_view_meas_list_t,                 /* measures */
  clsfctn_list    ku$_hcs_clsfctn_list_t,                 /* classifications */
  cache_meas_list ku$_hcs_av_cache_mlst_list_t,           /* cache meas list */
  dyn_all_cache   number(1),                    /* dynamic all cache enabled */
  fact_cols_list  ku$_av_fact_cols_list_t,                   /* fact columns */
  qry_xform_enabled number(1),                    /* query transform enabled */
  qry_xform_rely    number(1)                        /* query transform rely */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ARGUMENT_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ARGUMENT_LIST_T" 
 force as table of (ku$_argument_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ARGUMENT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ARGUMENT_T" force as object
(
  obj_num        number,                                    /* object number */
  procedure_val  varchar2(128),      /* procedure name (if within a package) */
  overload_num   number,
                /* 0 - not overloaded, n - unique id of overloaded procedure */
  procedure_num  number,                       /* procedure or method number */
  position_num   number,           /* argument position (0 for return value) */
  sequence_num   number,
  level_num      number,
  argument       varchar2(128),     /* argument name (null for return value) */
  type_num       number,                                    /* argument type */
  charsetid      number,                                 /* character set id */
  charsetform    number,                               /* character set form */
  /* 1 = implicit: for CHAR, VARCHAR2, CLOB w/o a specified set */
  /* 2 = nchar: for NCHAR, NCHAR VARYING, NCLOB */
  /* 3 = explicit: for CHAR, etc. with "CHARACTER SET ..." clause */
  /* 4 = flexible: for PL/SQL "flexible" parameters */
  default_num    number,   /* null - no default value, 1 - has default value */
  in_out         number,                   /* null - IN, 1 - OUT, 2 - IN/OUT */
  properties     number,                           /* argument's properties: */
  /* 0x0100 =     256 = IN parameter (pass by value, default) */
  /* 0x0200 =     512 = OUT parameter */
  /* 0x0400 =    1024 = pass by reference parameter */
  /* 0x0800 =    2048 = required parameter (no default) */
  /* 0x4000 =   16384 = is a PONTER parameter */
  /* 0x8000 =   32768 = is a REF parameter */
  length         number,                                      /* data length */
  precision_num  number,                                /* numeric precision */
  scale          number,                                    /* numeric scale */
  radix          number,                                    /* numeric radix */
  deflength      number,             /* default value expression text length */
  default_val    varchar2(4000),            /* default value expression text */
--  default$       long,                    /* default value expression text */
  type_owner     varchar2(128),         /* owner name component of type name */
  type_name      varchar2(128),                                 /* type name */
  type_subname   varchar2(128),            /* subname component of type name */
  type_linkname  varchar2(128),            /* db link component of type name */
  pls_type       varchar2(128)                           /* pl/sql type name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ASSOC_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ASSOC_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                              /* association object # */
  base_obj      ku$_schemaobj_t,                              /* base object */
  obj_type      number,                                  /* association type */
  objcol        varchar2(128),                         /* association column */
  stats_obj     ku$_schemaobj_t,                            /* statistic obj */
  selectivity   number,                                       /* selectivity */
  cpu_cost      number,                                           /* cpu cost*/
  io_cost       number,                                           /* io cost */
  net_cost      number,                                          /* net cost */
  interface_version number,
  spare2        number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_ATTR_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_ATTR_LIST_T" 
 force as table of (ku$_attr_dim_attr_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_ATTR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_ATTR_T" force as object
(
  dim_obj#       number,                             /* obj# of the hier dim */
  attr_id        number,                          /* attr id in the hier dim */
  name           varchar2(128),       /* attr name (hcs_dim_attr$.attr_name) */
  table_alias    varchar2(128),/* owner of column (hcs_src_col$.table_alias) */
  src_col_name   varchar2(128),/* name of column (hcs_src_col$.src_col_name) */
  clsfctn_list   ku$_hcs_clsfctn_list_t,                  /* classifications */
  order_num      number                        /* order number of attributes */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_JOIN_PATH_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_JOIN_PATH_LIST_T" 
 force as table of (ku$_attr_dim_join_path_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_JOIN_PATH_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_JOIN_PATH_T" force as object
(
  dim_obj#       number,                             /* obj# of the hier dim */
  join_path_id   number,                     /* join path id in the hier dim */
  name           varchar2(128),  /* name (hcs_dim_join_path$.join_path_name) */
  on_condition   varchar2(4000),      /* condition of the hier dim join path */
  order_num      number                        /* order number of attributes */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_KEY_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_KEY_LIST_T" 
 force as table of (ku$_attr_dim_lvl_key_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_KEY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_KEY_T" force as object
(
  dim_obj#       number,                             /* obj# of the hier dim */
  lvl_id         number,               /* level number within this dimension */
  key_id         number,                       /* lvl key id in the hier dim */
  attr_list      ku$_attr_dim_attr_list_t,                  /* list of attrs */
  order_num      number                       /* order number of the lvl key */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_LIST_T" 
 force as table of (ku$_attr_dim_lvl_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_ORDBY_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_ORDBY_LIST_T" 
 force as table of (ku$_attr_dim_lvl_ordby_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_ORDBY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_ORDBY_T" force as object
(
  dim_obj#       number,                             /* obj# of the attr dim */
  lvl_id         number,                         /* level id in the attr dim */
  agg_func       varchar2(3),             /* aggregation function MIN or MAX */
  attribute_name varchar2(128),                            /* attribute name */
  order_num      number,                                     /* order number */
  criteria       varchar2(4),                       /* criteria: ASC or DESC */
  nulls_position varchar2(5)                          /* NULLS FIRST or LAST */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTR_DIM_LVL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTR_DIM_LVL_T" force as object
(
  dim_obj#       number,                             /* obj# of the attr dim */
  lvl_id         number,                         /* level id in the attr dim */
  name           varchar2(128),        /* level name (hcs_dim_lvl$.lvl_name) */
  member_name    clob,              /* member name (hcs_dim_lvl$.member_name */
  member_caption clob,        /* member caption (hcs_dim_lvl$.member_caption */
  member_desc    clob,/* member description (hcs_dim_lvl$.member_description */
  skip_when_null varchar2(1),                              /* skip when null */
  level_type     varchar2(16),                                 /* level type */
  clsfctn_list   ku$_hcs_clsfctn_list_t,                  /* classifications */
  key_list       ku$_attr_dim_lvl_key_list_t,          /* list of level keys */
  ordby_list     ku$_attr_dim_lvl_ordby_list_t,                 /* order bys */
  dtm_attr_list  ku$_attr_dim_attr_list_t,       /* list of determined attrs */
  order_num      number                         /* order number of the level */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_ATTRIBUTE_DIMENSION_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ATTRIBUTE_DIMENSION_T" force as object
(
  obj_num            number,           /* object number of the attribute dim */
  schema_obj         ku$_schemaobj_t,                       /* schema object */
  dimension_type     varchar2(8),                          /* dimension type */
  cache_star         varchar2(12),                             /* cache star */
  agg_tbl            ku$_hcs_tbl_t,                    /* optional agg table */
  all_member_name    clob,                                /* all member name */
  all_member_caption clob,                             /* all member caption */
  all_member_desc    clob,                         /* all member description */
  src_list           ku$_hcs_src_list_t,                  /* list of sources */
  attr_list          ku$_attr_dim_attr_list_t,        /* dimension attr list */
  lvl_list           ku$_attr_dim_lvl_list_t,        /* dimension level list */
  clsfctn_list       ku$_hcs_clsfctn_list_t,              /* classifications */
  join_path_list     ku$_attr_dim_join_path_list_t             /* join paths */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDDEF_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDDEF_T" FORCE AS OBJECT
(
  name          VARCHAR2(31),   -- operation to be audited, e.g., ALTER
  value         CHAR(1),        -- 'S' = by session
                                -- 'A' = by access
                                -- '-' = no auditing
  type          CHAR(1)         -- 'S' = when successful
                                -- 'F' = when not successful
)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_ACT_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_ACT_LIST_T" 
 force as table of (ku$_audit_act_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_ACT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_ACT_T" force as object (
        ACTION        number,
        NAME          varchar2(128)
  )
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_ATTR_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_ATTR_LIST_T" 
 force as table of (varchar2(128))
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_CONTEXT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_CONTEXT_T" force as object (
  "USER"        varchar2(128),
  aud_context   ku$_audit_namespace_list_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_DEFAULT_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_DEFAULT_LIST_T" FORCE
IS TABLE OF (sys.ku$_auddef_t)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_DEFAULT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_DEFAULT_T" force as object
(
  vers_major       char(1),
  vers_minor       char(1),
  obj_num          number,                                /* object number */
  audit_val        varchar2(128),                      /* auditing options */
  aud_default_list sys.ku$_audit_default_list_t              /* audit list */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_LIST_T" FORCE IS TABLE OF (sys.ku$_audobj_t)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_NAMESPACE_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_NAMESPACE_LIST_T" 
 force as table of (ku$_audit_namespace_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_NAMESPACE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_NAMESPACE_T" force as object (
  namespace     varchar2(128),
  aud_attr      ku$_audit_attr_list_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_OBJ_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_OBJ_T" force as object
(
  vers_major    char(1),
  vers_minor    char(1),
  obj_num       number,                                     /* object number */
  base_obj      ku$_schemaobj_t,                          /* base obj schema */
  audit_val     varchar2(128),                           /* auditing options */
  audit_list    sys.ku$_audit_list_t                           /* audit list */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDITP_OBJ_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDITP_OBJ_LIST_T" 
 force as table of (ku$_auditp_obj_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDITP_OBJ_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDITP_OBJ_T" force as object (
        ACTION        number,
        audit_obj     ku$_schemaobj_t,              /* object being audited */
        NAME          varchar2(128)
  )
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_POLICY_ENABLE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_POLICY_ENABLE_T" force as object (
  policy_num    number,
  schema_obj    ku$_schemaobj_t,                            /* policy object */
  "USER"        varchar2(128),    /* Name of user/role, NULL for 'ALL USERS' */
  when_opt      number,                /* 1 - Success, 2 - Failure, 3 - Both */
  how_opt       number) /* 1 - By User, 2 - Except User, 3 - By Granted Role */
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_POLICY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_POLICY_T" force as object (
  policy_num    number,
  schema_obj    ku$_schemaobj_t,                            /* policy object */
  type          number,            /*     0 - Invalid
                                    *  0x01 - System Privilgege options
                                    *  0x02 - System Action options
                                    *  0x04 - Object Action options
                                    *  0x08 - Local Audit Policy in case of
                                    *         Consolidated Database
                                    *  0x10 - Common Audit Policy in case of
                                    *         Consolidated Database
                                    *  0x20 - Role Privilege options
                                    */
  condition          varchar2(4000),
  condition_eval     number,
  privilege_options  ku$_audit_sys_priv_list_t,
  sys_action_options ku$_audit_act_list_t,
  xs_action_options  ku$_audit_act_list_t,
  ols_action_options ku$_audit_act_list_t,
  dp_action_options  ku$_audit_act_list_t,
  dl_action_options  ku$_audit_act_list_t,
  obj_action_options ku$_auditp_obj_list_t,
  role_options       ku$_audit_pol_role_list_t
  )
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_POL_ROLE_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_POL_ROLE_LIST_T" 
 force as table of (ku$_audit_pol_role_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_POL_ROLE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_POL_ROLE_T" force as object (
  role_num        number,
  role_name       varchar2(128)
  )
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_SYS_PRIV_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_SYS_PRIV_LIST_T" 
 force as table of (ku$_audit_sys_priv_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_SYS_PRIV_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_SYS_PRIV_T" force as object (
        PRIVILEGE     number,
        NAME          varchar2(128),
        PROPERTY      number          /* 0x01 = do not export this privilege */
                                      /* using sql statements */
  )
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDIT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDIT_T" force as object
(
  vers_major    char(1),
  vers_minor    char(1),
  user_num      number,                            /* user identifier number */
  user_name     varchar2(128),                                  /* user name */
  proxy_num     number,                             /* UID of the proxy user */
  audit_option  varchar2(128),                            /* auditing option */
  property      number,                   /* 0x01 = do not export this audit */
  success       number,                                 /* audit on success? */
  failure       number,                                 /* audit on failure? */
  option_num    number                              /* option# in option map */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AUDOBJ_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AUDOBJ_T" FORCE AS OBJECT
(
  name          VARCHAR2(31),   -- operation to be audited, e.g., ALTER
  value         CHAR(1),        -- 'S' = by session
                                -- 'A' = by access
                                -- '-' = no auditing
  type          CHAR(1)         -- 'S' = when successful
                                -- 'F' = when not successful
)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_AV_FACT_COLS_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AV_FACT_COLS_LIST_T" 
 force as table of (ku$_av_fact_cols_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_AV_FACT_COLS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_AV_FACT_COLS_T" force as object
(
  av_obj_num      number,                       /* obj# of the analytic view */
  src_col_name    varchar2(128),  /* column name (hcs_src_col$.src_col_name) */
  col_alias       varchar2(128), /* col alias (hcs_av_factcolumns$.col_alias */
  order_num       number                  /* order number of the fact column */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BCHAIN_CHAIN_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BCHAIN_CHAIN_LIST_T" force
as table of (ku$_bchain_chain_t) not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BCHAIN_CHAIN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BCHAIN_CHAIN_T" force as object
(
  obj_num               number,                             /* obj# of table */
  inst_id               number,
  chain_id              number,
  epoch_num             number,
  hashval_position      raw(2000),
  min_seq_number        number,
  max_seq_number        number,
  spare1                number,
  spare2                number,
  spare3                number,
  spare4                number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BCHAIN_EPOCH_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BCHAIN_EPOCH_LIST_T" force
as table of (ku$_bchain_epoch_t) not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BCHAIN_EPOCH_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BCHAIN_EPOCH_T" force as object
(
  obj_num               number,                             /* obj# of table */
  epoch_num             number,
  pdb_guid              raw(16),
  hash_algo_num         number,
  hash_version          number,
  reason_num            number,
  spare1                number,
  spare2                number,
  spare3                number,
  bchain_chain_list     ku$_bchain_chain_list_t
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BLOCKCHAIN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BLOCKCHAIN_T" force as object
(
  vers_major            char(1),                       /* UDT major version # */
  vers_minor            char(2),                      /* UDT minor version # */
  obj_num               number,                             /* obj# of table */
  row_retention         number,
  inactivity_retention  number,
  current_epoch         number,
  flags                 number,
  spare1                number,
  spare2                number,
  spare3                number,
  spare4                number,
  bchain_epoch_list     ku$_bchain_epoch_list_t
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_BYTES_ALLOC_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_BYTES_ALLOC_T" force as object
(
  file_num      number,                        /* segment header file number */
  block_num     number,                       /* segment header block number */
  ts_num        number,                       /* tablespace for this segment */
  bytes_alloc   number                     /* total number of bytes allocated */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CACHED_STATS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CACHED_STATS_T" force as object
(
  obj_num       number,
  cachedblk     number,
  cachehit      number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CALLOUT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CALLOUT_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  user_name     varchar2(128),                                  /* user name */
  obj_num       number,                                     /* object number */
  base_obj      ku$_schemaobj_t,                            /* schema object */
  tag           varchar2(128),             /* used for extensibility tracing */
  package       varchar2(128),                         /* procedural package */
  pkg_schema    varchar2(128),                             /* package schema */
  level_num     number,                                             /* level */
  class         number,                                             /* class */
  prepost       number,                         /* 0:preaction, 1:postaction */
  -- for dbms_plugts
  ts_name       varchar2(128),                            /* tablespace name */
  ts_num        number,                                 /* tablespace number */
  incl_const    number,
  incl_trig     number,
  incl_grant    number,
  tts_full_chk  number,
  tts_closure_chk number,
  idx_prop      number,              /* index properties - for plugts_tsname */
  ts_flags      number                                          /* ts$.flags */

)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CHUNK_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CHUNK_LIST_T" FORCE IS TABLE OF (sys.ku$_chunk_t)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_CHUNK_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CHUNK_T" FORCE AS OBJECT
(
  text  varchar2(4000),
  length        number
)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_CLSTCOL_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLSTCOL_LIST_T" force as table of (ku$_clstcol_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLSTCOL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLSTCOL_T" force as object
(
  obj_num       number,                            /* object number of table */
  tabobj_num    number,          /* object number of clustering column table */
  schema_obj    ku$_schemaobj_t,                  /* Clustering column table */
  position      number,           /* Position of column in clustering clause */
  groupid       number,                           /* Identifier of the Group */
  col_num       number,                          /* column number as created */
  intcol_num    number,                            /* internal column number */
  segcol_num    number,                          /* column number in segment */
  property      number,                     /* column properties (bit flags) */
  property2     number,                        /*    more column properties  */
  name          varchar2(128),                             /* name of column */
  type_num      number                                /* data type of column */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLSTJOIN_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLSTJOIN_LIST_T" force as table of (ku$_clstjoin_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLSTJOIN_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLSTJOIN_T" force as object
(
  obj_num       number,                                          /* object # */
  tab1obj_num   number,                                /* table 1 obj number */
  int1col_num   number,                /* internal column number for table 1 */
  tab2obj_num   number,                                /* table 2 obj number */
  int2col_num   number,                /* internal column number for table 2 */
  tab1          ku$_schemaobj_t,
  tab2          ku$_schemaobj_t,
  tab1col       ku$_simple_col_t,                          /* table 1 column */
  tab2col       ku$_simple_col_t                           /* table 2 column */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLST_T" force as object
(
  obj_num       number,                            /* object number of table */
  clstfunc      number,              /* Clustering Function                  */
                                     /* 1 - Hilbert                          */
                                     /* 2 - Order                            */
  flags         number,
                                     /* 0x00000001 - Load                    */
                                     /* 0x00000002 - Data Movement           */
  clstcols      ku$_clstcol_list_t,                        /* clustering key */
  clstjoin      ku$_clstjoin_list_t,                         /* cluster join */
  zonemap       ku$_clst_zonemap_t                                /* zonemap */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLST_ZONEMAP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLST_ZONEMAP_T" force as object
(
  obj_num       number,                       /* object number of base table */
  zmowner       varchar2(128),                              /* zonemap owner */
  zmname        varchar2(128)                                /* zonemap name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CLUSTER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CLUSTER_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                                  /* cluster object # */
  schema_obj    ku$_schemaobj_t,                       /* cluster schema obj */
  col_list      ku$_tab_column_list_t,
  ts_name       varchar2(128),                                 /* tablespace */
  blocksize     number,                            /* size of block in bytes */
  tsno          number,                                 /* tablespace number */
  fileno        number,                        /* segment header file number */
  blockno       number,                       /* segment header block number */
  pct_free      number,          /* minimum free space percentage in a block */
  pct_used      number,          /* minimum used space percentage in a block */
  initrans      number,                     /* initial number of transaction */
  maxtrans      number,                     /* maximum number of transaction */
  size_t        number,
  hashfunc      varchar2(128),             /* if hashed, function identifier */
  hashkeys      number,                                    /* hash key count */
  function      number, /* function: 0 (key is function), 1 (system default) */
  extind        number,             /* extent index value of fixed hash area */
  flags         number,                                      /* 0x08 = CACHE */
                                          /* 0x010000 = Single Table Cluster */
                                                /* 0x00800000 = DEPENDENCIES */
  degree        number,      /* number of parallel query slaves per instance */
  instances     number,       /*  number of OPS instances for parallel query */
  avgchn        number,          /* average chain length - previously spare4 */
  funclen       number,
  functxt       varchar2(4000),
  func_vcnt     ku$_vcnt,
  func_clob     clob,
  storage       ku$_storage_t,
  spare1        number,
  spare2        number,
  spare3        number,
  spare4        number,
  spare5        varchar2(1000),
  spare6        varchar2(1000),
  spare7        varchar2(19),
  part_obj      ku$_tab_partobj_t                        /* Partitioned info */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CODE_BASE_GRANT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CODE_BASE_GRANT_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  role          varchar2(128),
  grantee       varchar2(128),          /* Owner of package, procedure, etc. */
  type_name     varchar2(128),         /* Name of code type, ie package name */
  code_type     varchar2(128),      /* Function, Procedure, Package, or Type */
  obj_num       number,                /* Object number of func, proced, etc */
  priv_num      number)                  /* Privilege number, ie role number */

not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COLLECTION_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COLLECTION_T" force as object
(
  toid          raw(16),                                             /* TOID */
  version       number,                      /* internal type version number */
  coll_toid     raw(16),            /* collection TOID (TABLE, VARRAY, etc.) */
  coll_version  number,         /* collection type's internal version number */
  elem_toid     raw(16),                                   /* element's TOID */
  elem_version  number,          /* element's type's internal version number */
  synobj        number,                              /* obj# of type synonym */
  properties    number,                             /* element's properties: */
  /* 0x4000 =   16384 = is a PONTER element */
  /* 0x8000 =   32768 = is a REF element */
  /* 0x10000 =  65536  = no NULL is stored with each element */
  /* 0x20000 =  131072 = number/float elements stored in min. fixed size */
  /* 0x40000 =  262144 = number/float elements stored in varying size    */
  charsetid     number,                                  /* character set id */
  charsetform   number,                                /* character set form */
  /* 1 = implicit: for CHAR, VARCHAR2, CLOB w/o a specified set */
  /* 2 = nchar: for NCHAR, NCHAR VARYING, NCLOB */
  /* 3 = explicit: for CHAR, etc. with "CHARACTER SET ..." clause */
  /* 4 = flexible: for PL/SQL "flexible" parameters */
  length        number,                  /* fixed character string length or */
                                  /* maximum varying character string length */
  precision     number,       /* fixed- or floating-point numeric precision */
  scale         number,                         /* fixed-point numeric scale */
  upper_bound   number,     /* fixed array size or varying array upper bound */
  spare1        number,                      /* fractional seconds precision */
  spare2        number,                  /* interval leading field precision */
  spare3        number,
  coll_type     ku$_simple_type_t,           /* type info for the collection */
  typemd        ku$_simple_type_t        /* type info for collection element */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COLLIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COLLIST_T" as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  obj_num       number,                                              /* obj# */
  schema_obj    ku$_schemaobj_t,                            /* schema object */
  property      number,
  col_list      ku$_tab_column_list_t                     /* list of columns */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COL_STATS_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COL_STATS_LIST_T" 
 force as table of (ku$_col_stats_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COL_STATS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COL_STATS_T" force as object
(
  obj_num           number,             -- table/partition/subpartition objnum
  intcol_num        number,             -- internal column number
  distcnt           number,             -- distinct count
  lowval            raw(32),            -- low value
  lowval_1000       raw(1000),          -- low value - raw 1000 (12g)
  hival             raw(32),            -- high value
  hival_1000        raw(1000),          -- high value - raw 1000 (12g)
  density           number,             -- density
  null_cnt          number,             -- null count
  avgcln            number,             -- average column length
  cflags            number,             -- flags
  eav               number,
  sample_size       number,
  minimum           number,
  maximum           number,
  spare1            number,             -- sample number of distinct values
  hist_gram_list    ku$_histgrm_list_t  -- histogram list
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COLTYPE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COLTYPE_T" force as object
(
  obj_num       number,                               /* obj# of base object */
  col_num       number,                                     /* column number */
  intcol_num    number,                            /* internal column number */
  flags         number,                                             /* flags */
  toid          raw(16),                                             /* toid */
  version       number,                      /* internal type version number */
  packed        number,                          /* 0 = unpacked, 1 = packed */
  intcols       number,                        /* number of internal columns */
                                          /* storing the exploded ADT column */
  intcol_nums   raw(2000),            /* list of intcol#s of columns storing */
                          /* the unpacked ADT column; stored in packed form; */
                                          /* each intcol# is stored as a ub2 */
  hashcode      raw(17),                                 /* Version hashcode */
  has_tstz      char(1),        /* 'Y' = this is a varray with TSTZ elements */
  typidcol_num  number,           /* intcol# of the type discriminant column */
  synobj_num    number,              /* obj# of type synonym of the col type */
  syn_name      varchar2(128),                      /* type synonym (if any) */
  syn_owner     varchar2(128),                              /* synonym owner */
  subtype_list  ku$_subcoltype_list_t,                   /* subtype metadata */
  schema_obj    ku$_schemaobj_t,                            /* schema object */
  anydata_list  ku$_Unpacked_AnyData_t      /* types in unpacked anydata col */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_COMMENT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_COMMENT_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                                     /* object number */
  base_obj      ku$_schemaobj_t,                       /* base schema object */
  property      number,                                  /* table properties */
  colno         number,                                         /* column id */
  colname       varchar2(128),                                /* column name */
  cmnt          clob                                         /* comment text */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT_COL_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT_COL_LIST_T" 
 force as TABLE of (ku$_constraint_col_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT_COL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT_COL_T" force as object
(
  con_num       number,                                 /* constraint number */
  obj_num       number,                      /* object number of base object */
  intcol_num    number,                            /* internal column number */
  pos_num       number,                 /* column position number as created */
  spare1        number,                       /* additional constraint flags */
  oid_or_setid  number,   /* !0 = hidden unique constraint on OID column (1) */
                                  /* or nested tbl column's SETID column (2) */
  col           ku$_simple_col_t                                   /* column */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  con_num       number,                                 /* constraint number */
  owner_name    varchar2(128),                        /* owner of constraint */
  name          varchar2(128),                         /* name of constraint */
  flags         number,                                             /* flags */
  type_num      number,                                  /* constraint type: */
                            /* 1 = table check, 2 = primary key, 3 = unique, */
                             /* 4 = referential, 5 = view with CHECK OPTION, */
                                                 /* 6 = view READ ONLY check */
               /* 7 - table check constraint associated with column NOT NULL */
                                   /* 8 - hash expressions for hash clusters */
                                         /* 9 - Scoped REF column constraint */
                                    /* 10 - REF column WITH ROWID constraint */
                                  /* 11 - REF/ADT column with NOT NULL const */
                                 /* 12 - Log Groups for supplemental logging */
                                    /* 14 - Primary key supplemental logging */
                                     /* 15 - Unique key supplemental logging */
                                    /* 16 - Foreign key supplemental logging */
                                     /* 17 - All column supplemental logging */
  base_obj_num  number,                                     /* base object # */
  base_obj      ku$_schemaobj_t,            /* base table/view schema object */
  col           ku$_simple_col_t,        /* column info for con 0 constraint */
  con0          ku$_constraint0_t,                       /* con 0 constraint */
  con1          ku$_constraint1_t                        /* con 1 constraint */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT0_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT0_LIST_T" force
as table of (ku$_constraint0_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT0_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT0_T" force as object
(
  owner_num     number,                                      /* owner user # */
  name          varchar2(128),                            /* constraint name */
  con_num       number,                                 /* constraint number */
  obj_num       number,                  /* object number of base table/view */
  numcols       number,                   /* number of columns in constraint */
  contype       number,                                   /* constraint type */
                                              /* 5 = view with CHECK OPTION, */
               /* 7 - table check constraint associated with column NOT NULL */
                                  /* 11 - REF/ADT column with NOT NULL const */
  enabled       number,           /* is constraint enabled? NULL if disabled */
  intcols       number,              /* #  of internal columns in constraint */
  mtime         varchar2(19),               /* date this constraint was last
                                                            enabled-disabled */
  flags         number                                              /* flags */
                  /* 0x01 constraint is deferrable */
                  /* 0x02 constraint is deferred */
                  /* 0x04 constraint has been system validated */
                  /* 0x08 constraint name is system generated */
                  /* 0x10 (16) constraint is BAD, depends on current century */
                  /* 0x20 (32) optimizer should RELY on this constraint */
                  /* 0x40 (64) Log Group ALWAYS option */
                  /* 0x80 (128) (view related) constraint is invalid */
                  /* 0x100 (256) constraint depends on a view */
                  /* 0x200 (512) partitioning constraint on FK */
                  /* 0x400 (1024) partitioning constraint on PK/UK */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT1_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT1_LIST_T" force
as table of (ku$_constraint1_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT1_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT1_T" force as object
(
  owner_num     number,                                      /* owner user # */
  name          varchar2(128),                            /* constraint name */
  con_num       number,                                 /* constraint number */
  obj_num       number,                  /* object number of base table/view */
  property      number,                     /* properties of base table/view */
  property2     number,                     /* properties of base table/view */
  property3     number,                     /* properties of base table/view */
  numcols       number,                   /* number of columns in constraint */
  contype       number,                                   /* constraint type */
                               -- table check (condition-no keys) (1),
                               -- primary key (2),
                               -- unique key (3),
                               -- supplemental log groups (w/ keys) (12),
                               -- supplemental log data (no keys) (14,15,16,17)
  enabled       number,           /* is constraint enabled? NULL if disabled */
  condlength    number,                 /* table check condition text length */
  condition     clob,                          /* table check condition text */
  parsed_cond   sys.xmltype,                 /* parsed table check condition */
  intcols       number,              /* #  of internal columns in constraint */
  mtime         varchar2(19), /* date this constraint was last enabled-disabled */
  flags         number,                                             /* flags */
                   /* see ku$_constraint0_t for flag bit definitions */
  oid_or_setid  number,   /* !0 = hidden unique constraint on OID column (1) */
                                  /* or nested tbl column's SETID column (2) */
  col_list      ku$_constraint_col_list_t,                        /* columns */
  ind           ku$_index_t                                /* index metadata */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT2_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT2_LIST_T" force
as table of (ku$_constraint2_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_CONSTRAINT2_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONSTRAINT2_T" force as object
(
  owner_num     number,                                      /* owner user # */
  name          varchar2(128),                            /* constraint name */
  con_num       number,                                 /* constraint number */
  obj_num       number,                  /* object number of base table/view */
  numcols       number,                   /* number of columns in constraint */
  contype       number,                                   /* constraint type */
                                                     /* only 4 = referential */
  robj_num      number,                 /* object number of referenced table */
  rcon_num      number,                 /* constraint# of referenced columns */
  rrules        varchar2(3),                 /* future: use this for pendant */
  match_num     number,                 /* referential constraint match type */
  refact        number,                                /* referential action */
  enabled       number,           /* is constraint enabled? NULL if disabled */
  intcols       number,              /* #  of internal columns in constraint */
  mtime         varchar2(19),                    /* date this constraint was */
                                                   /*  last enabled-disabled */
  flags         number,                                             /* flags */
                   /* see ku$_constraint0_t for flag bit definitions */
  schema_obj    ku$_schemaobj_t,                  /* referenced table object */
  src_col_list  ku$_constraint_col_list_t,                 /* source columns */
  tgt_col_list  ku$_constraint_col_list_t                  /* target columns */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CONTEXT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CONTEXT_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                            /* context object number */
  schema_obj    ku$_schemaobj_t,                   /* context schema object */
  schema_name   varchar2(128),                                /* schema name */
  package_name  varchar2(128),                               /* package name */
  flags         number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CREDENTIAL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CREDENTIAL_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                          /* credential object number */
  schema_obj    ku$_schemaobj_t,                 /* credential schema object */
  password      varchar2(255),                                   /* password */
  domain        varchar2(128),                                     /* domain */
  flags         number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_DIM_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_DIM_LIST_T" 
 force as table of (ku$_cube_dim_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_DIM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_DIM_T" force as object
(
  obj_num       number,                             /* Parent table object # */
  colname       varchar2(128),               /* Base data column (col$.name) */
  obj           varchar2(512),         /* Mapped AW object (aw_obj$.objname) */
  dimusing      varchar2(512),  /* USING rel for native dt (aw_obj$.objname) */
  gid           ku$_cube_fact_list_t,                                 /* GID */
  pgid          ku$_cube_fact_list_t,                          /* Parent GID */
  attrs         ku$_cube_fact_list_t,                          /* Attributes */
  levels        ku$_cube_fact_list_t,                              /* Levels */
  hiers         ku$_cube_hier_list_t,                         /* Hierarchies */
  flags         number                                              /* Flags */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_FACT_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_FACT_LIST_T" 
 force as table of (ku$_cube_fact_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_FACT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_FACT_T" force as object
(
  obj_num  number,                                  /* Parent table object # */
  colname  varchar2(128),                     /* SQL column name (col$.name) */
  pcolname varchar2(128),              /* Parent SQL column name (col$.name) */
  ccolname varchar2(128),               /* COUNT SQL column name (col$.name) */
  obj      varchar2(512),              /* Mapped AW object (aw_obj$.objname) */
  qdr      varchar2(512),       /* QDRing dimension object (aw_obj$.objname) */
  qdrval   varchar2(100),                                     /* QDRed value */
  flags    number                                                   /* Flags */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_HIER_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_HIER_LIST_T" 
 force as table of (ku$_cube_hier_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_HIER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_HIER_T" force as object
(
  obj_num  number,                                  /* Parent table object # */
  rel      varchar2(512),            /* Mapped AW relation (aw_obj$.objname) */
  qdr      varchar2(512),       /* QDRing dimension object (aw_obj$.objname) */
  qdrval   varchar2(100),                                     /* QDRed value */
  levels   ku$_cube_fact_list_t,                      /* Levels in hierarchy */
  inhier   ku$_cube_fact_list_t,                   /* Mapped AW IN Hierarchy */
  flags    number                                                   /* Flags */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_CUBE_TAB_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_CUBE_TAB_T" force as object
(
  obj_num       number,                             /* Parent table object # */
  awname        varchar2(128),              /* Underlying AW name (aw$.name) */
  flags         number,                                             /* Flags */
  dims          ku$_cube_dim_list_t,                           /* Dimensions */
  facts         ku$_cube_fact_list_t,                            /* Measures */
  cgid          ku$_cube_fact_list_t                             /* Cube GID */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DBLINK_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DBLINK_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  owner_name    varchar2(128),
  owner_num     number,
  name          varchar2(128),
  ctime         varchar2(19),
  host          varchar2(2000),
  userid        varchar2(128),
  password      varchar2(128),
  flag          number,
  authusr       varchar2(128),
  authpwd       varchar2(128),
  passwordx     raw(128),
  authpwdx      raw(128)
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DDL
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DDL" FORCE AS OBJECT
        (       ddltext         CLOB,                   -- The DDL text
                parsedItems     sys.ku$_parsed_items    -- the parsed items
        )
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_DDLS
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DDLS" FORCE IS TABLE OF (sys.ku$_ddl)
NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type KU$_DEFERRED_STG_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DEFERRED_STG_T" force as object
(
  obj_num       number,                            /* object number */
  pctfree_stg   number,                                  /* PCTFREE */
  pctused_stg   number,                                  /* PCTUSED */
  size_stg      number,                                     /* SIZE */
  initial_stg   number,                                  /* INITIAL */
  next_stg      number,                                     /* NEXT */
  minext_stg    number,                               /* MINEXTENTS */
  maxext_stg    number,                               /* MAXEXTENTS */
  maxsiz_stg    number,                                  /* MAXSIZE */
  lobret_stg    number,                             /* LOBRETENTION */
  mintim_stg    number,                                  /* MIN tim */
  pctinc_stg    number,                              /* PCTINCREASE */
  initra_stg    number,                                 /* INITRANS */
  maxtra_stg    number,                                 /* MAXTRANS */
  optimal_stg   number,                                  /* OPTIMAL */
  maxins_stg    number,                             /* MAXINSTANCES */
  frlins_stg    number,                           /* LISTS/instance */
  flags_stg     number,                                    /* flags */
  bfp_stg       number,                              /* BUFFER_POOL */
  enc_stg       number,                               /* encryption */
  cmpflag_stg   number,                         /* compression type */
  cmplvl_stg    number,                        /* compression level */
  imcflag_stg   number,            /* in-memory columnar (IMC) flag */
  ccflag_stg    number,                 /* columnar cache (CC) flag */
  flags2_stg    number                          /* additional flags */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DEFROLE_ITEM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DEFROLE_ITEM_T" force as object
(
  user_id       number,                                          /* user id  */
  user_name     varchar2(128),                                  /* user name */
  role          varchar2(128),                           /* role source name */
  role_id       number                                            /* role id */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DEFROLE_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DEFROLE_LIST_T" force
as TABLE of (ku$_defrole_item_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DEFROLE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DEFROLE_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  user_id       number,                                       /* profile id  */
  user_name     varchar2(128),                                  /* user name */
  user_type     number,                                /* 0 = role, 1 = user */
  defrole       number,                                 /* default role type */
  role_list     ku$_defrole_list_t                              /* role list */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DIMENSION_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DIMENSION_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                           /* dimension object number */
  schema_obj    ku$_schemaobj_t,                  /* dimension schema object */
  dimtextlen    number,                                 /* length of dimtext */
  dimtext       clob                      /* store the dimension when length */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DIRECTORY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DIRECTORY_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                           /* directory object number */
  schema_obj    ku$_schemaobj_t,                  /* directory schema object */
  audit_val     varchar2(128),                           /* auditing options */
  os_path       varchar2(4000)                             /* OS path string */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DOMIDX_PLSQL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DOMIDX_PLSQL_T" force as object
(
  obj_num       number,                 /* object # */
  plsql         ku$_procobj_lines       /* plsql code */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DOMIDX_2NDTAB_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DOMIDX_2NDTAB_LIST_T" 
 force as table of (ku$_domidx_2ndtab_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DOMIDX_2NDTAB_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DOMIDX_2NDTAB_T" force as object
(
  obj_num       number,                            /* object number of index */
  secobj_num    number,                 /* object number of secondary object */
  schema_obj    ku$_schemaobj_t                          /* secondary object */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DROPCOLLIST
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DROPCOLLIST" FORCE
AS VARRAY(1000) OF (VARCHAR2(4000)) NOT PERSISTABLE;

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_COMMAND_RULE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_COMMAND_RULE_T" force as object
(
  vers_major      char(1),                           /* UDT major version # */
  vers_minor      char(1),                           /* UDT minor version # */
  rule_set_name   varchar2(128)                         /* name of Rule Set */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_COMM_RULE_ALTS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_COMM_RULE_ALTS_T" force as object
(
  vers_major      char(1),                           /* UDT major version # */
  vers_minor      char(1),                           /* UDT minor version # */
  rule_set_name   varchar2(90)                          /* name of Rule Set */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_ACCTS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_ACCTS_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  state                    varchar2(128)                           /* state */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_AP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_AP_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_DBCAPTURE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_DBCAPTURE_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_DBREPLAY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_DBREPLAY_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_DDL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_DDL_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_DIAG_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_DIAG_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_DP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_DP_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_JOB_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_JOB_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_MAINT_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_MAINT_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_PREP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_PREP_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_PROXY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_PROXY_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_RAS_AS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_RAS_AS_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_AUTH_TTS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_AUTH_TTS_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  grantee_name             varchar2(128)                    /* Grantee Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_INDEX_FUNC_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_INDEX_FUNC_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  object_name   varchar2(128)                           /* name of function */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_DV_ORADEBUG_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_DV_ORADEBUG_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  state                    varchar2(128)                           /* state */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_FACTOR_LINK_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_FACTOR_LINK_T" force as object
(
  vers_major           char(1),                      /* UDT major version # */
  vers_minor           char(1),                      /* UDT minor version # */
  parent_factor_name   varchar2(128)                  /* Parent Factor name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_FACTOR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_FACTOR_T" force as object
(
  vers_major           char(1),                      /* UDT major version # */
  vers_minor           char(1),                      /* UDT minor version # */
  factor_name          varchar2(128)                         /* Factor name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_FACTOR_TYPE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_FACTOR_TYPE_T" force as object
(
  vers_major           char(1),                      /* UDT major version # */
  vers_minor           char(1),                      /* UDT minor version # */
  name                 varchar2(128)                    /* Factor type name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_IDENTITY_MAP_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_IDENTITY_MAP_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  identity_factor_name     varchar2(128)           /* Factor the map is for */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_IDENTITY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_IDENTITY_T" force as object
(
  vers_major           char(1),                      /* UDT major version # */
  vers_minor           char(1),                      /* UDT minor version # */
  factor_name          varchar2(128)                    /* Factor type name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_ISRM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_ISRM_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  schema_name   varchar2(128)    /* schema to be protected by Staging Realm */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_ISR_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_ISR_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1)                              /* UDT minor version # */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_POLICY_OBJ_C_ALTS_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_POLICY_OBJ_C_ALTS_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  name                     varchar2(128)                     /* Policy Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_POLICY_OBJ_C_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_POLICY_OBJ_C_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  name                     varchar2(128)                     /* Policy Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_POLICY_OBJ_R_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_POLICY_OBJ_R_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  name                     varchar2(128)                     /* Policy Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_POLICY_OWNER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_POLICY_OWNER_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  name                     varchar2(128)                     /* Policy Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_POLICY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_POLICY_T" force as object
(
  vers_major               char(1),                  /* UDT major version # */
  vers_minor               char(1),                  /* UDT minor version # */
  name                     varchar2(128)                     /* Policy Name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_REALM_AUTH_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_REALM_AUTH_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  realm_name    varchar2(128)               /* name of database vault realm */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_REALM_MEMBER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_REALM_MEMBER_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  name          varchar2(128)               /* name of database vault realm */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_REALM_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_REALM_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  name          varchar2(128)               /* name of database vault realm */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_ROLE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_ROLE_T" force as object
(
  vers_major           char(1),                      /* UDT major version # */
  vers_minor           char(1),                      /* UDT minor version # */
  role                 varchar2(128)                           /* Role name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_RULE_SET_MEMBER_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_RULE_SET_MEMBER_T" force as object
(
  vers_major      char(1),                           /* UDT major version # */
  vers_minor      char(1),                           /* UDT minor version # */
  rule_set_name   varchar2(128)                         /* name of Rule Set */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_RULE_SET_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_RULE_SET_T" force as object
(
  vers_major      char(1),                           /* UDT major version # */
  vers_minor      char(1),                           /* UDT minor version # */
  rule_set_name   varchar2(128)                         /* name of Rule Set */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMMY_RULE_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMMY_RULE_T" force as object
(
  vers_major    char(1),                             /* UDT major version # */
  vers_minor    char(1),                             /* UDT minor version # */
  rule_name     varchar2(128)                               /* name of Rule */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_DUMPFILE_INFO
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMPFILE_INFO" FORCE
AS TABLE OF (sys.ku$_dumpfile_item)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_DUMPFILE_ITEM
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMPFILE_ITEM" FORCE IS OBJECT
        (
                item_code       NUMBER,           -- Identifies header item
                value           VARCHAR2(2048)    -- Text string value
        )
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_DUMPFILESET1010
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMPFILESET1010" FORCE
AS TABLE OF (sys.ku$_DumpFile1010)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_DUMPFILE1010
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_DUMPFILE1010" FORCE IS OBJECT
        (
                file_name           VARCHAR2(4000),   -- Fully-qualified name
                file_type           NUMBER,           -- 0=Disk, 1=Pipe, etc.
                file_size           NUMBER,           -- Its length in bytes
                file_bytes_written  NUMBER            -- Bytes written so far
        )
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_ERRORLINE
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ERRORLINE" FORCE AS OBJECT
        (       errorNumber     NUMBER,
                errorText       VARCHAR2(2000) )
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_ERRORLINES
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_ERRORLINES" FORCE AS TABLE OF (sys.ku$_ErrorLine)
NOT PERSISTABLE

/
--------------------------------------------------------
--  DDL for Type KU$_EXP_PKG_BODY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_EXP_PKG_BODY_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  base_obj_num  number,                                /* base object number */
  obj_num       number,                                     /* object number */
  type_num      number,                                       /* type number */
  schema_obj    ku$_schemaobj_t,                            /* schema object */
  source_lines  ku$_source_list_t,                           /* source lines */
  compiler_info ku$_switch_compiler_t
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_EXP_TYPE_BODY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_EXP_TYPE_BODY_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  base_obj_num  number,                                /* base object number */
  obj_num       number,                                     /* object number */
  schema_obj    ku$_schemaobj_t,                            /* schema object */
  source_lines  ku$_source_list_t,                          /* source lines */
  compiler_info ku$_switch_compiler_t
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_EXTLOC_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_EXTLOC_LIST_T" 
 force as table of (ku$_extloc_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_EXTLOC_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_EXTLOC_T" force as object
(
  obj_num       number,                          /* base table object number */
  position      number,                               /* this location index */
  dir           varchar2(128),                  /* location directory object */
  name          varchar2(4000)                              /* location name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_EXTTAB_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_EXTTAB_T" force as object
(
  obj_num       number,                          /* base table object number */
  default_dir   varchar2(128),                          /* default directory */
  type          varchar2(128),                         /* access driver type */
  nr_locations  number,                               /* number of locations */
  reject_limit  number,                                      /* reject limit */
  par_type      number,             /* access parameter type: blob=1, clob=2 */
  param_clob    clob,                      /* access parameters in clob form */
  property      number,            /* 0x01 all cols, 0x02 referenced columns */
  location      ku$_extloc_list_t                      /* external locations */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_FBA_PERIOD_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FBA_PERIOD_LIST_T" 
 force as table of (ku$_fba_period_t)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_FBA_PERIOD_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FBA_PERIOD_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  obj_num       number,                                        /* table obj# */
  periodname    varchar2(255),                                /* period name */
  flags         number,
  periodstart   varchar2(255),
  periodend     varchar2(255),
  spare         number
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_FBA_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FBA_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(2),                              /* UDT minor version # */
  obj_num       number,                                        /* table obj# */
  fa_num        number,                               /* flashback archive # */
  fa_name       varchar2(255)                      /* flashback archive name */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_FGA_POLICY_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FGA_POLICY_T" force as object
(
  vers_major    char(1),                              /* UDT major version # */
  vers_minor    char(1),                              /* UDT minor version # */
  obj_num       number,                              /* parent object number */
  name          varchar2(128),                             /* name of policy */
  ptxt          clob,                                    /* policy predicate */
  pfschema      varchar2(128),                    /* schema of event handler */
  ppname        varchar2(128),                         /* event package name */
  pfname        varchar2(128),                        /* event funciton name */
  pcol          ku$_fga_rel_col_list_t,              /* relevent column List */
  enable_flag   number,                         /* 0 = disabled, 1 = enabled */
  stmt_type     number,              /* statement type default is 1 = select */
  audit_trail   number,              /* audit trail 0 = DB_EXTENDED, 64 = DB */
  pcol_opt      number,           /* audit_column_options 0 = any, 128 = all */
  base_obj      ku$_schemaobj_t,                       /* base Schema object */
  powner        varchar2(128)                             /* owner of policy */
)
not persistable

/
--------------------------------------------------------
--  DDL for Type KU$_FGA_REL_COL_LIST_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FGA_REL_COL_LIST_T" 
 force as table of (ku$_fga_rel_col_t) not persistable;

/
--------------------------------------------------------
--  DDL for Type KU$_FGA_REL_COL_T
--------------------------------------------------------

  CREATE OR REPLACE NONEDITIONABLE TYPE "SYS"."KU$_FGA_REL_COL_T" force as object
(
    audit_column varchar2(128)
)
not persistable

/
