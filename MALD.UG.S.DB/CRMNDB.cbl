      *****************************************************
      *                                                   *
      *   PROGRAMA MENU DB CICS-DB2 SISTEMA CREDITOS      *
      *                                                   *
      *****************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRMNDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE USUARIOS END-EXEC.

       01 DB2-ERROR.
          05 DB2-SQLCODE              PIC S9(9).
          05 DB2-SQLCODE-Z            PIC -ZZZZZZZZ9.
          05 DB2-ERROR-MSG.
             06 DB2-ERR-MSG           PIC X(40).
             06 DB2-ERR-CODE          PIC X(20). 

       COPY CRMNMPCP.
       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-CONSULTA-DB2.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-CONSULTA-DB2.
           MOVE CR-USUARIO TO CL-ID-USUARIO 
           EXEC SQL
                SELECT ID_USUARIO
                INTO   :CL-ID-USUARIO
                FROM   USUARIOS
                WHERE  ID_USUARIO = :CL-ID-USUARIO
           END-EXEC

           IF SQLCODE = 0
              MOVE CR-OK TO CR-CODIGO-ERROR 
              MOVE CR-COMMAREA TO DFHCOMMAREA 
              GOBACK 
           ELSE
              PERFORM 999-FALLO-FICHERO 
           END-IF.

       999-FALLO-FICHERO.
           IF SQLCODE >= 100
              MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR
              MOVE CR-COMMAREA TO DFHCOMMAREA 
              GOBACK 
           ELSE
              MOVE CR-ERR-DB2 TO CR-CODIGO-ERROR
              MOVE CR-COMMAREA TO DFHCOMMAREA 
              GOBACK
           END-IF.



                    