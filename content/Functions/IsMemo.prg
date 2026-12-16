/*
 * $DOC$
 * $NAME$
 * IsMemo()
 *
 * $ONELINER$
 * Test if a value is a memo value
 *
 * $SYNTAX$
 * IsMemo( xValue ) --> lIsMemo
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * Always .F.
 *
 * $DESCRIPTION$
 * xDev has no separate memo type. Long text, for example text read by
 * MemoRead() or edited by MemoEdit(), is an ordinary character string.
 * ValType() never returns `"M"`, it returns `"C"` for every string.
 *
 * For this reason IsMemo() returns .F. for every value, also for a long
 * string, an empty string, NIL and a call without an argument. The argument
 * is not examined.
 *
 * To test for text of any length use IsCharacter().
 *
 * $NOTES$
 * IsMemo() never raises an error.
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
 * IsCharacter(), ValType(), MemoRead(), MemoEdit()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cLong := Replicate( "xDev ", 1000 )

   s_Check( 'IsMemo( cLong )               ', IsMemo( cLong ), .F. )
   s_Check( 'IsMemo( "text" )              ', IsMemo( "text" ), .F. )
   s_Check( 'IsMemo( "" )                  ', IsMemo( "" ), .F. )
   s_Check( 'IsMemo( 1 )                   ', IsMemo( 1 ), .F. )
   s_Check( 'IsMemo( NIL )                 ', IsMemo( NIL ), .F. )
   s_Check( 'IsMemo()                      ', IsMemo(), .F. )
   s_Check( 'IsMemo(): no error            ', s_ErrorCode( {|| IsMemo() } ), 0 )
   s_Check( 'IsCharacter( cLong )          ', IsCharacter( cLong ), .T. )
   s_Check( 'ValType( cLong )              ', ValType( cLong ), "C" )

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
