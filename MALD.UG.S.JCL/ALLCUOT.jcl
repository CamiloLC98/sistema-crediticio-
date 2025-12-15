//ALLCUOT  JOB (),'IBMUSER',NOTIFY=&SYSUID,
//             MSGCLASS=Q,CLASS=A,MSGLEVEL=(1,1)
//*---------------------------------------------------------------------
//*   SI EXISTE EL FICHERO MALD.UG.S.SALIDA LO BORRA
//*---------------------------------------------------------------------
//* //DELFILE EXEC PGM=IEFBR14
//* //SCUOTAS DD DSN=MALD.UG.S.SALIDA,
//* //          DISP=(MOD,DELETE,DELETE)
//*---------------------------------------------------------------------
//*  JCL QUE EJECUTA EL PGM COBOL-DB2 GETCTS
//*---------------------------------------------------------------------
//GO      EXEC PGM=IKJEFT01,REGION=4M
//STEPLIB  DD  DSN=MALD.UG.S.LOAD,DISP=SHR
//         DD  DSN=DSN910.SDSNLOAD,DISP=SHR
//         DD  DSN=DSN910.DB9G.SDSNEXIT,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSTSPRT DD SYSOUT=*
//SYSTSIN  DD *
  DSN SYSTEM(DB9G)
  RUN PROGRAM(GETCTS) PLAN(CRPLAN)
  END
/*
//SYSUDUMP DD SYSOUT=*
//CEEDUMP  DD SYSOUT=*
//SCUOTAS  DD  DSN=SISTEMA.REPORTES.CUOTAS,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(1,1),RLSE),
//             DCB=(DSORG=PS,RECFM=FB,LRECL=200,BLKSIZE=0)
//SCREDITO DD  DSN=SISTEMA.REPORTES.CREDITOS,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(1,1),RLSE),
//             DCB=(DSORG=PS,RECFM=FB,LRECL=200,BLKSIZE=0)
//SCLIENTE DD  DSN=SISTEMA.REPORTES.CLIENTES,
//             DISP=(NEW,CATLG,DELETE),
//             SPACE=(TRK,(1,1),RLSE),
//             DCB=(DSORG=PS,RECFM=FB,LRECL=200,BLKSIZE=0)