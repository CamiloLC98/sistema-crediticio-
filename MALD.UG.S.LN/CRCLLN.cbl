      **********************************************************
      *                                                        *
      *   PROGRAMA CREAR CLIENTE LN CICS-DB2 SISTEMA CREDITOS  *    *
      *                                                        *
      **********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCLLN.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 

       COPY CRCLMPCP.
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
           PERFORM 400-CONSULTA-DB2.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.
        
       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.
        
       300-VALIDAR-DATOS.
             MOVE CR-OK TO CR-CODIGO-ERROR 
             MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 

             EVALUATE TRUE 
                WHEN CR-TIPO-DOC = SPACES OR CR-TIPO-DOC = LOW-VALUES 
                     MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                     MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
                WHEN CR-NRO-DOC = SPACES OR CR-NRO-DOC = LOW-VALUES 
                     MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                     MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR                    
                WHEN CR-NOMBRE = SPACES OR CR-NOMBRE = LOW-VALUES 
                     MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                     MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
                WHEN CR-DIRECCION = SPACES OR CR-DIRECCION = LOW-VALUES 
                     MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                     MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR  
                WHEN CR-TELEFONO = SPACES OR CR-TELEFONO = LOW-VALUES 
                     MOVE CR-ERR-VACIO TO CR-CODIGO-ERROR 
                     MOVE CR-MSG-VACIO TO CR-MENSAJE-ERROR 
           END-EVALUATE 

           IF CR-CODIGO-ERROR NOT = CR-OK 
              PERFORM 600-RETORNAR-COMMAREA   
           END-IF.           

       400-CONSULTA-DB2.
           EXEC CICS LINK
                     PROGRAM('CRCLDB')
                     COMMAREA(CR-COMMAREA)
                     LENGTH(LENGTH OF CR-COMMAREA)
           END-EXEC
           PERFORM 600-RETORNAR-COMMAREA.
           
       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA
           GOBACK.

              

