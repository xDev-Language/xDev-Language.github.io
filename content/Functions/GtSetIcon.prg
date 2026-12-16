/*
 * $DOC$
 * $NAME$
 * GtSetIcon()
 *
 * $ONELINER$
 * Set the icon of the window from a file
 *
 * $SYNTAX$
 * GtSetIcon( cFile ) --> NIL
 *
 * $ARGUMENTS$
 * `cFile`: the name of the icon file, with a path when it is not in the
 * current folder. The formats the drivers read are listed below. In some
 * drivers an empty string removes the icon.
 *
 * $RETURNS$
 * NIL, also when the file cannot be read. The program cannot learn
 * whether the icon was changed.
 *
 * $DESCRIPTION$
 * GtSetIcon() loads a picture from `cFile` and makes it the icon of the
 * window, the one in the title bar and in the task bar.
 *
 * - GTWVT reads .ico files in the icon size the system uses and gives the
 *   same picture to the title bar and to the task bar. Before the window
 *   opens it keeps the icon for the window to come. A file it cannot load,
 *   also an empty string, removes the icon set before with GtSetIcon() or
 *   GtSetIconResource() and the window gets the default icon again.
 * - GTGLFW on Windows reads .ico files like GTWVT. On Linux it reads BMP
 *   files without compression with 24 or 32 bits per pixel. An empty
 *   string removes the icon. A file it cannot load keeps the icon the
 *   window had.
 * - GTSDL3 reads BMP files, and also PNG files when the driver is built
 *   with a newer version of its graphics library. A file it cannot load,
 *   also an empty string, keeps the icon the window had.
 * - GTXWC reads BMP files with 1, 4, 8, 16, 24 or 32 bits per pixel and
 *   monochrome XBM files, up to 1024 pixels wide and high. Pixels with an
 *   alpha value below 128 are transparent. An empty string removes the
 *   icon. A file it cannot load keeps the icon the window had. Where the
 *   icon is shown depends on the window manager.
 * - GTANSI has no window and does nothing.
 *
 * $NOTES$
 * GtSetIcon() and GtSetIconResource() change the same icon. The window
 * shows the one set last.
 *
 * GtSetIcon() needs a screen driver. Without one it raises error 1901.
 * `cFile` that is missing or not a string raises argument error 1102,
 * also without a screen driver.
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
 * GtSetIconResource(), GtSetTitle(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // a file that does not exist: no error, the result is NIL
   s_Check( 'A missing file gives NIL            ', GtSetIcon( "no-such-icon.ico" ), NIL )
   s_Check( 'Another missing file gives NIL      ', GtSetIcon( "no-such-icon.bmp" ), NIL )

   s_Check( 'No argument: error 1102             ', s_ErrorCode( {|| GtSetIcon() } ), 1102 )
   s_Check( 'NIL: error 1102                     ', s_ErrorCode( {|| GtSetIcon( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102                  ', s_ErrorCode( {|| GtSetIcon( 1 ) } ), 1102 )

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
