       01  CRMNMPI.
           02  FILLER PIC X(12).
           02  USUARIOL    COMP  PIC  S9(4).
           02  USUARIOF    PICTURE X.
           02  FILLER REDEFINES USUARIOF.
             03 USUARIOA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  USUARIOI  PIC X(8).
           02  TERMINALL    COMP  PIC  S9(4).
           02  TERMINALF    PICTURE X.
           02  FILLER REDEFINES TERMINALF.
             03 TERMINALA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  TERMINALI  PIC X(8).
           02  SELECL    COMP  PIC  S9(4).
           02  SELECF    PICTURE X.
           02  FILLER REDEFINES SELECF.
             03 SELECA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  SELECI  PIC X(1).
           02  MENSAJEL    COMP  PIC  S9(4).
           02  MENSAJEF    PICTURE X.
           02  FILLER REDEFINES MENSAJEF.
             03 MENSAJEA    PICTURE X.
           02  FILLER   PICTURE X(1).
           02  MENSAJEI  PIC X(60).
       01  CRMNMPO REDEFINES CRMNMPI.
           02  FILLER PIC X(12).
           02  FILLER PICTURE X(3).
           02  USUARIOH    PICTURE X.
           02  USUARIOO  PIC X(8).
           02  FILLER PICTURE X(3).
           02  TERMINALH    PICTURE X.
           02  TERMINALO  PIC X(8).
           02  FILLER PICTURE X(3).
           02  SELECH    PICTURE X.
           02  SELECO  PIC X(1).
           02  FILLER PICTURE X(3).
           02  MENSAJEH    PICTURE X.
           02  MENSAJEO  PIC X(60).
