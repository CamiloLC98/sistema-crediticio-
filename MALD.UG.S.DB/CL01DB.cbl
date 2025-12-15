      ***********************************************************
      *                                                         *
      *   PROGRAMA BUSCAR CLIENTES DB CICS-DB2 SISTEMA CREDITOS *
      *                                                         *
      ***********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CL01DB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CLIENTES END-EXEC.

       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-VALIDAR-DATOS
           PERFORM 400-BUSCAR-CLIENTE.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-VALIDAR-DATOS.
           MOVE CR-OK     TO CR-CODIGO-ERROR 
           MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 

           EVALUATE TRUE 
               WHEN CR-TIPO-DOC = SPACES OR CR-TIPO-DOC = LOW-VALUES 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
               WHEN CR-NRO-DOC = SPACES OR CR-NRO-DOC = LOW-VALUE 
                    MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
           END-EVALUATE

           IF CR-CODIGO-ERROR NOT = CR-OK 
              PERFORM 600-RETORNAR-COMMAREA
           END-IF.

       400-BUSCAR-CLIENTE.
           MOVE CR-NRO-DOC TO CL-NUM-DOC 
           EXEC SQL
                SELECT  
                    ID_CLIENTE
                   ,ID_USUARIO_C
                   ,TIPO_DOC
                   ,NUM_DOC
                   ,NOMBRE
                   ,DIRECCION
                   ,TELEFONO
                   ,FEC_CREACION
                INTO   
                   :CL-ID-CLIENTE
                  ,:CL-ID-USUARIO-C
                  ,:CL-TIPO-DOC
                  ,:CL-NUM-DOC
                  ,:CL-NOMBRE
                  ,:CL-DIRECCION
                  ,:CL-TELEFONO
                  ,:CL-FEC-CREACION
                FROM   CLIENTES
                WHERE  NUM_DOC = :CL-NUM-DOC
           END-EXEC
           PERFORM 410-RESPUESTA-SQL.

       410-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                    MOVE SPACES TO CR-CLIENTE 

                    MOVE CL-ID-CLIENTE           TO CR-ID-CLIENTE 
                    MOVE CL-TIPO-DOC             TO CR-TIPO-DOC 
                    MOVE CL-NUM-DOC              TO CR-NRO-DOC 
                    MOVE CL-NOMBRE               TO CR-NOMBRE 
                    MOVE CL-DIRECCION            TO CR-DIRECCION 
                    MOVE CL-TELEFONO             TO CR-TELEFONO 
                    MOVE CL-FEC-CREACION(1:10)   TO CR-FECHA

                    MOVE CR-OK     TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 

                    PERFORM 600-RETORNAR-COMMAREA
               WHEN SQLCODE >= 100
                    MOVE CR-ERR-NO-ENCONTRADO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-NO-ENCONTRADO TO CR-MENSAJE-ERROR 

                    PERFORM 600-RETORNAR-COMMAREA
               WHEN OTHER 
                    MOVE CR-ERR-DESCONOCIDO TO CR-CODIGO-ERROR 
                    MOVE CR-MSG-DESCONOCIDO TO CR-MENSAJE-ERROR 
                    PERFORM 600-RETORNAR-COMMAREA
           END-EVALUATE.
           
                
       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA
           GOBACK.