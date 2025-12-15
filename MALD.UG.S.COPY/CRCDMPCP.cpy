       01  CRCDMPI.
           02  FILLER PIC X(12).
           02  USUARIOL    COMP  PIC  S9(4).
           02  USUARIOF    PICTURE X.
           02  FILLER REDEFINES USUARIOF.
             03 USUARIOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  USUARIOI  PIC X(8).
           02  CC_CLIENL    COMP  PIC  S9(4).
           02  CC_CLIENF    PICTURE X.
           02  FILLER REDEFINES CC_CLIENF.
             03 CC_CLIENA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  CC_CLIENI  PIC X(10).
           02  DESTINOL    COMP  PIC  S9(4).
           02  DESTINOF    PICTURE X.
           02  FILLER REDEFINES DESTINOF.
             03 DESTINOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  DESTINOI  PIC X(30).
           02  MONTOL    COMP  PIC  S9(4).
           02  MONTOF    PICTURE X.
           02  FILLER REDEFINES MONTOF.
             03 MONTOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MONTOI  PIC X(10).
           02  PLZ_MSESL    COMP  PIC  S9(4).
           02  PLZ_MSESF    PICTURE X.
           02  FILLER REDEFINES PLZ_MSESF.
             03 PLZ_MSESA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  PLZ_MSESI  PIC X(3).
           02  TSA_ANULL    COMP  PIC  S9(4).
           02  TSA_ANULF    PICTURE X.
           02  FILLER REDEFINES TSA_ANULF.
             03 TSA_ANULA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  TSA_ANULI  PIC X(2).
           02  FCH_INIL    COMP  PIC  S9(4).
           02  FCH_INIF    PICTURE X.
           02  FILLER REDEFINES FCH_INIF.
             03 FCH_INIA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  FCH_INII  PIC X(10).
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
           02  MENSAJEL    COMP  PIC  S9(4).
           02  MENSAJEF    PICTURE X.
           02  FILLER REDEFINES MENSAJEF.
             03 MENSAJEA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MENSAJEI  PIC X(60).
       01  CRCDMPO REDEFINES CRCDMPI.
           02  FILLER PIC X(12).
           02  FILLER PICTURE X(3).
           02  USUARIOH    PICTURE X.
           02  USUARIOO  PIC X(8).
           02  FILLER PICTURE X(3).
           02  CC_CLIENH    PICTURE X.
           02  CC_CLIENO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  DESTINOH    PICTURE X.
           02  DESTINOO  PIC X(30).
           02  FILLER PICTURE X(3).
           02  MONTOH    PICTURE X.
           02  MONTOO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  PLZ_MSESH    PICTURE X.
           02  PLZ_MSESO  PIC X(3).
           02  FILLER PICTURE X(3).
           02  TSA_ANULH    PICTURE X.
           02  TSA_ANULO  PIC X(2).
           02  FILLER PICTURE X(3).
           02  FCH_INIH    PICTURE X.
           02  FCH_INIO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  FRC_PGOH    PICTURE X.
           02  FRC_PGOO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  SIS_AMORH    PICTURE X.
           02  SIS_AMORO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  MENSAJEH    PICTURE X.
           02  MENSAJEO  PIC X(60).
