/*
 * $DOC$
 * $NAME$
 * RTrim()
 *
 * $ONELINER$
 * Remove trailing spaces from a string
 *
 * $SYNTAX$
 * RTrim( cString ) --> cTrimString
 *
 * $ARGUMENTS$
 * `cString`: the text to trim.
 *
 * $RETURNS$
 * A copy of `cString` without the spaces at its end.
 *
 * $DESCRIPTION$
 * RTrim() is the same function as Trim(). It removes the spaces after the
 * last other character. Spaces at the start and inside the text stay. A
 * string of spaces only gives an empty string.
 *
 * $NOTES$
 * Only the space, Chr( 32 ), is removed. A tab, a line end or a no-break
 * space at the end stays.
 *
 * `cString` that is missing or not a string raises an argument error.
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
 * Trim(), LTrim(), AllTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'RTrim( "xDev   " )           ', RTrim( "xDev   " ), "xDev" )
   s_Check( 'RTrim( "  xDev  " )          ', RTrim( "  xDev  " ), "  xDev" )
   s_Check( 'RTrim( "    " )              ', RTrim( "    " ), "" )
   s_Check( 'RTrim( "xDev" + Chr( 9 ) )   ', RTrim( "xDev" + Chr( 9 ) ), "xDev" + Chr( 9 ) )
   s_Check( 'RTrim( 1 ): expected error   ', s_Fails( {|| RTrim( 1 ) } ), .T. )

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
