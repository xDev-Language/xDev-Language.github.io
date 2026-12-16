/*
 * $DOC$
 * $NAME$
 * GtDispImage()
 *
 * $ONELINER$
 * Show an image file on the window
 *
 * $SYNTAX$
 * GtDispImage( cFile, [nLeft], [nTop], [nRight], [nBottom] ) --> lShown
 *
 * $ARGUMENTS$
 * `cFile`: the name of the image file, with a path when it is not in the
 * current folder. The formats the drivers read are listed below. An empty
 * string draws the text of the screen again over the images, except in
 * GTXWC.
 *
 * `nLeft`, `nTop`: the top left corner of the image in pixels, counted
 * from 0 at the top left corner of the screen. They are used only
 * together. Without one of them the image covers the whole screen.
 *
 * `nRight`, `nBottom`: the bottom right corner in pixels, which is part of
 * the area. They are used only together and only with `nLeft` and `nTop`.
 * Without them the image has its own size.
 *
 * $RETURNS$
 * `.T.` when the driver drew the image, `.F.` when it did not.
 *
 * $DESCRIPTION$
 * GtDispImage() reads an image file and draws it on the window. The
 * pixels are those of the drawing surface of the screen, which
 * GtGetScreenWidth() and GtGetScreenHeight() measure. The parts of the
 * image outside the screen are cut off. Pixels of the image that are
 * partly transparent are mixed with what is under them.
 *
 * The image covers the text cells under it. A later GtDispImage() with an
 * empty `cFile` and the same coordinates draws the text of these cells
 * again, without coordinates the text of the whole screen.
 *
 * Where the drivers draw the image:
 *
 * - Without `nLeft` and `nTop`, GTWVT, GTSDL3 and GTGLFW stretch the image
 *   over the whole screen. GTXWC draws it in its own size at the top left
 *   corner.
 * - With `nLeft` and `nTop` only, every driver draws the image in its own
 *   size from that corner.
 * - With all four coordinates, GTWVT, GTSDL3 and GTGLFW stretch the image
 *   to fill the area. GTXWC draws it in its own size and cuts it at
 *   `nRight` and `nBottom`.
 *
 * GTWVT and GTSDL3 smooth a stretched image, GTGLFW takes the nearest
 * pixel. GTWVT counts the pixels at a display scale of 100 %. With a
 * larger scale the image is larger on the monitor.
 *
 * The file formats:
 *
 * - GTWVT reads BMP and PNG files.
 * - GTGLFW on Windows reads BMP and PNG files up to 16384 pixels wide and
 *   high. On Linux it reads only BMP files without compression with 24 or
 *   32 bits per pixel and draws them without transparency.
 * - GTSDL3 reads BMP files, and also PNG files when the driver is built
 *   with a newer version of its graphics library.
 * - GTXWC reads BMP files with 1, 4, 8, 16, 24 or 32 bits per pixel and
 *   monochrome XBM files. It draws only inside the area set by GSetClip(),
 *   the other drivers do not look at that area.
 * - GTANSI has no window, does nothing and returns `.F.`.
 *
 * GtDispImage() returns `.F.` when the file does not exist or has a format
 * the driver does not read, when `nRight` is smaller than `nLeft` or
 * `nBottom` is smaller than `nTop`, and when the area lies wholly outside
 * the screen. GTXWC returns `.T.` also for an area outside the screen,
 * where it draws nothing. An empty `cFile` gives `.T.` in GTWVT, GTSDL3
 * and GTGLFW when the area touches the screen. GTXWC does not draw the
 * text again and returns `.F.` for an empty `cFile`.
 *
 * $NOTES$
 * GTWVT opens its window, when it is not open yet, before it draws.
 *
 * GtDispImage() needs a screen driver. Without one it raises error 1901.
 * `cFile` that is missing or not a string and a coordinate that is not a
 * number or NIL raise argument error 1102, also without a screen driver.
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
 * GtGetScreenWidth(), GtGetScreenHeight(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   QOut( "Some text under the image" )

   // a file that does not exist: .F. in every driver
   s_Check( 'A missing file                      ', GtDispImage( "no-such-image.bmp" ), .F. )
   s_Check( 'A missing file at 10, 10            ', GtDispImage( "no-such-image.png", 10, 10 ), .F. )
   s_Check( 'A missing file in an area           ', GtDispImage( "no-such-image.png", 10, 10, 99, 49 ), .F. )

   // the text back: only some drivers do it, the result only has to be logical
   s_Check( 'Text back on the whole screen       ', ValType( GtDispImage( "" ) ), "L" )
   s_Check( 'Text back in an area                ', ValType( GtDispImage( "", 0, 0, 99, 49 ) ), "L" )

   // areas the drivers refuse
   s_Check( 'Area outside the screen             ', GtDispImage( "", 100000, 100000 ), .F. )
   s_Check( 'nRight smaller than nLeft           ', GtDispImage( "", 10, 10, 5, 50 ), .F. )

   s_Check( 'No argument: error 1102             ', s_ErrorCode( {|| GtDispImage() } ), 1102 )
   s_Check( 'Number cFile: error 1102            ', s_ErrorCode( {|| GtDispImage( 1 ) } ), 1102 )
   s_Check( 'String nLeft: error 1102            ', s_ErrorCode( {|| GtDispImage( "", "10", 10 ) } ), 1102 )
   s_Check( 'Logical nBottom: error 1102         ', s_ErrorCode( {|| GtDispImage( "", 0, 0, 9, .T. ) } ), 1102 )
   s_Check( 'NIL coordinates are allowed         ', s_ErrorCode( {|| GtDispImage( "", NIL, NIL, NIL, NIL ) } ), 0 )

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
