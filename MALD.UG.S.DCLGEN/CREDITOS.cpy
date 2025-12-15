      ******************************************************************
      * DCLGEN TABLE(CREDITOS)                                         *
      *        LIBRARY(MALD.UG.S.DCLGEN(CREDITOS))                     *
      *        ACTION(REPLACE)                                         *
      *        LANGUAGE(COBOL)                                         *
      *        NAMES(CC-)                                              *
      *        STRUCTURE(CC-CREDITOS)                                  *
      *        QUOTE                                                   *
      *        DBCSDELIM(NO)                                           *
      *        COLSUFFIX(YES)                                          *
      * ... IS THE DCLGEN COMMAND THAT MADE THE FOLLOWING STATEMENTS   *
      ******************************************************************
           EXEC SQL DECLARE CREDITOS TABLE
           ( ID_CREDITO                     INTEGER NOT NULL,
             ID_CLIENTE                     INTEGER NOT NULL,
             ID_USUARIO_CR                  CHAR(8) NOT NULL,
             FECHA_INICIO                   DATE NOT NULL,
             FECHA_DESEMBOLSO               DATE,
             DESTINO                        CHAR(30),
             MONTO                          DECIMAL(15, 2) NOT NULL,
             PLAZO_MESES                    SMALLINT NOT NULL,
             TASA_ANUAL                     DECIMAL(5, 2) NOT NULL,
             FRECUENCIA_PAGO                CHAR(1) NOT NULL,
             SISTEMA_AMORTIZACION           CHAR(1) NOT NULL,
             SALDO_ACTUAL                   DECIMAL(15, 2) NOT NULL,
             INTERES_ACUMULADO              DECIMAL(15, 2),
             ESTADO                         CHAR(1),
             FECHA_CIERRE                   DATE,
             FEC_CREACION                   TIMESTAMP NOT NULL
           ) END-EXEC.
      ******************************************************************
      * COBOL DECLARATION FOR TABLE CREDITOS                           *
      ******************************************************************
       01  CC-CREDITOS.
      *                       ID_CREDITO
           10 CC-ID-CREDITO        PIC S9(9) USAGE COMP.
      *                       ID_CLIENTE
           10 CC-ID-CLIENTE        PIC S9(9) USAGE COMP.
      *                       ID_USUARIO_CR
           10 CC-ID-USUARIO-CR     PIC X(8).
      *                       FECHA_INICIO
           10 CC-FECHA-INICIO      PIC X(10).
      *                       FECHA_DESEMBOLSO
           10 CC-FECHA-DESEMBOLSO  PIC X(10).
      *                       DESTINO
           10 CC-DESTINO           PIC X(30).
      *                       MONTO
           10 CC-MONTO             PIC S9(13)V9(2) USAGE COMP-3.
      *                       PLAZO_MESES
           10 CC-PLAZO-MESES       PIC S9(4) USAGE COMP.
      *                       TASA_ANUAL
           10 CC-TASA-ANUAL        PIC S9(3)V9(2) USAGE COMP-3.
      *                       FRECUENCIA_PAGO
           10 CC-FRECUENCIA-PAGO   PIC X(1).
      *                       SISTEMA_AMORTIZACION
           10 CC-SISTEMA-AMORTIZACION
              PIC X(1).
      *                       SALDO_ACTUAL
           10 CC-SALDO-ACTUAL      PIC S9(13)V9(2) USAGE COMP-3.
      *                       INTERES_ACUMULADO
           10 CC-INTERES-ACUMULADO
              PIC S9(13)V9(2) USAGE COMP-3.
      *                       ESTADO
           10 CC-ESTADO            PIC X(1).
      *                       FECHA_CIERRE
           10 CC-FECHA-CIERRE      PIC X(10).
      *                       FEC_CREACION
           10 CC-FEC-CREACION      PIC X(26).
      ******************************************************************
      * THE NUMBER OF COLUMNS DESCRIBED BY THIS DECLARATION IS 16      *
      ******************************************************************
