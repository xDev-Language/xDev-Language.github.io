/*
 * $DOC$
 * $NAME$
 * ClearEol()
 *
 * $ONELINER$
 * Clear a row on the screen from a specified position
 *
 * $SYNTAX$
 * ClearEol( [nRow], [nCol], [xColor], [xChar] ) --> cNull
 *
 * $ARGUMENTS$
 * `nRow`: the row to clear, from 0. By default the row of the cursor.
 *
 * `nCol`: the first column to clear, from 0. By default the column of the
 * cursor.
 *
 * `xColor`: the color, as a color string or a number. By default the color
 * of SetClearA().
 *
 * `xChar`: the character to fill with, as a string or a code. By default the
 * character of SetClearB().
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * ClearEol() clears the row from `nCol` to the right edge of the screen. The
 * cells to the left of `nCol` stay as they are.
 *
 * $NOTES$
 * ClearEol() needs a screen driver. Without one it raises an error.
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
 * ClearWin(), ClEol(), SetClearA(), SetClearB()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ClearEol( 3, 40, "GR+/R", "-" )

   Check( 'ScreenAttr( 3, MaxCol() ) ', ScreenAttr( 3, MaxCol() ), ColorToN( "GR+/R" ) )
   Check( 'ScreenAttr( 3, 39 )       ', ScreenAttr( 3, 39 ) == ColorToN( "GR+/R" ), .F. )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
