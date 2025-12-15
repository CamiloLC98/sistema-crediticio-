      ***********************************************************
      *                                                         *
      *   PROGRAMA CREAR CLIENTES DB CICS-DB2 SISTEMA CREDITOS  *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCDDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.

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
           PERFORM 300-VALIDAR-CLIENTE.
           
       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

           MOVE CR-USUARIO     TO CL-ID-USUARIO-C 
           MOVE CR-CC-CLIENTE  TO CL-NUM-DOC.

       300-VALIDAR-CLIENTE.
           EXEC SQL 
                SELECT NUM_DOC
                INTO   :CL-NUM-DOC
                FROM   CLIENTES
                WHERE  NUM_DOC = :CL-NUM-DOC
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       310-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                  MOVE CR-OK TO CR-CODIGO-ERROR 
                  MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                  PERFORM 600-RETORNAR-COMMAREA
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA 
               WHEN SQLCODE < 0 
                    MOVE CR-ERR-DB2 TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DB2 TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    PERFORM 600-RETORNAR-COMMAREA  
           END-EVALUATE.                                   

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA 
           GOBACK.


       


           
 


           


