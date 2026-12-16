/*
 * $DOC$
 * $NAME$
 * LTrim()
 *
 * $ONELINER$
 * Remove leading spaces from a string
 *
 * $SYNTAX$
 * LTrim( cString ) --> cTrimString
 *
 * $ARGUMENTS$
 * `cString`: the text to trim.
 *
 * $RETURNS$
 * A copy of `cString` without the spaces at its start.
 *
 * $DESCRIPTION$
 * LTrim() removes the spaces before the first other character. Spaces
 * inside and at the end of the text stay. A string of spaces only gives an
 * empty string.
 *
 * LTrim( Str( n ) ) gives a number without the leading spaces that Str()
 * adds.
 *
 * $NOTES$
 * Only the space, Chr( 32 ), is removed. A tab, a line end or a no-break
 * space at the start stays.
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
 * Trim(), RTrim(), AllTrim(), Str()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'LTrim( "   xDev" )           ', LTrim( "   xDev" ), "xDev" )
   s_Check( 'LTrim( "  xDev  " )          ', LTrim( "  xDev  " ), "xDev  " )
   s_Check( 'LTrim( "    " )              ', LTrim( "    " ), "" )
   s_Check( 'LTrim( Chr( 9 ) + "xDev" )   ', LTrim( Chr( 9 ) + "xDev" ), Chr( 9 ) + "xDev" )
   s_Check( 'LTrim( Str( 42 ) )           ', LTrim( Str( 42 ) ), "42" )
   s_Check( 'LTrim( 1 ): expected error   ', s_Fails( {|| LTrim( 1 ) } ), .T. )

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
