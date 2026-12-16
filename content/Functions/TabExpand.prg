/*
 * $DOC$
 * $NAME$
 * TabExpand()
 *
 * $ONELINER$
 * Replace a tab with a specified number of another character
 *
 * $SYNTAX$
 * TabExpand( cString, [nTabWidth], [xFillChar] ) --> cResultString
 *
 * $ARGUMENTS$
 * `cString`: the text with tabs.
 *
 * `nTabWidth`: the distance between tab positions, 8 by default.
 *
 * `xFillChar`: the character to put in place of a tab, as a string or a code.
 * The default is a space.
 *
 * $RETURNS$
 * The text without tabs.
 *
 * $DESCRIPTION$
 * A tab goes to the next tab position, so it takes from 1 to `nTabWidth`
 * characters. TabExpand() puts in exactly as many as are needed, so the
 * columns stay even. Each line is counted from its beginning.
 *
 * TabPack() does the reverse.
 *
 * $NOTES$
 * `nTabWidth` can be left out: `TabExpand( cString, "." )`.
 *
 * `cString` that is not a string or `nTabWidth` less than 1 raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TabExpand( "-" + Chr( 9 ) + "!" )            OK
 * TabExpand( "----" + Chr( 9 ) + "!" )         OK
 * TabExpand( "-" + Chr( 9 ) + "!", "+" )       OK
 * TabExpand( "-" + Chr( 9 ) + "!", 4 )         OK
 * TabExpand( "----" + Chr( 9 ) + "!", 8, "+" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * MemoLine(), TabPack()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TabExpand( "-" + Chr( 9 ) + "!" )            ', TabExpand( "-" + Chr( 9 ) + "!" ), "-       !" )
   Check( 'TabExpand( "----" + Chr( 9 ) + "!" )         ', TabExpand( "----" + Chr( 9 ) + "!" ), "----    !" )
   Check( 'TabExpand( "-" + Chr( 9 ) + "!", "+" )       ', TabExpand( "-" + Chr( 9 ) + "!", "+" ), "-+++++++!" )
   Check( 'TabExpand( "-" + Chr( 9 ) + "!", 4 )         ', TabExpand( "-" + Chr( 9 ) + "!", 4 ), "-   !" )
   Check( 'TabExpand( "----" + Chr( 9 ) + "!", 8, "+" ) ', TabExpand( "----" + Chr( 9 ) + "!", 8, "+" ), "----++++!" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
