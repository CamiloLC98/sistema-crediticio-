      *************************************************************
      *                                                           *
      *   PROGRAMA CREAR CRONOGRAMA LN CICS-DB2 SISTEMA CREDITOS  *    
      *                                                           *
      *************************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRPALN.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 

       COPY CRCCMPCP.
       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).

       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-CONSULTAR-CUOTA.

       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.
              
       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-CONSULTAR-CUOTA.
           EXEC CICS LINK
                     PROGRAM('CRPADB')
                     COMMAREA(CR-COMMAREA)
           END-EXEC

           PERFORM 600-RETORNAR-COMMAREA.

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA
           GOBACK.
              


 