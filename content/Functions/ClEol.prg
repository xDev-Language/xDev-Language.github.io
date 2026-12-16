/*
 * $DOC$
 * $NAME$
 * ClEol()
 *
 * $ONELINER$
 * Clear the characters and colors in a row on the screen
 *
 * $SYNTAX$
 * ClEol( [nRow], [nCol] ) --> cNull
 *
 * $ARGUMENTS$
 * `nRow`: the row to clear, from 0. By default the row of the cursor.
 *
 * `nCol`: the first column to clear, from 0. By default the column of the
 * cursor.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * ClEol() clears the row from `nCol` to the right edge of the screen. It uses
 * the color of SetClearA() and the character of SetClearB().
 *
 * ClearEol() does the same and takes the color and the character as
 * arguments.
 *
 * $NOTES$
 * ClEol() needs a screen driver. Without one it raises an error.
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
 * ClearEol(), ClWin(), SetClearA(), SetClearB()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   SetClearA( "W+/G" )
   ClEol( 3, 40 )

   Check( 'ScreenAttr( 3, MaxCol() ) ', ScreenAttr( 3, MaxCol() ), ColorToN( "W+/G" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
