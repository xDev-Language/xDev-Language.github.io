/*
 * $DOC$
 * $NAME$
 * IsPrinter()
 *
 * $ONELINER$
 * Check whether a printer port can be opened for writing
 *
 * $SYNTAX$
 * IsPrinter( [cPort] ) --> lReady
 *
 * $ARGUMENTS$
 * `cPort`: the name of the port or device to check. Without it, or with
 * `NIL`, IsPrinter() checks the first parallel port of the system:
 * `LPT1` on Windows, `/dev/lp0` on Linux.
 *
 * $RETURNS$
 * `.T.` when the port could be opened for writing, `.F.` when it could
 * not.
 *
 * $DESCRIPTION$
 * IsPrinter() opens the port for writing and closes it at once. Nothing
 * is sent to the port. The result only says that the port exists and the
 * program may write to it. It does not ask the printer whether it is
 * switched on, has paper or is online.
 *
 * - On Windows the name must already exist. A computer without a parallel
 *   port gives `.F.` for `LPT1`, also when a printer is installed in the
 *   system. The port is opened without sharing, so a port or a file that
 *   is open at that moment gives `.F.`.
 * - On Linux the name must already exist and the program must have the
 *   right to write to it. The port is opened so that the call does not
 *   wait for the device.
 *
 * `cPort` is any name the system can open, so the name of a device such as
 * `NUL` or `/dev/null`, or of an existing file the program may write to,
 * gives `.T.` too. A name that does not exist gives `.F.`, no file is
 * created.
 *
 * IsPrinter() does not look at SET PRINTER TO. It checks only the name it
 * gets, or the default port.
 *
 * $NOTES$
 * IsPrinter() does not need a screen driver.
 *
 * `cPort` that is not a string and not `NIL` raises argument error 1102.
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
 * PRow(), PCol(), DevPos()
 *
 * $DOCEND$
 */

PROCEDURE Main()

#if OS_LINUX
   LOCAL cNull := "/dev/null"
#else
   LOCAL cNull := "NUL"
#endif

   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| IsPrinter( 1 ) } ), 1102 )
   s_Check( 'Logical: error 1102             ', s_ErrorCode( {|| IsPrinter( .T. ) } ), 1102 )

   // a name that does not exist: no file is created
   s_Check( 'Missing name gives .F.          ', IsPrinter( "no-such-printer-port.prn" ), .F. )
   s_Check( 'File was not created            ', File( "no-such-printer-port.prn" ), .F. )

   // the null device can be opened for writing, nothing is written to it
   s_Check( 'Null device gives .T.           ', IsPrinter( cNull ), .T. )

   // NIL checks the default port, as no argument
   s_Check( 'NIL is the same as no argument  ', IsPrinter( NIL ), IsPrinter() )

   // the default port depends on the computer
   QOut( "Default port ready: " + IIF( IsPrinter(), ".T.", ".F." ) )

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
