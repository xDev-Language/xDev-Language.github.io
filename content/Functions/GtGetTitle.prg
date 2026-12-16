/*
 * $DOC$
 * $NAME$
 * GtGetTitle()
 *
 * $ONELINER$
 * Get the title of the window
 *
 * $SYNTAX$
 * GtGetTitle() --> cTitle
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The title of the window in UTF-8. An empty string when there is no
 * title.
 *
 * $DESCRIPTION$
 * GtGetTitle() returns the title the screen driver keeps for its window:
 * the last one set by GtSetTitle(), or the title the driver started with.
 * It does not read a title that another program gave to the window.
 *
 * The title at the start depends on the driver:
 *
 * - GTWVT: the name of the program file without its folder and its
 *   extension.
 * - GTXWC, GTSDL3 and GTGLFW: "xDev".
 * - GTANSI: an empty string. GTANSI does not read the title the terminal
 *   has, it returns only the title set by the program.
 *
 * $NOTES$
 * GtGetTitle() needs a screen driver. Without one it raises an error.
 * Arguments are ignored.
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
 * GtSetTitle(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cTitle := GtGetTitle()

   ? "The title is:", cTitle

   s_Check( 'GtGetTitle() is a string           ', ValType( cTitle ), "C" )

   GtSetTitle( "xDev - Zażółć gęślą jaźń" )
   s_Check( 'GtGetTitle() after GtSetTitle()    ', GtGetTitle(), "xDev - Zażółć gęślą jaźń" )

   // restore the title the program had
   GtSetTitle( cTitle )
   s_Check( 'GtGetTitle() after the restore     ', GtGetTitle(), cTitle )

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
