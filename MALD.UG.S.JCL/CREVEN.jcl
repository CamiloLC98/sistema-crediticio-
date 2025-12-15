//CREDVEN  JOB CMOROSOS,'CAMILO LOPEZ',NOTIFY=&SYSUID,MSGCLASS=Q,
//  CLASS=A,MSGLEVEL=(1,1),REGION=0M
//*=============================================================*
//*                 OBTENER CREDITOS DE ALTO RIESGO             *
//*=============================================================*
//*---------------------------------------------------------------------
//*   SI EXISTE EL FICHERO SISTEMA.REGISTRO.MARCA LO BORRA
//*---------------------------------------------------------------------
//* //DELFILE  EXEC PGM=IEFBR14
//* //SCUOTAS  DD   DSN=SISTEMA.REGISTRO.MARCA,
//* //              DISP=(MOD,DELETE,DELETE)
//*====================================================================*
//* SPTEP1:AGREGAR MARCADORES A TODAS LAS CUOTAS PARA SER CLACIFICADAS *
//*        Y SUMADAS POR ID_CREDITO Y POR P,V,C                        *         
//*====================================================================*
//SPTEP1   EXEC PGM=SORT
//SORTIN   DD DSN=SISTEMA.REPORTES.CUOTAS,DISP=SHR
//MARCA    DD DSN=SISTEMA.REPORTES.MARCA,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(TRK,(5,2),RLSE),
//            DCB=(DSORG=PS,RECFM=FB,LRECL=42,BLKSIZE=0)
//SYSIN    DD *
* ---------------------------------------------------------------------
* ORDENAR CUOTAS POR ID_CREDITO ACENDENTEMENTE
* ---------------------------------------------------------------------
  SORT FIELDS=(7,4,CH,A)
* ---------------------------------------------------------------------
* OMITIR LA ULTIMA FILA
* ---------------------------------------------------------------------
  OMIT COND=(1,9,CH,EQ,C'REGISTROS')
* ---------------------------------------------------------------------
* AGREGAR 01 EN LA FILA DONDE SE CUMPLA P,C,V PARA SUMAR POR TIPO
* ---------------------------------------------------------------------
  INREC IFTHEN=(WHEN=INIT,OVERLAY=(106:C'00',108:C'00',110:C'00')), 
        IFTHEN=(WHEN=(103,1,CH,EQ,C'P'),OVERLAY=(106:C'01')),
        IFTHEN=(WHEN=(103,1,CH,EQ,C'C'),OVERLAY=(108:C'01')),
        IFTHEN=(WHEN=(103,1,CH,EQ,C'V'),OVERLAY=(110:C'01'))
* ---------------------------------------------------------------------
* SUMAR CUOTAS POR ID_CREDITO Y POR P,C,V 
* ---------------------------------------------------------------------
  SUM FIELDS=(106,2,ZD,
              108,2,ZD,
              110,2,ZD)
* ---------------------------------------------------------------------
* CREAR DATASET DE SALIDA.
* ---------------------------------------------------------------------
  OUTFIL FNAMES=MARCA,
         OUTREC=(7,4,
                 2X,
                 106,2,ZD,
                 2X,
                 108,2,ZD,
                 2X,
                 110,2,ZD,
                 23X)
/*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*====================================================================*
//*     OBTENER ID_CLIENTE, MONTO, DESTINO DE CREDITOS                 *
//*====================================================================*
//SPTEP2   EXEC PGM=SORT
//MARCA    DD DSN=SISTEMA.REPORTES.MARCA,DISP=SHR
//SORTIN   DD DSN=SISTEMA.REPORTES.CREDITOS,DISP=SHR
//SORTOUT  DD DSN=SISTEMA.REPORTES.CRED,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(TRK,(5,2),RLSE),
//            DCB=(DSORG=PS,RECFM=FB,LRECL=42,BLKSIZE=0)
//SYSIN    DD *
  OMIT COND=(1,9,CH,EQ,C'REGISTROS')
  OUTREC BUILD=(1,4,
                2X,
                7,4,
                2X,
                75,10,
                2X,
                43,18)
  
  SORT FIELDS=(1,4,CH,A)
/*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//*====================================================================*
//*     UNIR CRED CON MARCA                                            *
//*====================================================================*
//SPTEP3   EXEC PGM=SORT
//A        DD DSN=SISTEMA.REPORTES.MARCA,DISP=SHR
//B        DD DSN=SISTEMA.REPORTES.CRED,DISP=SHR
//SORTOUT  DD DSN=SISTEMA.REPORTES.CRMA,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(TRK,(5,2),RLSE),
//            DCB=(DSORG=PS,RECFM=FB,LRECL=200,BLKSIZE=0)
//SYSIN    DD *
  OPTION COPY
  INREC IFTHEN=(WHEN=INIT,
                IFDDNAME=A,OVERLAY=(44:C'A'),
                IFDDNAME=B,OVERLAY=(44:C'B'),
                BUILD=(1,4,44,1,1,6))
/*
//SYSOUT   DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
  
