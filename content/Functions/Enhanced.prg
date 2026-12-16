/*
 * $DOC$
 * $NAME$
 * Enhanced()
 *
 * $ONELINER$
 * Select the enhanced color of SetColor()
 *
 * $SYNTAX$
 * Enhanced( ) --> cNull
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * The color string of SetColor() holds several colors. After Enhanced() the
 * output has the second one. Standard() goes back to the first one.
 *
 * Enhanced() is the same as `ColorSelect( 1 )`.
 *
 * $NOTES$
 * Enhanced() needs a screen driver. Without one it raises an error.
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
 * ColorSelect(), SetColor(), Standard(), Unselected()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   SetColor( "W+/B,N/W" )
   Enhanced()
   DevPos( 2, 40 )
   DevOut( "Enhanced" )
   Standard()

   Check( 'ScreenAttr( 2, 40 ) ', ScreenAttr( 2, 40 ), ColorToN( "N/W" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
