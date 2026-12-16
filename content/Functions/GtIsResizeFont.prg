/*
 * $DOC$
 * $NAME$
 * GtIsResizeFont()
 *
 * $ONELINER$
 * Check whether a new size of the window changes the font
 *
 * $SYNTAX$
 * GtIsResizeFont() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when a new size of the window changes the size of the cells and
 * keeps the rows and columns, `.F.` when it changes the number of rows
 * and columns or the driver has no such mode.
 *
 * $DESCRIPTION$
 * GtIsResizeFont() gives the mode set with GtSetResizeFont(). The driver
 * keeps the mode itself, so the result follows GtSetResizeFont() at once.
 *
 * - GTWVT and GTXWC start with `.F.`, the mode of rows and columns.
 * - GTSDL3 and GTGLFW have one font of a fixed size and always return
 *   `.F.`.
 * - GTANSI has no window and returns `.F.`.
 *
 * $NOTES$
 * GtIsResizeFont() only reads the mode. An argument given to it is
 * ignored.
 *
 * GtIsResizeFont() needs a screen driver. Without one it raises error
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
 * GtSetResizeFont(), GtIsResizeStep(), GtIsResizable(), GtSetScreenSize(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := GtIsResizeFont()

   s_Check( 'GtIsResizeFont() is logical     ', ValType( lOld ), "L" )
   s_Check( 'At start the rows change        ', lOld, .F. )

   GtSetResizeFont( .T. )
   s_Check( 'Font mode only with a window    ', GtIsResizeFont(), GtIsGraphic() )

   GtSetResizeFont( .F. )
   s_Check( 'After GtSetResizeFont( .F. )    ', GtIsResizeFont(), .F. )

   s_Check( 'An argument changes nothing     ', GtIsResizeFont( .T. ), .F. )

   GtSetResizeFont( lOld )
   s_Check( 'Mode restored                   ', GtIsResizeFont(), lOld )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
