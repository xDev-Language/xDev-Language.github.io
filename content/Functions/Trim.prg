/*
 * $DOC$
 * $NAME$
 * Trim()
 *
 * $ONELINER$
 * Remove trailing spaces from a string
 *
 * $SYNTAX$
 * Trim( cString ) --> cTrimString
 *
 * $ARGUMENTS$
 * `cString`: the text to trim.
 *
 * $RETURNS$
 * A copy of `cString` without the spaces at its end.
 *
 * $DESCRIPTION$
 * Trim() removes the spaces after the last other character. Spaces at the
 * start and inside the text stay. A string of spaces only gives an empty
 * string. RTrim() is the same function under another name, LTrim()
 * removes the leading spaces and AllTrim() removes both.
 *
 * Trim() is often used with fixed-width fields of a database, whose values
 * are filled with spaces up to the field width.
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
 * RTrim(), LTrim(), AllTrim()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Trim( "xDev   " )            ', Trim( "xDev   " ), "xDev" )
   s_Check( 'Trim( "  xDev  " )           ', Trim( "  xDev  " ), "  xDev" )
   s_Check( 'Trim( "x Dev " )             ', Trim( "x Dev " ), "x Dev" )
   s_Check( 'Trim( "    " )               ', Trim( "    " ), "" )
   s_Check( 'Trim( "żaba  " )             ', Trim( "żaba  " ), "żaba" )
   s_Check( 'Trim( "xDev" + Chr( 9 ) )    ', Trim( "xDev" + Chr( 9 ) ), "xDev" + Chr( 9 ) )
   s_Check( 'RTrim( "xDev  " )            ', RTrim( "xDev  " ), "xDev" )
   s_Check( 'LTrim( "  xDev  " )          ', LTrim( "  xDev  " ), "xDev  " )
   s_Check( 'Trim( 1 ): expected error    ', s_Fails( {|| Trim( 1 ) } ), .T. )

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
