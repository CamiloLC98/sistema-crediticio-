      ******************************************************************
      * DCLGEN TABLE(CLIENTES)                                         *
      *        LIBRARY(MALD.UG.S.DCLGEN(CLIENTES))                     *
      *        ACTION(REPLACE)                                         *
      *        LANGUAGE(COBOL)                                         *
      *        NAMES(CL-)                                              *
      *        STRUCTURE(CL-CLIENTES)                                  *
      *        QUOTE                                                   *
      *        DBCSDELIM(NO)                                           *
      *        COLSUFFIX(YES)                                          *
      * ... IS THE DCLGEN COMMAND THAT MADE THE FOLLOWING STATEMENTS   *
      ******************************************************************
           EXEC SQL DECLARE CLIENTES TABLE
           ( ID_CLIENTE                     INTEGER NOT NULL,
             ID_USUARIO_C                   CHAR(8),
             TIPO_DOC                       CHAR(2) NOT NULL,
             NUM_DOC                        CHAR(10) NOT NULL,
             NOMBRE                         CHAR(50) NOT NULL,
             DIRECCION                      CHAR(50) NOT NULL,
             TELEFONO                       CHAR(10) NOT NULL,
             FEC_CREACION                   TIMESTAMP NOT NULL
           ) END-EXEC.
      ******************************************************************
      * COBOL DECLARATION FOR TABLE CLIENTES                           *
      ******************************************************************
       01  CL-CLIENTES.
      *                       ID_CLIENTE
           10 CL-ID-CLIENTE        PIC S9(9) USAGE COMP.
      *                       ID_USUARIO_C
           10 CL-ID-USUARIO-C      PIC X(8).
      *                       TIPO_DOC
           10 CL-TIPO-DOC          PIC X(2).
      *                       NUM_DOC
           10 CL-NUM-DOC           PIC X(10).
      *                       NOMBRE
           10 CL-NOMBRE            PIC X(50).
      *                       DIRECCION
           10 CL-DIRECCION         PIC X(50).
      *                       TELEFONO
           10 CL-TELEFONO          PIC X(10).
      *                       FEC_CREACION
           10 CL-FEC-CREACION      PIC X(26).
      ******************************************************************
      * THE NUMBER OF COLUMNS DESCRIBED BY THIS DECLARATION IS 8       *
      ******************************************************************
