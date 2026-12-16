/*
 * $DOC$
 * $NAME$
 * GtOpenUrl()
 *
 * $ONELINER$
 * Open an address in the program the system assigns to it
 *
 * $SYNTAX$
 * GtOpenUrl( cUrl ) --> lOpened
 *
 * $ARGUMENTS$
 * `cUrl`: the address to open, such as a web address that starts with
 * `https:` or a `mailto:` address.
 *
 * $RETURNS$
 * `.T.` when the system accepted the address and started the program for
 * it, `.F.` when it could not or the driver cannot open addresses.
 *
 * $DESCRIPTION$
 * GtOpenUrl() passes the address to the system, which opens it in the
 * program assigned to it, a web address in the default browser. The
 * function does not wait for that program. The program goes on at once.
 *
 * - GTWVT and GTGLFW on Windows give the address to the shell of the
 *   system to open. It can also be the name of a file or a folder.
 * - GTSDL3 gives the address to the system.
 * - GTXWC starts the opener program of the desktop. The address must start
 *   with a scheme: a letter, then letters, digits, `+`, `-` or `.`, then
 *   `:`. An empty address or one without a scheme gives `.F.`. The result
 *   is `.T.` only when the program started.
 * - GTGLFW on Linux starts the opener program of the desktop. The result
 *   is `.F.` when the program is missing, otherwise `.T.`, also when the
 *   address cannot be opened. On other systems GTGLFW returns `.F.`.
 * - GTANSI has no window. It opens nothing and returns `.F.`.
 *
 * $NOTES$
 * GTXWC and GTGLFW return `.F.` for an address with `Chr( 0 )` in it.
 *
 * GtOpenUrl() needs a screen driver. Without one it raises error 1901.
 * `cUrl` that is missing or not a string raises argument error 1102, also
 * without a screen driver.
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
 * GtFileDialog(), GtPlaySound(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // only the argument errors are checked here, no address is opened
   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtOpenUrl() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtOpenUrl( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtOpenUrl( 1 ) } ), 1102 )
   s_Check( 'Array: error 1102               ', s_ErrorCode( {|| GtOpenUrl( {} ) } ), 1102 )

   // wait for a key before the window closes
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
