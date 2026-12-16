/*
 * $DOC$
 * $NAME$
 * IsDefColor()
 *
 * $ONELINER$
 * Check if the default color is set
 *
 * $SYNTAX$
 * IsDefColor( ) --> lIsDefaultColor
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when SetColor() is `"W/N,N/W,N/N,N/N,N/W"`, `.F.` when it is not.
 *
 * $DESCRIPTION$
 * The program starts with these colors. A library can set its own ones only
 * when the program has not chosen any: `IF IsDefColor()`.
 *
 * $NOTES$
 * IsDefColor() needs a screen driver. Without one it raises an error.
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
 * ColorSelect(), SetColor()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cDefault := SetColor()

   Check( 'IsDefColor()                     ', IsDefColor(), .T. )

   SetColor( "W+/B,N/W" )
   Check( 'IsDefColor() after SetColor()    ', IsDefColor(), .F. )

   SetColor( cDefault )
   Check( 'IsDefColor() after restoring     ', IsDefColor(), .T. )

   Inkey( 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
