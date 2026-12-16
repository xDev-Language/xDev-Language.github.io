/*
 * $DOC$
 * $NAME$
 * Standard()
 *
 * $ONELINER$
 * Select the standard color of SetColor()
 *
 * $SYNTAX$
 * Standard( ) --> cNull
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * An empty string.
 *
 * $DESCRIPTION$
 * The color string of SetColor() holds several colors. After Standard() the
 * output has the first one. Call it after Enhanced() or Unselected() to go
 * back to the normal color.
 *
 * Standard() is the same as `ColorSelect( 0 )`.
 *
 * $NOTES$
 * Standard() needs a screen driver. Without one it raises an error.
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
 * ColorSelect(), Enhanced(), SetColor(), Unselected()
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
   Standard()
   DevPos( 2, 40 )
   DevOut( "Standard" )

   Check( 'ScreenAttr( 2, 40 ) ', ScreenAttr( 2, 40 ), ColorToN( "W+/B" ) )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
