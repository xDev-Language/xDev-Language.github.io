/*
 * $DOC$
 * $NAME$
 * GtSetWindowOpacity()
 *
 * $ONELINER$
 * Set the opacity of the window
 *
 * $SYNTAX$
 * GtSetWindowOpacity( nOpacity ) --> NIL
 *
 * $ARGUMENTS$
 * `nOpacity`: the opacity of the window from 0 to 1. 1 makes the window
 * solid, 0 makes it invisible, 0.5 half transparent. A number with
 * decimals is used as it is.
 *
 * $RETURNS$
 * NIL. The previous opacity is not returned, read it with
 * GtGetWindowOpacity() before the call.
 *
 * $DESCRIPTION$
 * GtSetWindowOpacity() makes the whole window transparent, the text and
 * its background together. The desktop and the windows below it show
 * through.
 *
 * - GTWVT keeps the value and makes the window transparent. When the
 *   window is not open yet, it opens it first. A value below 0 becomes 0,
 *   a value above 1 becomes 1. With 1 the window is solid again.
 * - GTXWC stores the value at the window, the window manager shows it as
 *   transparency. A value below 0 or above 1 is ignored and the opacity
 *   stays. With 1 the stored value is removed and the window is solid.
 * - GTSDL3 and GTGLFW pass the value to the system. A value below 0
 *   becomes 0, a value above 1 becomes 1. A system that cannot make a
 *   window transparent keeps it solid.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * Every window starts solid. GtGetWindowOpacity() returns the current
 * value.
 *
 * Opacity 0, and in GTWVT, GTSDL3 and GTGLFW every negative number, makes
 * the window invisible while the program still runs. Keep the value well
 * above 0.
 *
 * GtSetWindowOpacity() needs a screen driver. Without one it raises an
 * error. `nOpacity` that is missing or not a number raises argument error
 * 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'error 1102'.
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
 * GtGetWindowOpacity(), GtIsGraphic(), GtSetAlwaysOnTop()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetWindowOpacity()

   s_Check( 'GtSetWindowOpacity() is NIL     ', GtSetWindowOpacity( 0.5 ), NIL )
   Inkey( 0.5 )
   s_Check( 'Opacity from 0 to 1             ', GtGetWindowOpacity() >= 0 .AND. GtGetWindowOpacity() <= 1, .T. )
   s_Check( 'Text driver keeps 0             ', IIF( GtIsGraphic(), 0, GtGetWindowOpacity() ), 0 )

   GtSetWindowOpacity( 0.8 )
   Inkey( 0.5 )
   s_Check( 'After 0.8 still from 0 to 1     ', GtGetWindowOpacity() >= 0 .AND. GtGetWindowOpacity() <= 1, .T. )

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtSetWindowOpacity() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtSetWindowOpacity( NIL ) } ), 1102 )
   s_Check( 'String: error 1102              ', s_ErrorCode( {|| GtSetWindowOpacity( "0.5" ) } ), 1102 )

   // the opacity read at the start comes back, 1 if that value was not valid
   GtSetWindowOpacity( IIF( nOld >= 0 .AND. nOld <= 1, nOld, 1 ) )
   Inkey( 0.5 )
   s_Check( 'Opacity restored                ', Abs( GtGetWindowOpacity() - nOld ) < 0.01, .T. )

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
