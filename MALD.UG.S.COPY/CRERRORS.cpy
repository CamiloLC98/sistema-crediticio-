      *====================================================*
      * Códigos de error estándar para el sistema créditos *
      *====================================================*
       01 CR-CODIGOS-ERROR.
           05 CR-OK                      PIC 9 VALUE 0.
      *> Operación exitosa
           05 CR-ERR-VACIO               PIC 9 VALUE 1.
      *> Campo obligatorio vacío
           05 CR-ERR-FORMATO             PIC 9 VALUE 2.
      *> Formato inválido
           05 CR-ERR-NO-ENCONTRADO       PIC 9 VALUE 3.
      *> Registro no encontrado
           05 CR-ERR-DUPLICADO           PIC 9 VALUE 4.
      *> Registro duplicado
           05 CR-ERR-NO-AUTORIZADO       PIC 9 VALUE 5.
      *> Usuario sin permisos
           05 CR-ERR-TIMEOUT             PIC 9 VALUE 6.
      *> Tiempo de espera agotado
           05 CR-ERR-CICS                PIC 9 VALUE 7.
      *> Opción seleccionada no válida o no disponible
           05 CR-ERR-OPCION-INVALIDA     PIC 9 VALUE 8.
      *> Error interno en CICS
           05 CR-ERR-DB2                 PIC 9 VALUE 9.
      *> Error técnico en DB2
           05 CR-ERR-DESCONOCIDO         PIC 9(2) VALUE 99.
      *> Error no clasificado

      *====================================================*
      * Mensajes estándar para cada código de error         *
      *====================================================*
       01 CR-MENSAJES-ERROR.
           05 CR-MSG-OK               PIC X(40) 
                                    VALUE 'OPERACIÓN EXITOSA'.
           05 CR-MSG-VACIO            PIC X(40) 
                                    VALUE 'CAMPO OBLIGATORIO VACÍO'.  
           05 CR-MSG-FORMATO          PIC X(40) 
                                    VALUE 'FORMATO DE DATO INVÁLIDO'.
           05 CR-MSG-NO-ENCONTRADO    PIC X(40) 
                                    VALUE 'REGISTRO NO ENCONTRADO'.
           05 CR-MSG-DUPLICADO        PIC X(40) 
                                    VALUE 'REGISTRO YA EXISTE'.
           05 CR-MSG-NO-AUTORIZADO    PIC X(40) 
                                    VALUE 'USUARIO NO AUTORIZADO'.
           05 CR-MSG-TIMEOUT          PIC X(40) 
                                    VALUE 'TIEMPO DE ESPERA AGOTADO'.
           05 CR-MSG-CICS             PIC X(40)
                                    VALUE 'ERROR INTERNO EN CICS'.
           05 CR-MSG-OPCION-INVALIDA  PIC X(40) 
                          VALUE 'OPCIÓN NO VÁLIDA O NO DISPONIBLE'.
           05 CR-MSG-DB2              PIC X(40) 
                                    VALUE 'ERROR TÉCNICO EN DB2'.
           05 CR-MSG-DESCONOCIDO      PIC X(40)
                                    VALUE 'ERROR NO CLASIFICADO'.
 