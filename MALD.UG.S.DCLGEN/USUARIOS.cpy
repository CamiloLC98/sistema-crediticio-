      ******************************************************************
      * DCLGEN TABLE(USUARIOS)                                         *
      *        LIBRARY(MALD.UG.S.DCLGEN(USUARIOS))                     *
      *        ACTION(REPLACE)                                         *
      *        LANGUAGE(COBOL)                                         *
      *        NAMES(CL-)                                              *
      *        STRUCTURE(CL-USUARIOS)                                  *
      *        QUOTE                                                   *
      *        DBCSDELIM(NO)                                           *
      *        COLSUFFIX(YES)                                          *
      * ... IS THE DCLGEN COMMAND THAT MADE THE FOLLOWING STATEMENTS   *
      ******************************************************************
           EXEC SQL DECLARE USUARIOS TABLE
           ( ID_USUARIO                     CHAR(8) NOT NULL,
             NOMBRE                         CHAR(50) NOT NULL,
             ROL                            CHAR(1),
             ESTADO                         CHAR(1),
             FECHA_HORA                     TIMESTAMP NOT NULL
           ) END-EXEC.
      ******************************************************************
      * COBOL DECLARATION FOR TABLE USUARIOS                           *
      ******************************************************************
       01  CL-USUARIOS.
      *                       ID_USUARIO
           10 CL-ID-USUARIO        PIC X(8).
      *                       NOMBRE
           10 CL-NOMBRE            PIC X(50).
      *                       ROL
           10 CL-ROL               PIC X(1).
      *                       ESTADO
           10 CL-ESTADO            PIC X(1).
      *                       FECHA_HORA
           10 CL-FECHA-HORA        PIC X(26).
      ******************************************************************
      * THE NUMBER OF COLUMNS DESCRIBED BY THIS DECLARATION IS 5       *
      ******************************************************************
