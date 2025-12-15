//MOROSOS  JOB CMOROSOS,'CAMILO LOPEZ',NOTIFY=&SYSUID,MSGCLASS=Q,
//  CLASS=A,MSGLEVEL=(1,1),REGION=0M
//*=============================================================*
//*                 OBTENER CUOTAS MOROSAS                      *
//*=============================================================*
//*=============================================================*
//*         SPTEP1:OBTENER TODAS LAS CUOTAS VENCIDAS            *
//*=============================================================*
//SPTEP1   EXEC PGM=SORT
//SORTIN   DD DSN=SISTEMA.REPORTES.CUOTAS,DISP=SHR
//VENCIDAS DD DSN=SISTEMA.REPORTES.VENCIDAS,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(TRK,(5,2),RLSE),
//            DCB=(DSORG=PS,RECFM=FB,LRECL=200,BLKSIZE=0)
//SYSIN    DD *
  OPTION COPY
  INCLUDE COND=(103,1,CH,EQ,C'V')
  OUTFIL FNAMES=VENCIDAS
/*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*=============================================================*
//*         SPTEP2:AGRUPAR CUOTAS VENCIDAS POR ID_CREDTIO       *
//*=============================================================*
//SPTEP2   EXEC PGM=SORT
//SORTIN   DD DSN=SISTEMA.REPORTES.VENCIDAS,DISP=SHR
//CREDITOV  DD DSN=SISTEMA.REPORTES.CREDITOV,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(TRK,(5,2),RLSE),
//            DCB=(DSORG=PS,RECFM=FB,LRECL=201,BLKSIZE=0)
//SYSIN    DD *
* ---------------------------------------------------------------------
* agrupar las cuotas por ID_CREDITO que se encuentra en 7:4 acendentem
* ---------------------------------------------------------------------
  SORT FIELDS=(7,4,CH,A)
* ---------------------------------------------------------------------
* copiar desde la posicion 1 hasta la 105, en la 106 poner un 1 para
* sumar las cuotas por ID_CREDITO
* ---------------------------------------------------------------------
  INREC BUILD=(1:1,105,106:C'1',107:94X)
* ---------------------------------------------------------------------
* sumar el 1 que esta en la posicion 106
* ---------------------------------------------------------------------
  SUM FIELDS=(106,1,ZD)
* ---------------------------------------------------------------------
* filtrar con include los ID_CREDITO que la suma sea >= 3 luego armar
* la salida con outrec, en 7:4-1:4 ira el ID_CREDITO y en 106:1-7:1 la
* suma de cuotas.
* ---------------------------------------------------------------------
  OUTFIL FNAMES=CREDITOV,
         INCLUDE=(106,1,ZD,GE,3),
         OUTREC=(7,4,
                2X,
                106,1,ZD,
                193X)
/*       
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*=============================================================*
//*         SPTEP3:OBTENER LA SUMA DE LAS CUOTAS POR ID_CREDITO *
//*=============================================================*
//* //SPTEP3   EXEC PGM=SORT
//* //SORTIN   DD DSN=SISTEMA.REPORTES.VENCIDAS,DISP=SHR
//* //SUMA     DD DSN=SISTEMA.REPORTES.TOTALC,
//* //            DISP=(NEW,CATLG,DELETE),
//* //            SPACE=(TRK,(5,2),RLSE),
//* //            DCB=(DSORG=PS,RECFM=FBA,LRECL=133,BLKSIZE=0)
//* //SYSIN    DD *
//*   SORT FIELDS=(7,4,CH,A)
//*   OMIT COND=(1,9,CH,EQ,C'REGISTROS')
//*   SUM FIELDS=(31,10,ZD)
//*   OUTREC BUILD=(7,4,
//*                 2X,
//*                 31,10,ZD,EDIT=(TT.TTT.TTT.TT,DD),
//*                 116X)
//*   OUTFIL FNAMES=SUMA,
//*          HEADER1=('REPORTE DE SUMA DE CUOTAS POR ID_CREDITO'),
//*          HEADER2=('FECHA DE PROCESO: ',&DATE,' ',&TIME),
//*          TRAILER1=('FIN DEL REPORTE - TOTAL REGISTROS: ',
//*                     COUNT=(M11,LENGTH=8))
//* /*
//* //SYSOUT   DD SYSOUT=*
//* //SYSPRINT DD SYSOUT=*


