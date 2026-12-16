/*
 * $DOC$
 * $NAME$
 * IsLogical()
 *
 * $ONELINER$
 * Test if a value is a logical value
 *
 * $SYNTAX$
 * IsLogical( xValue ) --> lIsLogical
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a logical value, otherwise .F.
 *
 * $DESCRIPTION$
 * IsLogical() checks the type of `xValue`, not its contents. Both .T. and
 * .F. give .T., also the result of a comparison like `1 == 1`.
 *
 * A number is not a logical value, so 0 and 1 give .F. A string like `"T"`
 * or `".F."` also gives .F. NIL and the other types give .F. too.
 *
 * `IsLogical( xValue )` gives the same answer as `ValType( xValue ) == "L"`.
 *
 * Only the first argument is tested. Further arguments are ignored.
 *
 * $NOTES$
 * IsLogical() never raises an error. Without an argument it returns .F.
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
 * ValType(), IsNil(), Empty()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lDone := .F.

   s_Check( 'IsLogical( .T. )              ', IsLogical( .T. ), .T. )
   s_Check( 'IsLogical( .F. )              ', IsLogical( lDone ), .T. )
   s_Check( 'IsLogical( 1 == 1 )           ', IsLogical( 1 == 1 ), .T. )
   s_Check( 'IsLogical( 0 )                ', IsLogical( 0 ), .F. )
   s_Check( 'IsLogical( 1 )                ', IsLogical( 1 ), .F. )
   s_Check( 'IsLogical( "T" )              ', IsLogical( "T" ), .F. )
   s_Check( 'IsLogical( ".F." )            ', IsLogical( ".F." ), .F. )
   s_Check( 'IsLogical( NIL )              ', IsLogical( NIL ), .F. )
   s_Check( 'IsLogical()                   ', IsLogical(), .F. )
   s_Check( 'IsLogical( 1, .T. )           ', IsLogical( 1, .T. ), .F. )
   s_Check( 'IsLogical(): no error         ', s_ErrorCode( {|| IsLogical() } ), 0 )
   s_Check( 'Same as ValType() == "L"      ', IsLogical( lDone ), ValType( lDone ) == "L" )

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
