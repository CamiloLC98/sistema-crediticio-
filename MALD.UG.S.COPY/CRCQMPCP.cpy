       01  CRCQMPI.
           02  FILLER PIC X(12).
           02  USUARIOL    COMP  PIC  S9(4).
           02  USUARIOF    PICTURE X.
           02  FILLER REDEFINES USUARIOF.
             03 USUARIOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  USUARIOI  PIC X(8).
           02  ID_CRDTOL    COMP  PIC  S9(4).
           02  ID_CRDTOF    PICTURE X.
           02  FILLER REDEFINES ID_CRDTOF.
             03 ID_CRDTOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  ID_CRDTOI  PIC X(4).
           02  FECHA_IL    COMP  PIC  S9(4).
           02  FECHA_IF    PICTURE X.
           02  FILLER REDEFINES FECHA_IF.
             03 FECHA_IA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  FECHA_II  PIC X(10).
           02  DESTINOL    COMP  PIC  S9(4).
           02  DESTINOF    PICTURE X.
           02  FILLER REDEFINES DESTINOF.
             03 DESTINOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  DESTINOI  PIC X(32).
           02  MONTOL    COMP  PIC  S9(4).
           02  MONTOF    PICTURE X.
           02  FILLER REDEFINES MONTOF.
             03 MONTOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MONTOI  PIC X(10).
           02  TSA_ANULL    COMP  PIC  S9(4).
           02  TSA_ANULF    PICTURE X.
           02  FILLER REDEFINES TSA_ANULF.
             03 TSA_ANULA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  TSA_ANULI  PIC X(2).
           02  PLZ_MSESL    COMP  PIC  S9(4).
           02  PLZ_MSESF    PICTURE X.
           02  FILLER REDEFINES PLZ_MSESF.
             03 PLZ_MSESA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  PLZ_MSESI  PIC X(3).
           02  FRC_PGOL    COMP  PIC  S9(4).
           02  FRC_PGOF    PICTURE X.
           02  FILLER REDEFINES FRC_PGOF.
             03 FRC_PGOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  FRC_PGOI  PIC X(1).
           02  SIS_AMORL    COMP  PIC  S9(4).
           02  SIS_AMORF    PICTURE X.
           02  FILLER REDEFINES SIS_AMORF.
             03 SIS_AMORA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  SIS_AMORI  PIC X(1).
           02  ESTADOL    COMP  PIC  S9(4).
           02  ESTADOF    PICTURE X.
           02  FILLER REDEFINES ESTADOF.
             03 ESTADOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  ESTADOI  PIC X(1).
           02  MENSAJEL    COMP  PIC  S9(4).
           02  MENSAJEF    PICTURE X.
           02  FILLER REDEFINES MENSAJEF.
             03 MENSAJEA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MENSAJEI  PIC X(48).
       01  CRCQMPO REDEFINES CRCQMPI.
           02  FILLER PIC X(12).
           02  FILLER PICTURE X(3).
           02  USUARIOH    PICTURE X.
           02  USUARIOO  PIC X(8).
           02  FILLER PICTURE X(3).
           02  ID_CRDTOH    PICTURE X.
           02  ID_CRDTOO  PIC X(4).
           02  FILLER PICTURE X(3).
           02  FECHA_IH    PICTURE X.
           02  FECHA_IO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  DESTINOH    PICTURE X.
           02  DESTINOO  PIC X(32).
           02  FILLER PICTURE X(3).
           02  MONTOH    PICTURE X.
           02  MONTOO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  TSA_ANULH    PICTURE X.
           02  TSA_ANULO  PIC X(2).
           02  FILLER PICTURE X(3).
           02  PLZ_MSESH    PICTURE X.
           02  PLZ_MSESO  PIC X(3).
           02  FILLER PICTURE X(3).
           02  FRC_PGOH    PICTURE X.
           02  FRC_PGOO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  SIS_AMORH    PICTURE X.
           02  SIS_AMORO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  ESTADOH    PICTURE X.
           02  ESTADOO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  MENSAJEH    PICTURE X.
           02  MENSAJEO  PIC X(48).
