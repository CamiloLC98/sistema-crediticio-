//VENCTS  JOB (),'IBMUSER',NOTIFY=&SYSUID,
//             MSGCLASS=Q,CLASS=A,MSGLEVEL=(1,1)
//*---------------------------------------------------------------------
//*  JCL QUE EJECUTA EL PGM COBOL-DB2 VENCTS BATCH
//*---------------------------------------------------------------------
//GO      EXEC PGM=IKJEFT01,REGION=4M
//STEPLIB  DD  DSN=MALD.UG.S.LOAD,DISP=SHR
//         DD  DSN=DSN910.SDSNLOAD,DISP=SHR
//         DD  DSN=DSN910.DB9G.SDSNEXIT,DISP=SHR
//SYSPRINT DD SYSOUT=*
//SYSTSPRT DD SYSOUT=*
//SYSTSIN  DD *
  DSN SYSTEM(DB9G)
  RUN PROGRAM(VENCTS) PLAN(CRPLAN)
  END
/*

