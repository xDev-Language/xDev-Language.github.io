/*
 * $DOC$
 * $NAME$
 * TabPack()
 *
 * $ONELINER$
 * Insert a Tab (Chr(9)) for multiple occurrances of a character
 *
 * $SYNTAX$
 * TabPack( cString, [nTabWidth], [xFillChar] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the text to pack.
 *
 * `nTabWidth`: the distance between tab positions, 8 by default.
 *
 * `xFillChar`: the character to turn into tabs, as a string or a code. The
 * default is a space.
 *
 * $RETURNS$
 * The text with tabs, usually shorter.
 *
 * $DESCRIPTION$
 * TabPack() puts one tab in place of two or more fill characters that end at
 * a tab position. Other fill characters stay, so the columns do not move.
 *
 * TabExpand() with the same `nTabWidth` and `xFillChar` gives the text back.
 *
 * $NOTES$
 * `nTabWidth` can be left out: `TabPack( cString, "." )`.
 *
 * `cString` that is not a string or `nTabWidth` less than 1 raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TabPack( "AAAAAAA*", "*" )    OK
 * TabPack( "AAAAA***", "*" )    OK
 * TabPack( "AAAAA*****", "*" )  OK
 * TabPack( cText, 4, "+" )      OK
 * TabPack( cLine )              OK
 * TabExpand( TabPack( cLine ) ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharPack(), TabExpand()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cText := "ABCD+" + Chr( 13 ) + Chr( 10 ) + "++---+++++"
   LOCAL cLine := "Name    City"

   Check( 'TabPack( "AAAAAAA*", "*" )    ', TabPack( "AAAAAAA*", "*" ), "AAAAAAA*" )
   Check( 'TabPack( "AAAAA***", "*" )    ', TabPack( "AAAAA***", "*" ), "AAAAA" + Chr( 9 ) )
   Check( 'TabPack( "AAAAA*****", "*" )  ', TabPack( "AAAAA*****", "*" ), "AAAAA" + Chr( 9 ) + "**" )
   Check( 'TabPack( cText, 4, "+" )      ', TabPack( cText, 4, "+" ), "ABCD+" + Chr( 13 ) + Chr( 10 ) + "++---" + Chr( 9 ) + "++" )
   Check( 'TabPack( cLine )              ', TabPack( cLine ), "Name" + Chr( 9 ) + "City" )
   Check( 'TabExpand( TabPack( cLine ) ) ', TabExpand( TabPack( cLine ) ), cLine )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
