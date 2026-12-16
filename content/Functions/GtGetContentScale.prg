/*
 * $DOC$
 * $NAME$
 * GtGetContentScale()
 *
 * $ONELINER$
 * Return how much the content of the window should be enlarged
 *
 * $SYNTAX$
 * GtGetContentScale() --> nScale
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The scale as a number with decimals, 1 when the content needs no
 * enlarging. 0 in a text terminal.
 *
 * $DESCRIPTION$
 * The scale of the display, returned by GtGetDisplayScale(), can be made
 * of two parts: the pixel density of the window, returned by
 * GtGetPixelDensity(), and the enlarging that is left over in the units
 * of the window. GtGetContentScale() returns the second part. A program
 * that measures its pictures in the units of the window multiplies them
 * by this value. In GTWVT, GTSDL3 and GTGLFW the content scale times the
 * pixel density gives the scale of the display. GTXWC does not follow this
 * rule, see below.
 *
 * - GTWVT returns the DPI of the monitor that shows the window divided by
 *   96, the same value as GtGetDisplayScale(). Before the window opens it
 *   uses the DPI of the system. The value changes when the window moves
 *   to a monitor with another scale.
 * - GTXWC always returns 1, also when GtGetDisplayScale() returns another
 *   value.
 * - GTSDL3 returns the scale of the display divided by the pixel density,
 *   as both were at the last drawing, resize or change of scale of the
 *   window.
 * - GTGLFW returns the horizontal content scale the system reports for
 *   the window divided by the pixel density, read at every call. It
 *   returns 1 when the pixel density is not greater than 0.
 * - GTANSI returns 0: the terminal does not report a scale.
 *
 * $NOTES$
 * GtGetContentScale() only reads the value. An argument is ignored and
 * raises no error.
 *
 * GtGetContentScale() needs a screen driver. Without one it raises error
 * 1901.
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
 * GtGetDisplayScale(), GtGetPixelDensity(), GtGetOutputWidth(), GtGetWindowWidth(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nScale := GtGetContentScale()

   s_Check( 'GtGetContentScale() is numeric    ', ValType( nScale ), "N" )
   s_Check( 'Scale is not negative             ', nScale >= 0, .T. )
   s_Check( 'Graphic driver gives more than 0  ', IIF( GtIsGraphic(), nScale > 0, .T. ), .T. )
   s_Check( 'Text driver gives 0               ', IIF( GtIsGraphic(), 0, nScale ), 0 )
   s_Check( 'Argument ignored, no error        ', s_ErrorCode( {|| GtGetContentScale( 1 ) } ), 0 )

   ? "Content scale:", nScale
   ? "Display scale:", GtGetDisplayScale()
   ? "Pixel density:", GtGetPixelDensity()

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
