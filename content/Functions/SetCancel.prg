/*
 * $DOC$
 * $NAME$
 * SetCancel()
 *
 * $ONELINER$
 * Return and optionally change whether Alt+C ends the program
 *
 * $SYNTAX$
 * SetCancel( [lToggle] ) --> lCurrentSetting
 *
 * $ARGUMENTS$
 * `lToggle`: `.T.`: Alt+C ends the program. `.F.`: Alt+C is an ordinary
 * key. Without it, or with `NIL`, the setting stays.
 *
 * $RETURNS$
 * The setting from before the call.
 *
 * $DESCRIPTION$
 * With the setting `.T.` the key Alt+C ends the program, as QUIT does.
 * The key is checked when the program reads the keyboard, for example in
 * Inkey(), NextKey() or a READ. The key itself does not reach the program.
 *
 * With `.F.` Alt+C is an ordinary key: Inkey() returns `K_ALT_C`, 302.
 *
 * Alt+C works so in every screen driver. Ctrl+Break differs:
 *
 * - GTANSI on Windows: with `.T.` Ctrl+Break ends the program as Alt+C
 *   does, and the console gets back its colors, cursor and title. With
 *   `.F.` Ctrl+Break is ignored.
 * - GTANSI reads Ctrl+C as an ordinary key on Windows and on Linux. It
 *   does not end the program.
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW do not end the program on
 *   Ctrl+Break, whatever the setting.
 *
 * SetCancel() and `Set( _SET_CANCEL )` share one setting. A change made by
 * one is seen by the other. `Set( _SET_CANCEL, "OFF" )` and
 * `Set( _SET_CANCEL, "ON" )` accept the words as well, SetCancel() takes
 * only a logical value. The commands SET CANCEL ON, SET CANCEL OFF and
 * SET CANCEL ( lToggle ) change the same setting.
 *
 * $NOTES$
 * The setting is `.T.` when the program starts.
 *
 * Only a key read from the screen driver counts. Alt+C put into the
 * keyboard buffer by the program, for example with KEYBOARD, does not end
 * it.
 *
 * SetCancel() itself does not need a screen driver.
 *
 * `lToggle` that is not a logical value and not `NIL` raises argument
 * error 1102. The setting then stays.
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
 * Inkey(), SetKey(), Quit()
 *
 * $DOCEND$
 */

#include "set.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld := SetCancel()

   s_Check( 'The setting at start is .T.     ', lOld, .T. )
   s_Check( 'SetCancel( .F. ) returns old    ', SetCancel( .F. ), lOld )
   s_Check( 'Now SetCancel() gives .F.       ', SetCancel(), .F. )
   s_Check( 'Set( _SET_CANCEL ) gives .F.    ', Set( _SET_CANCEL ), .F. )
   s_Check( 'NIL keeps the setting           ', SetCancel( NIL ), .F. )

   s_Check( 'String: error 1102              ', s_ErrorCode( {|| SetCancel( "ON" ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| SetCancel( 1 ) } ), 1102 )
   s_Check( 'The error kept the setting      ', SetCancel(), .F. )

   // with the setting .F. Alt+C is an ordinary key
   QOut( "Press Alt+C" )
   s_Check( 'Alt+C came as key 302           ', Inkey( 0 ), 302 )

   // back to the setting from the start
   SetCancel( lOld )
   s_Check( 'Restored                        ', SetCancel(), lOld )

   // wait for a key before the window closes
   QOut( "Press any key other than Alt+C" )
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
