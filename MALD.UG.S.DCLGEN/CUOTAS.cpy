      ******************************************************************
      * DCLGEN TABLE(CUOTAS)                                           *
      *        LIBRARY(MALD.UG.S.DCLGEN(CUOTAS))                       *
      *        ACTION(REPLACE)                                         *
      *        LANGUAGE(COBOL)                                         *
      *        NAMES(CL-)                                              *
      *        STRUCTURE(CL-CUOTAS)                                    *
      *        QUOTE                                                   *
      *        DBCSDELIM(NO)                                           *
      *        COLSUFFIX(YES)                                          *
      * ... IS THE DCLGEN COMMAND THAT MADE THE FOLLOWING STATEMENTS   *
      ******************************************************************
           EXEC SQL DECLARE CUOTAS TABLE
           ( ID_CUOTA                       INTEGER NOT NULL,
             ID_CREDITO                     INTEGER NOT NULL,
             NUM_CUOTA                      SMALLINT NOT NULL,
             FECHA_VENC                     DATE NOT NULL,
             FECHA_PAGO                     DATE,
             VALOR_CUOTA                    DECIMAL(15, 2) NOT NULL,
             INTERES                        DECIMAL(15, 2) NOT NULL,
             CAPITAL                        DECIMAL(15, 2) NOT NULL,
             PAGADO                         DECIMAL(15, 2),
             SALDO_CUOTA                    DECIMAL(15, 2) NOT NULL,
             SALDO_GLOBAL                   DECIMAL(15, 2) NOT NULL,
             ESTADO                         CHAR(1)
           ) END-EXEC.
      ******************************************************************
      * COBOL DECLARATION FOR TABLE CUOTAS                             *
      ******************************************************************
       01  CL-CUOTAS.
      *                       ID_CUOTA
           10 CL-ID-CUOTA          PIC S9(9) USAGE COMP.
      *                       ID_CREDITO
           10 CL-ID-CREDITO        PIC S9(9) USAGE COMP.
      *                       NUM_CUOTA
           10 CL-NUM-CUOTA         PIC S9(4) USAGE COMP.
      *                       FECHA_VENC
           10 CL-FECHA-VENC        PIC X(10).
      *                       FECHA_PAGO
           10 CL-FECHA-PAGO        PIC X(10).
      *                       VALOR_CUOTA
           10 CL-VALOR-CUOTA       PIC S9(13)V9(2) USAGE COMP-3.
      *                       INTERES
           10 CL-INTERES           PIC S9(13)V9(2) USAGE COMP-3.
      *                       CAPITAL
           10 CL-CAPITAL           PIC S9(13)V9(2) USAGE COMP-3.
      *                       PAGADO
           10 CL-PAGADO            PIC S9(13)V9(2) USAGE COMP-3.
      *                       SALDO_CUOTA
           10 CL-SALDO-CUOTA       PIC S9(13)V9(2) USAGE COMP-3.
      *                       SALDO_GLOBAL
           10 CL-SALDO-GLOBAL      PIC S9(13)V9(2) USAGE COMP-3.
      *                       ESTADO
           10 CL-ESTADO            PIC X(1).
      ******************************************************************
      * THE NUMBER OF COLUMNS DESCRIBED BY THIS DECLARATION IS 12      *
      ******************************************************************
