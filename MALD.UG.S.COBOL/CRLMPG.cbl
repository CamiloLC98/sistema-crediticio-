      *********************************************************
      *                                                       *
      *   PROGRAMA LISTADO MOROSOS CICS-DB2 SISTEMA CREDITOS  *      
      *                                                       *
      *********************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRLMPG.
       AUTHOR. CAMILO LOPEZ.

       ENVIRONMENT DIVISION. 
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 

       PROCEDURE DIVISION.
       0000-MAIN-LOGIC.
           PERFORM 1000-INICIO.


       1000-INICIO.
           EXEC CICS SEND MAP('CRLMMP')
                MAPONLY 
                ERASE 
                NOHANDLE 
           END-EXEC

           EXEC CICS RETURN 
           END-EXEC.     

       

