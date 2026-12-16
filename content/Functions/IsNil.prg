/*
 * $DOC$
 * $NAME$
 * IsNil()
 *
 * $ONELINER$
 * Determine whether a value is NIL
 *
 * $SYNTAX$
 * IsNil( xValue ) --> lNil
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is NIL or missing, otherwise .F.
 *
 * $DESCRIPTION$
 * IsNil() tests the type of the value. NIL gives .T. A call without an
 * argument also gives .T. A LOCAL variable that was never assigned holds
 * NIL, so it gives .T. too.
 *
 * An empty string, zero, .F. and an empty array are not NIL and give .F.
 *
 * $NOTES$
 * IsNil() never raises an error.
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
 * ValType(), Empty(), IsArray(), IsNumber()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL xValue

   s_Check( 'IsNil( NIL )                   ', IsNil( NIL ), .T. )
   s_Check( 'IsNil()                        ', IsNil(), .T. )
   s_Check( 'IsNil( xValue )                ', IsNil( xValue ), .T. )
   s_Check( 'IsNil( "" )                    ', IsNil( "" ), .F. )
   s_Check( 'IsNil( 0 )                     ', IsNil( 0 ), .F. )
   s_Check( 'IsNil( .F. )                   ', IsNil( .F. ), .F. )
   s_Check( 'IsNil( {} )                    ', IsNil( {} ), .F. )

   xValue := 1
   s_Check( 'IsNil( xValue ) after := 1     ', IsNil( xValue ), .F. )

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
