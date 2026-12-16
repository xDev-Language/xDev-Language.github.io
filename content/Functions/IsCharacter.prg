/*
 * $DOC$
 * $NAME$
 * IsCharacter()
 *
 * $ONELINER$
 * Test if a value is a character string
 *
 * $SYNTAX$
 * IsCharacter( xValue ) --> lIsCharacter
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a character string, otherwise .F.
 *
 * $DESCRIPTION$
 * IsCharacter() checks the type of `xValue`, not its contents. Every string
 * gives .T., also an empty string `""` and a string with digits like `"123"`.
 *
 * xDev has no separate memo type. Text read by MemoRead() or edited by
 * MemoEdit() is an ordinary string, so IsCharacter() gives .T. for it and
 * IsMemo() gives .F.
 *
 * A number, a date, a logical value, an array, a hash, an object, a code
 * block and NIL give .F.
 *
 * `IsCharacter( xValue )` gives the same answer as `ValType( xValue ) == "C"`.
 *
 * Only the first argument is tested. Further arguments are ignored.
 *
 * $NOTES$
 * IsCharacter() never raises an error. Without an argument it returns .F.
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
 * ValType(), IsMemo(), Len(), Empty()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "xDev"

   s_Check( 'IsCharacter( "xDev" )         ', IsCharacter( cText ), .T. )
   s_Check( 'IsCharacter( "" )             ', IsCharacter( "" ), .T. )
   s_Check( 'IsCharacter( "123" )          ', IsCharacter( "123" ), .T. )
   s_Check( 'IsCharacter( Space( 3 ) )     ', IsCharacter( Space( 3 ) ), .T. )
   s_Check( 'IsCharacter( Str( 1 ) )       ', IsCharacter( Str( 1 ) ), .T. )
   s_Check( 'IsCharacter( 123 )            ', IsCharacter( 123 ), .F. )
   s_Check( 'IsCharacter( Date() )         ', IsCharacter( Date() ), .F. )
   s_Check( 'IsCharacter( { "a" } )        ', IsCharacter( { "a" } ), .F. )
   s_Check( 'IsCharacter( NIL )            ', IsCharacter( NIL ), .F. )
   s_Check( 'IsCharacter()                 ', IsCharacter(), .F. )
   s_Check( 'IsCharacter( 1, "a" )         ', IsCharacter( 1, "a" ), .F. )
   s_Check( 'IsCharacter(): no error       ', s_ErrorCode( {|| IsCharacter() } ), 0 )
   s_Check( 'Same as ValType() == "C"      ', IsCharacter( cText ), ValType( cText ) == "C" )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
