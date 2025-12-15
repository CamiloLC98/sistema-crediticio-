      ************************************************************
      *                                                           *
      *   PROGRAMA CONSULTAR CREDITO DB CICS-DB2 SISTEMA CREDITOS *
      *                                                           *
      *************************************************************
       IDENTIFICATION DIVISION. 

       PROGRAM-ID. CRCQDB.
       AUTHOR. CAMILO LOPEZ.


       ENVIRONMENT DIVISION. 
       CONFIGURATION SECTION. 
       SPECIAL-NAMES. 
           DECIMAL-POINT IS COMMA.
       DATA DIVISION. 
       WORKING-STORAGE SECTION. 
           EXEC SQL INCLUDE SQLCA END-EXEC.
           EXEC SQL INCLUDE CREDITOS END-EXEC.

       01  WS-MASCARA.
           05 Z-MONTO       PIC ZZ.ZZZ.ZZ9,99.
           05 Z-PLAZO       PIC ZZ9.

       COPY DFHAID. 
       COPY DDCICS.
       COPY CRERRORS.

       LINKAGE SECTION. 
       01 DFHCOMMAREA      PIC X(7738).


       PROCEDURE DIVISION.
       000-MAIN-LOGIC.
           PERFORM 100-INICIO
           PERFORM 200-RECIBIR-COMMAREA
           PERFORM 300-BUSCAR-CREDITO.
           
       100-INICIO.
           MOVE SPACES TO CR-COMMAREA.

       200-RECIBIR-COMMAREA.
           MOVE DFHCOMMAREA TO CR-COMMAREA.

       300-BUSCAR-CREDITO.
           MOVE CR-ID-CREDITO TO CC-ID-CREDITO 
           EXEC SQL 
                SELECT  ID_CREDITO
                       ,ID_CLIENTE
                       ,ID_USUARIO_CR
                       ,FECHA_INICIO
                       ,DESTINO
                       ,MONTO
                       ,PLAZO_MESES
                       ,TASA_ANUAL
                       ,FRECUENCIA_PAGO
                       ,SISTEMA_AMORTIZACION
                       ,FECHA_DESEMBOLSO
                       ,ESTADO
                       ,FEC_CREACION
                INTO   :CC-ID-CREDITO
                      ,:CC-ID-CLIENTE
                      ,:CC-ID-USUARIO-CR
                      ,:CC-FECHA-INICIO
                      ,:CC-DESTINO
                      ,:CC-MONTO
                      ,:CC-PLAZO-MESES
                      ,:CC-TASA-ANUAL
                      ,:CC-FRECUENCIA-PAGO
                      ,:CC-SISTEMA-AMORTIZACION
                      ,:CC-FECHA-DESEMBOLSO
                      ,:CC-ESTADO
                      ,:CC-FEC-CREACION
                FROM   CREDITOS
                WHERE  ID_CREDITO = :CC-ID-CREDITO
           END-EXEC
           PERFORM 310-RESPUESTA-SQL.

       310-RESPUESTA-SQL.
           EVALUATE TRUE 
               WHEN SQLCODE = 0
                  MOVE CR-OK TO CR-CODIGO-ERROR 
                  MOVE CR-MSG-OK TO CR-MENSAJE-ERROR 
                  PERFORM 320-MOVER-DATOS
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

       320-MOVER-DATOS.
           MOVE CC-FEC-CREACION(1:10)     TO CR-FECHA-INI 
           MOVE CC-DESTINO                TO CR-DESTINO 

           MOVE CC-MONTO                  TO Z-MONTO 
           MOVE Z-MONTO                   TO CR-MONTO-X 

           MOVE CC-TASA-ANUAL             TO CR-TASA 

           MOVE CC-PLAZO-MESES            TO Z-PLAZO 
           MOVE Z-PLAZO                   TO CR-PLAZO-X 
           
           MOVE CC-FRECUENCIA-PAGO        TO CR-FREQ 
           MOVE CC-SISTEMA-AMORTIZACION   TO CR-SIS-AMO 
           MOVE CC-ESTADO                 TO CR-FREQ-X.
      *    EN MOVE CC-ESTADO TO CR-FREQ-X SE MUEVE POR QUE EN DDCICS NO 
      *    HAY VARIABLE CR-ESTADO                                 

       600-RETORNAR-COMMAREA.
           MOVE CR-COMMAREA TO DFHCOMMAREA 
           GOBACK.


       


           
 


           


