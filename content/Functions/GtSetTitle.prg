/*
 * $DOC$
 * $NAME$
 * GtSetTitle()
 *
 * $ONELINER$
 * Set the title of the window
 *
 * $SYNTAX$
 * GtSetTitle( cTitle ) --> NIL
 *
 * $ARGUMENTS$
 * `cTitle`: the new title in UTF-8. An empty string gives an empty title.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetTitle() changes the title of the window at once. GtGetTitle() then
 * returns `cTitle`.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW change the title bar of their window.
 *   GTWVT opens its window only when the program shows something or waits
 *   for a key. A title set before is kept and the window opens with it.
 * - GTANSI changes the title of the console window on Windows and the
 *   title of the terminal on Linux. It saves the title the console or the
 *   terminal had and puts it back when the program ends. On Linux the
 *   control characters of `cTitle` are not shown. When the output is not a
 *   terminal, the title is only kept for GtGetTitle().
 *
 * $NOTES$
 * A title with Chr( 0 ) does not work the same in every driver. GTXWC and
 * GTGLFW keep the old title. GTWVT, GTSDL3 and GTANSI cut the title at
 * Chr( 0 ).
 *
 * GtSetTitle() needs a screen driver. Without one it raises an error.
 * `cTitle` that is missing or not a string raises argument error 1102 and
 * the title stays.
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
 * GtGetTitle(), GtIsGraphic()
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

   GtSetTitle( "xDev: a new title" )
   s_Check( 'GtSetTitle( "xDev: a new title" )   ', GtGetTitle(), "xDev: a new title" )

   GtSetTitle( "Zażółć gęślą jaźń" )
   s_Check( 'GtSetTitle( "Zażółć gęślą jaźń" )   ', GtGetTitle(), "Zażółć gęślą jaźń" )

   GtSetTitle( "" )
   s_Check( 'GtSetTitle( "" )                    ', GtGetTitle(), "" )

   // restore the title the program had
   s_Check( 'GtSetTitle() returns NIL            ', GtSetTitle( cTitle ), NIL )
   s_Check( 'Title restored                      ', GtGetTitle(), cTitle )

   s_Check( 'GtSetTitle( 1 ): expected error     ', s_ErrorCode( {|| GtSetTitle( 1 ) } ), 1102 )
   s_Check( 'GtSetTitle(): expected error        ', s_ErrorCode( {|| GtSetTitle() } ), 1102 )
   s_Check( 'Title kept after the errors         ', GtGetTitle(), cTitle )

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
