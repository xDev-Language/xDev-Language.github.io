/*
 * $DOC$
 * $NAME$
 * Unselected()
 *
 * $ONELINER$
 * Select the unselected color of SetColor()
 *
 * $SYNTAX$
 * Unselected( ) --> cNull
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * The color string of SetColor() holds several colors. After Unselected()
 * the output has the fifth one, the color of fields that are not being
 * edited. Standard() goes back to the first one.
 *
 * Unselected() is the same as `ColorSelect( 4 )`.
 *
 * $NOTES$
 * Unselected() needs a screen driver. Without one it raises an error.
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
 * ColorSelect(), Enhanced(), SetColor(), Standard()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   SetColor( "W+/B,N/W,N/N,N/N,GR/B" )
   Unselected()
   DevPos( 2, 40 )
   DevOut( "Unselected" )
   Standard()

   Check( 'ScreenAttr( 2, 40 ) ', ScreenAttr( 2, 40 ), ColorToN( "GR/B" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
