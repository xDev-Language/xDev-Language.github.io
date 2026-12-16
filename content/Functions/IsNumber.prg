/*
 * $DOC$
 * $NAME$
 * IsNumber()
 *
 * $ONELINER$
 * Determine whether a value is a number
 *
 * $SYNTAX$
 * IsNumber( xValue ) --> lNumber
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a number, otherwise .F.
 *
 * $DESCRIPTION$
 * IsNumber() tests the type of the value, not its contents. Every kind of
 * number gives .T.: an integer, a number with decimals and an unsigned
 * 64-bit integer.
 *
 * A string that holds digits, such as "12", is not a number and gives .F.
 * NIL, a date, a logical value, an array and the other types give .F.
 *
 * $NOTES$
 * IsNumber() never raises an error. Without an argument it returns .F.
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
 * ValType(), IsArray(), IsNil(), IsDigit(), Val()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'IsNumber( 12 )                 ', IsNumber( 12 ), .T. )
   s_Check( 'IsNumber( 0 )                  ', IsNumber( 0 ), .T. )
   s_Check( 'IsNumber( -7 )                 ', IsNumber( -7 ), .T. )
   s_Check( 'IsNumber( 3.14 )               ', IsNumber( 3.14 ), .T. )
   s_Check( 'IsNumber( Val( "12" ) )        ', IsNumber( Val( "12" ) ), .T. )
   s_Check( 'IsNumber( "12" )               ', IsNumber( "12" ), .F. )
   s_Check( 'IsNumber( .T. )                ', IsNumber( .T. ), .F. )
   s_Check( 'IsNumber( {} )                 ', IsNumber( {} ), .F. )
   s_Check( 'IsNumber( NIL )                ', IsNumber( NIL ), .F. )
   s_Check( 'IsNumber()                     ', IsNumber(), .F. )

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
