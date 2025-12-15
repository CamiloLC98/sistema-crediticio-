       01  CL01MPI.
           02  FILLER PIC X(12).
           02  USUARIOL    COMP  PIC  S9(4).
           02  USUARIOF    PICTURE X.
           02  FILLER REDEFINES USUARIOF.
             03 USUARIOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  USUARIOI  PIC X(8).
           02  TIPO_DOCL    COMP  PIC  S9(4).
           02  TIPO_DOCF    PICTURE X.
           02  FILLER REDEFINES TIPO_DOCF.
             03 TIPO_DOCA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  TIPO_DOCI  PIC X(2).
           02  NUM_DOCL    COMP  PIC  S9(4).
           02  NUM_DOCF    PICTURE X.
           02  FILLER REDEFINES NUM_DOCF.
             03 NUM_DOCA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  NUM_DOCI  PIC X(10).
           02  NOMBREL    COMP  PIC  S9(4).
           02  NOMBREF    PICTURE X.
           02  FILLER REDEFINES NOMBREF.
             03 NOMBREA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  NOMBREI  PIC X(32).
           02  DRECCIONL    COMP  PIC  S9(4).
           02  DRECCIONF    PICTURE X.
           02  FILLER REDEFINES DRECCIONF.
             03 DRECCIONA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  DRECCIONI  PIC X(32).
           02  TELEFONOL    COMP  PIC  S9(4).
           02  TELEFONOF    PICTURE X.
           02  FILLER REDEFINES TELEFONOF.
             03 TELEFONOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  TELEFONOI  PIC X(10).
           02  DCUMENTOL    COMP  PIC  S9(4).
           02  DCUMENTOF    PICTURE X.
           02  FILLER REDEFINES DCUMENTOF.
             03 DCUMENTOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  DCUMENTOI  PIC X(10).
           02  FECHA_AL    COMP  PIC  S9(4).
           02  FECHA_AF    PICTURE X.
           02  FILLER REDEFINES FECHA_AF.
             03 FECHA_AA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  FECHA_AI  PIC X(10).
           02  MENSAJEL    COMP  PIC  S9(4).
           02  MENSAJEF    PICTURE X.
           02  FILLER REDEFINES MENSAJEF.
             03 MENSAJEA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MENSAJEI  PIC X(35).
       01  CL01MPO REDEFINES CL01MPI.
           02  FILLER PIC X(12).
           02  FILLER PICTURE X(3).
           02  USUARIOH    PICTURE X.
           02  USUARIOO  PIC X(8).
           02  FILLER PICTURE X(3).
           02  TIPO_DOCH    PICTURE X.
           02  TIPO_DOCO  PIC X(2).
           02  FILLER PICTURE X(3).
           02  NUM_DOCH    PICTURE X.
           02  NUM_DOCO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  NOMBREH    PICTURE X.
           02  NOMBREO  PIC X(32).
           02  FILLER PICTURE X(3).
           02  DRECCIONH    PICTURE X.
           02  DRECCIONO  PIC X(32).
           02  FILLER PICTURE X(3).
           02  TELEFONOH    PICTURE X.
           02  TELEFONOO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  DCUMENTOH    PICTURE X.
           02  DCUMENTOO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  FECHA_AH    PICTURE X.
           02  FECHA_AO  PIC X(10).
           02  FILLER PICTURE X(3).
           02  MENSAJEH    PICTURE X.
           02  MENSAJEO  PIC X(35).
