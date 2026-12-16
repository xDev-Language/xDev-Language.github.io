/*
 * $DOC$
 * $NAME$
 * GtGetCloseMode()
 *
 * $ONELINER$
 * Return what the close button of the window does
 *
 * $SYNTAX$
 * GtGetCloseMode() --> nMode
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The current close mode:
 *
 * - 0: closing the window ends the program as QUIT does.
 * - 1: closing the window puts the event K_CLOSE into the keyboard buffer
 *   and the program goes on.
 * - 2: closing the window is disabled.
 *
 * A driver without a window returns 0.
 *
 * $DESCRIPTION$
 * GtGetCloseMode() tells what happens when the user clicks the close button
 * of the window. GtSetCloseMode() changes it.
 *
 * The mode a program starts with depends on the driver:
 *
 * - GTWVT, GTSDL3 and GTGLFW start with 0.
 * - GTXWC starts with 1.
 * - GTANSI has no window and always returns 0.
 *
 * $NOTES$
 * The numbers 0, 1 and 2 have no names in a header file. K_CLOSE is
 * defined in inkey.ch.
 *
 * GtGetCloseMode() only reads the mode. An argument given to it is
 * ignored.
 *
 * GtGetCloseMode() needs a screen driver. Without one it raises an error.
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
 * GtSetCloseMode(), GtIsGraphic(), GtSetTitle()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := GtGetCloseMode()

   s_Check( 'GtGetCloseMode() is numeric     ', ValType( nOld ), "N" )
   s_Check( 'Mode is 0, 1 or 2               ', nOld == 0 .OR. nOld == 1 .OR. nOld == 2, .T. )
   s_Check( 'Text driver gives 0             ', IIF( GtIsGraphic(), 0, nOld ), 0 )

   // the close button does nothing for a moment
   GtSetCloseMode( 2 )
   s_Check( 'After GtSetCloseMode( 2 )       ', GtGetCloseMode(), IIF( GtIsGraphic(), 2, 0 ) )

   GtSetCloseMode( nOld )
   s_Check( 'Mode restored                   ', GtGetCloseMode(), nOld )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
