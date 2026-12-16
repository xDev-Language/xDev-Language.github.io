/*
 * $DOC$
 * $NAME$
 * GtSetIconResource()
 *
 * $ONELINER$
 * Set the icon of the window from a resource of the program
 *
 * $SYNTAX$
 * GtSetIconResource( cName ) --> NIL
 *
 * $ARGUMENTS$
 * `cName`: the name of an icon resource in the program file. Windows also
 * takes a resource number written as a string that starts with "#", for
 * example "#1" for the resource number 1.
 *
 * $RETURNS$
 * NIL, also when the resource does not exist. The program cannot learn
 * whether the icon was changed.
 *
 * $DESCRIPTION$
 * GtSetIconResource() loads the icon resource `cName` from the program
 * file and makes it the icon of the window, the one in the title bar and
 * in the task bar. Only Windows programs have icon resources.
 *
 * When a program is built on Windows with an .ico file among the input
 * files, the xDev compiler stores that icon in the program as the icon
 * resource number 1. GtSetIconResource( "#1" ) then shows it on the
 * window.
 *
 * - GTWVT loads the icon in the icon size the system uses and gives the
 *   same picture to the title bar and to the task bar. Before the window
 *   opens it keeps the icon for the window to come. A name it cannot find
 *   removes the icon set before with GtSetIcon() or GtSetIconResource()
 *   and the window gets the default icon again.
 * - GTSDL3 on Windows loads the icon in the icon size the system uses. A
 *   name it cannot find also removes the icon the window had.
 * - GTGLFW on Windows loads the icon like GTWVT. A name it cannot find
 *   keeps the icon the window had.
 * - GTSDL3 and GTGLFW on Linux, GTXWC and GTANSI do nothing.
 *
 * $NOTES$
 * `cName` must be a string. A resource number given as a number raises an
 * error, write it as "#" followed by the number instead.
 *
 * GtSetIcon() and GtSetIconResource() change the same icon. The window
 * shows the one set last.
 *
 * GtSetIconResource() needs a screen driver. Without one it raises error
 * 1901. `cName` that is missing or not a string raises argument error
 * 1102, also without a screen driver.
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
 * GtSetIcon(), GtSetTitle(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // a name that does not exist: no error, the result is NIL
   s_Check( 'A missing name gives NIL            ', GtSetIconResource( "NO_SUCH_ICON" ), NIL )

   // the icon of the program, when it was built with an .ico file
   s_Check( 'Resource "#1" gives NIL             ', GtSetIconResource( "#1" ), NIL )

   s_Check( 'No argument: error 1102             ', s_ErrorCode( {|| GtSetIconResource() } ), 1102 )
   s_Check( 'NIL: error 1102                     ', s_ErrorCode( {|| GtSetIconResource( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102                  ', s_ErrorCode( {|| GtSetIconResource( 1 ) } ), 1102 )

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
