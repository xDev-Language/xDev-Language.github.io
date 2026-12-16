/*
 * $DOC$
 * $NAME$
 * ErrorNew()
 *
 * $ONELINER$
 * Create a new Error object
 *
 * $SYNTAX$
 * ErrorNew( [cSubSystem], [nGenCode], [nSubCode], [cOperation],
 *           [cDescription], [aArgs] ) --> oError
 *
 * $ARGUMENTS$
 * `cSubSystem`: the name of the part of the program that reports the
 * error.
 * `nGenCode`: the general error code.
 * `nSubCode`: the error code of the subsystem.
 * `cOperation`: the name of the operation that failed.
 * `cDescription`: the text of the error.
 * `aArgs`: the arguments of the failed operation.
 *
 * $RETURNS$
 * A new object of the class Error.
 *
 * $DESCRIPTION$
 * The runtime makes an Error object for every runtime error and passes it
 * to the code block of ErrorBlock(). ErrorNew() makes such an object in a
 * program, to report its own errors in the same way. A program usually
 * fills it and passes it to Break() or to the error block.
 *
 * The object has these variables:
 *
 * | Variable | Type | Value of a new object |
 * |---|---|---|
 * | `args` | array | NIL |
 * | `canDefault` | logical | .F. |
 * | `canRetry` | logical | .F. |
 * | `canSubstitute` | logical | .F. |
 * | `cargo` | any | NIL |
 * | `description` | string | "" |
 * | `fileName` | string | "" |
 * | `genCode` | number | 0 |
 * | `operation` | string | "" |
 * | `osCode` | number | 0 |
 * | `severity` | number | 0 |
 * | `subCode` | number | 0 |
 * | `subSystem` | string | "" |
 * | `tries` | number | 0 |
 *
 * The arguments of ErrorNew() fill the variables of the same name. An
 * argument that is omitted or NIL leaves the value of a new object. The
 * other variables are assigned directly, such as oError:fileName.
 *
 * $NOTES$
 * An argument of a wrong type, such as a number for `cSubSystem`, raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ErrorBlock(), Break(), BEGIN SEQUENCE, ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oError := ErrorNew( "APP", 1001, 7, "LOAD", "The file is damaged", { "data.dbf" } )
   LOCAL oEmpty := ErrorNew()
   LOCAL oCaught

   s_Check( 'ValType( oError )              ', ValType( oError ), "O" )
   s_Check( 'oError:subSystem               ', oError:subSystem, "APP" )
   s_Check( 'oError:genCode                 ', oError:genCode, 1001 )
   s_Check( 'oError:subCode                 ', oError:subCode, 7 )
   s_Check( 'oError:operation               ', oError:operation, "LOAD" )
   s_Check( 'oError:description            ', oError:description, "The file is damaged" )
   s_Check( 'oError:args[ 1 ]               ', oError:args[ 1 ], "data.dbf" )
   s_Check( 'oEmpty:description            ', oEmpty:description, "" )
   s_Check( 'oEmpty:genCode                 ', oEmpty:genCode, 0 )
   s_Check( 'oEmpty:canRetry                ', oEmpty:canRetry, .F. )
   s_Check( 'ValType( oEmpty:args )         ', ValType( oEmpty:args ), "U" )

   oEmpty:fileName := "data.dbf"
   s_Check( 'oEmpty:fileName                ', oEmpty:fileName, "data.dbf" )

   BEGIN SEQUENCE
      Break( oError )
   RECOVER USING oCaught
   ENDSEQUENCE
   s_Check( 'Break( oError ) caught         ', oCaught:subCode, 7 )

   s_Check( 'ErrorNew( 1 ): expected error  ', s_Fails( {|| ErrorNew( 1 ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
