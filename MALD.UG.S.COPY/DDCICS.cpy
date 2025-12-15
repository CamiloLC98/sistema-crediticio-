      *========================================================*
      *   COMMAREA - SISTEMA DE CREDITOS BANCARIOS (CRCOMA)    *
      *========================================================*
       01  CR-COMMAREA.
      *--------------------------------------------------------*
      *  SECCION COMUN - DATOS DE CONTROL Y TRAZABILIDAD
      *--------------------------------------------------------*
           03  CR-COMUN.
               05  CR-TRANSACCION        PIC X(4).
               05  CR-TERMINAL           PIC X(4).
               05  CR-USUARIO            PIC X(8).
               05  CR-PROGRAMA-RETORNO   PIC X(8).
               05  CR-PROXIMO-PROGRAMA   PIC X(8).
               05  CR-MENSAJE-ERROR      PIC X(80).
               05  CR-CODIGO-ERROR       PIC S9(4) COMP.

      *--------------------------------------------------------*
      *  SECCION MENU - DATOS DE ENTRADA DEL USUARIO
      *--------------------------------------------------------*
           03  CR-MENU.
               05  CR-ID-USUARIO         PIC X(8).
               05  CR-OPCION-SELECCION   PIC 9(1).

      *--------------------------------------------------------*
      *  SECCION CLIENTE
      *--------------------------------------------------------*
           03  CR-CLIENTE.
               05  CR-ID-CLIENTE         PIC 9(9).
               05  CR-TIPO-DOC           PIC X(2).
               05  CR-NRO-DOC            PIC X(10).
               05  CR-NOMBRE             PIC X(32).
               05  CR-DIRECCION          PIC X(29).
               05  CR-TELEFONO           PIC X(10).
               05  CR-FECHA              PIC X(10).
               05  FILLER                PIC X(80).

      *--------------------------------------------------------*
      *  SECCION CREDITO
      *--------------------------------------------------------*
           03  CR-CREDITO.
               05  CR-ID-CREDITO         PIC 9(4).
               05  CR-CC-CLIENTE         PIC X(10).
               05  CR-DESTINO            PIC X(30).
               05  CR-MONTO-X            PIC X(10).
               05  CR-PLAZO-X            PIC X(3).
               05  CR-TASA-X             PIC X(2).
               05  CR-FECHA-INI          PIC X(15).
               05  CR-FREQ-X             PIC X(1).
               05  CR-SIS-AMO            PIC X(1).
               05  CR-MONTO              PIC 9(10).
               05  CR-PLAZO              PIC 9(3).
               05  CR-TASA               PIC 9(2).
               05  CR-FREQ               PIC 9(1).
               05  CR-TT-INT             PIC X(10).
               05  CR-MO-CRD             PIC X(10).
               05  CR-TT-PGO             PIC X(10).
               05  CR-FCH-DES            PIC X(10).

      *--------------------------------------------------------*
      *  SECCION TABLA CUOTAS
      *--------------------------------------------------------*
           03 CR-TABLA-CUOTAS.
              05  CR-FILA1               PIC X(79).
              05  CR-FILA2               PIC X(79).
              05  CR-FILA3               PIC X(79).
              05  CR-FILA4               PIC X(79).
              05  CR-FILA5               PIC X(79).
              05  CR-FILA6               PIC X(79).
              05  CR-FILA7               PIC X(79).
              05  CR-FILA8               PIC X(79).
              05  CR-FILA9               PIC X(79).
              05  CR-FILA10              PIC X(79).
              05  CR-FILA11              PIC X(79).
              05  CR-FILA12              PIC X(79).
              05  CR-FILA13              PIC X(79).
              05  CR-FILA14              PIC X(79).
              05  CR-FILA15              PIC X(79).
              05  CR-FILA16              PIC X(79).
      *--------------------------------------------------------*
      *  SECCION CUOTA
      *--------------------------------------------------------*
           03  CR-CUOTA-T.
               04  CR-CUOTA OCCURS 16 TIMES.
                   05  CR-ID-CUOTA         PIC S9(9) USAGE COMP.
                   05  CR-ID-CREDITO-C     PIC S9(9) USAGE COMP.
                   05  CR-NUM-CUOTA        PIC S9(4) USAGE COMP.
                   05  CR-FECHA-VEN        PIC X(10).
                   05  CR-VALOR-CUOTA      PIC S9(13)V9(2) USAGE COMP-3.
                   05  CR-INTERESES        PIC S9(13)V9(2) USAGE COMP-3.
                   05  CR-CAPITAL          PIC S9(13)V9(2) USAGE COMP-3.
                   05  CR-PAGADO           PIC S9(13)V9(2) USAGE COMP-3.
                   05  CR-SALDO-GLOBAL     PIC S9(13)V9(2) USAGE COMP-3.
                   05  CR-ESTADO           PIC X(1).
               04  CR-TOTAL-CUOTAS         PIC 9(2). 
      *--------------------------------------------------------*
      *  SECCION PAGO
      *--------------------------------------------------------*
           03  CR-PAGO.
               05  CR-MONTO-PAGO         PIC S9(15)V99 COMP-3.
               05  CR-SALDO-CUOTA        PIC 9(12).
               05  CR-FORMA-PAGO         PIC X(10).
               05  CR-FECHA-PAGO-ING     PIC X(10).
               05  CR-HORA-PAGO-ING      PIC X(8).

      *--------------------------------------------------------*
      *   RELLENO
      *--------------------------------------------------------*
           03 CR-RELLENO.
              05  FILLER                 PIC X(5000).

      *========================================================*
      *   FIN COMMAREA SISTEMA DE CREDITOS BANCARIOS           *
      *========================================================*
