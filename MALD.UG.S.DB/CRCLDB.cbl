      ***********************************************************
      *                                                         *
      *   PROGRAMA CREAR CLIENTES DB CICS-DB2 SISTEMA CREDITOS  *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCLDB.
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
           PERFORM 400-GUARDAR-CLIENTE.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

           MOVE CR-USUARIO     TO CL-ID-USUARIO-C 
           MOVE CR-TIPO-DOC    TO CL-TIPO-DOC 
           MOVE CR-NRO-DOC     TO CL-NUM-DOC 
           MOVE CR-NOMBRE      TO CL-NOMBRE 
           MOVE CR-DIRECCION   TO CL-DIRECCION 
           MOVE CR-TELEFONO    TO CL-TELEFONO.

       300-VALIDAR-CLIENTE.
           EXEC SQL 
                SELECT NUM_DOC
                INTO   :CL-NUM-DOC
                FROM   CLIENTES
                WHERE  NUM_DOC = :CL-NUM-DOC
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       400-GUARDAR-CLIENTE.
           EXEC SQL
                INSERT INTO CLIENTES(
                    ID_USUARIO_C
                   ,TIPO_DOC
                   ,NUM_DOC
                   ,NOMBRE
                   ,DIRECCION
                   ,TELEFONO
                   ,FEC_CREACION
                ) VALUES (
                    :CL-ID-USUARIO-C
                   ,:CL-TIPO-DOC
                   ,:CL-NUM-DOC
                   ,:CL-NOMBRE
                   ,:CL-DIRECCION
                   ,:CL-TELEFONO
                   ,CURRENT TIMESTAMP 
                )
           END-EXEC
           PERFORM 410-RESPUESTA-SQL.

       310-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                  MOVE CR-ERR-DUPLICADO TO CR-CODIGO-ERROR 
                  MOVE CR-MSG-DUPLICADO TO CR-MENSAJE-ERROR 
                  PERFORM 600-RETORNAR-COMMAREA
               WHEN SQLCODE >= 100
                    CONTINUE
               WHEN SQLCODE < 0 
                    MOVE CR-ERR-DB2 TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DB2 TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR
                    PERFORM 600-RETORNAR-COMMAREA  
           END-EVALUATE.  

       410-RESPUESTA-SQL.
           EVALUATE SQLCODE
               WHEN 0 
                    MOVE CR-OK TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
               WHEN 100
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


       


           
 


           


