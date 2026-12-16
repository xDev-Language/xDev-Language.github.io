/*
 * $DOC$
 * $NAME$
 * SetKey()
 *
 * $ONELINER$
 * Give a key an action block, read it or remove it
 *
 * $SYNTAX$
 * SetKey( nKey, [bAction], [bCondition] ) --> bPrevious
 * SET KEY <nKey> TO <idProcedure>
 * SET KEY <nKey> TO
 *
 * $ARGUMENTS$
 * `nKey` A key code as Inkey() returns it, for example K_F2. The argument
 * is required. A number with decimals is cut to a whole number.
 *
 * `bAction` The block that runs for the key. NIL removes the action of
 * the key. Without `bAction` nothing changes.
 *
 * `bCondition` A block that gets the key code and returns .T. when the
 * action may run. Only SetKeyCheck() evaluates it.
 *
 * $RETURNS$
 * The action block that the key had before the call, NIL when it had
 * none.
 *
 * $DESCRIPTION$
 * SetKey() keeps one list of keys for the whole program. Each key in the
 * list has an action block and may have a condition block.
 *
 * - With only `nKey` SetKey() returns the action of the key and changes
 *   nothing.
 * - With a block as `bAction` the key gets this action. A key that had an
 *   action gets the new one. The condition becomes `bCondition`, or none
 *   when `bCondition` is missing or NIL.
 * - With NIL as `bAction` the key is removed from the list, also when
 *   `bCondition` is given.
 *
 * In every form the result is the action from before the call. The key
 * code is compared as a number. SetKey() does not convert extended key
 * codes, so an action is set for the classic code, as Inkey() returns it
 * without `INKEY_EXT`.
 *
 * Inkey() never runs an action. It returns the key to the program like
 * any other key. NextKey() and LastKey() do not run actions either. The
 * action runs when one of these reads the key with Inkey():
 *
 * - READ. The block gets "", 0 and ReadVar(), the name of the variable of
 *   the active GET in upper case. Before the block a changed GET is
 *   assigned to its variable. After the block the GET shows the variable
 *   again, so the block can change the value. When the block called
 *   ReadKill( .T. ), the READ ends.
 * - MENU TO. The block gets "", 0 and the name of the variable of the
 *   menu in upper case.
 * - DBEdit() and MenuModal(). The block gets "", 0 and "".
 * - TextEdit(). The block gets ProcName() and ProcLine() as they are
 *   inside TextEdit(), and "". Mouse keys and events do not run actions
 *   in TextEdit().
 * - SetKeyCheck(), which a program calls in its own loop with the
 *   arguments it chooses.
 *
 * A key that ran an action is not used further by READ, MENU TO,
 * DBEdit(), MenuModal() and TextEdit(). Other functions that read keys,
 * for example AChoice() and Alert(), do not run the actions.
 *
 * The procedure name is "" and the line is 0 because the runtime has no
 * call stack from which the caller of READ or MENU TO could be read.
 *
 * READ, MENU TO, DBEdit(), MenuModal() and TextEdit() take the action
 * with `SetKey( nKey )` and run it without asking the condition. Only
 * SetKeyCheck() evaluates the condition. SetKeyGet() returns it.
 *
 * The commands are rules of std.ch:
 *
 * - `SET KEY <nKey> TO <idProcedure>` calls
 *   `SetKey( <nKey>, {| _p, _l, _v | <idProcedure>( _p, _l, _v ) } )`.
 *   The procedure gets the same three values as the block.
 * - `SET KEY <nKey> TO` calls `SetKey( <nKey>, NIL )` and removes the
 *   action.
 *
 * SetKeyArray() sets one action for many keys. SetKeySave(),
 * SaveSetKey() and RestSetKey() save and restore the whole list.
 *
 * $NOTES$
 * SetKey() does not need a screen driver.
 *
 * `nKey` that is missing or not a number raises argument error 1102.
 * `bAction` or `bCondition` that is not a code block and not NIL raises
 * argument error 1102 too. The list does not change then.
 *
 * The example puts the keys with KeyPut() before READ and Inkey() read
 * them, so it never waits for a key of the user. It removes every action
 * it set and empties the buffer at the end. The calls with invalid
 * arguments must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * std.ch, inkey.ch
 *
 * $SEEALSO$
 * SetKeyCheck(), SetKeyGet(), SetKeyArray(), SetKeySave(), SaveSetKey(), RestSetKey(), Keyboard(), KeyPut(), Inkey()
 *
 * $DOCEND$
 */

#include "std.ch"
#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

// The values that the procedure of SET KEY got
STATIC s_aSeen := {}

PROCEDURE Main()

   LOCAL GetList := {}
   LOCAL cName := "xDev"
   LOCAL cProcSeen, nLineSeen, cVarSeen
   LOCAL nCount := 0
   LOCAL lAllow := .F.
   LOCAL bCondition
   LOCAL bA := {|| "A" }
   LOCAL bB := {|| "B" }

   CLEAR TYPEAHEAD

   // READ runs the action of K_F2, then Enter ends the READ
   SetKey( K_F2, {| cProc, nLine, cVar | cProcSeen := cProc, nLineSeen := nLine, cVarSeen := cVar } )
   KeyPut( { K_F2, K_ENTER } )
   @ 0, 0 GET cName
   READ

   // SET KEY with a procedure, READ runs it too
   SET KEY K_F4 TO s_OnKey
   KeyPut( { K_F4, K_ENTER } )
   @ 0, 0 GET cName
   READ

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'READ ran the action: procedure ""       ', cProcSeen, "" )
   s_Check( 'line 0                                  ', nLineSeen, 0 )
   s_Check( 'variable "CNAME" as ReadVar() gives it  ', cVarSeen, "CNAME" )
   s_Check( 'SET KEY ... TO s_OnKey got "CNAME"      ', IIF( Len( s_aSeen ) == 3, s_aSeen[ 3 ], NIL ), "CNAME" )
   SET KEY K_F4 TO
   s_Check( 'SET KEY K_F4 TO removes the action      ', SetKey( K_F4 ), NIL )

   // The result is the action from before the call
   s_Check( 'SetKey( K_F5 ) without action is NIL    ', SetKey( K_F5 ), NIL )
   s_Check( 'The first action returns NIL            ', SetKey( K_F5, bA ), NIL )
   s_Check( 'SetKey( K_F5 ) gives the action         ', s_Eval( SetKey( K_F5 ) ), "A" )
   s_Check( 'A new action returns the old one        ', s_Eval( SetKey( K_F5, bB ) ), "A" )
   s_Check( 'NIL removes it and returns the old one  ', s_Eval( SetKey( K_F5, NIL ) ), "B" )
   s_Check( 'Then K_F5 has no action                 ', SetKey( K_F5 ), NIL )

   // Inkey() returns the key and does not run the action
   SetKey( K_F6, {|| nCount++ } )
   KeyPut( K_F6 )
   s_Check( 'Inkey() returns K_F6                    ', Inkey( 0.1 ), K_F6 )
   s_Check( 'and the action did not run              ', nCount, 0 )

   // Only SetKeyCheck() asks the condition
   SetKey( K_F6, {|| nCount++ }, {| nKey | lAllow .AND. nKey == K_F6 } )
   SetKeyGet( K_F6, @bCondition )
   s_Check( 'SetKeyGet() gives the condition         ', ValType( bCondition ), "B" )
   s_Check( 'False condition: SetKeyCheck() is .F.   ', SetKeyCheck( K_F6 ), .F. )
   lAllow := .T.
   s_Check( 'True condition: SetKeyCheck() is .T.    ', SetKeyCheck( K_F6 ), .T. )
   s_Check( 'and the action ran once                 ', nCount, 1 )

   // A new action without a condition removes the condition
   SetKey( K_F6, {|| nCount++ } )
   SetKeyGet( K_F6, @bCondition )
   s_Check( 'The condition is gone                   ', bCondition, NIL )

   s_Check( 'Argument error 1102: no nKey            ', s_ErrorCode( {|| SetKey() } ), 1102 )
   s_Check( 'Argument error 1102: string nKey        ', s_ErrorCode( {|| SetKey( "a" ) } ), 1102 )
   s_Check( 'Argument error 1102: string action      ', s_ErrorCode( {|| SetKey( K_F5, "x" ) } ), 1102 )
   s_Check( 'Argument error 1102: number condition   ', s_ErrorCode( {|| SetKey( K_F5, bA, 1 ) } ), 1102 )
   s_Check( 'After the errors K_F5 has no action     ', SetKey( K_F5 ), NIL )

   // No action and no key stay after the example
   SetKey( K_F2, NIL )
   SetKey( K_F6, NIL )
   CLEAR TYPEAHEAD

RETURN

// The procedure of SET KEY K_F4 TO s_OnKey
STATIC PROCEDURE s_OnKey( cProc, nLine, cVar )

   s_aSeen := { cProc, nLine, cVar }

RETURN

// The result of a block, NIL when the value is not a block
STATIC FUNCTION s_Eval( xBlock )

RETURN IIF( ValType( xBlock ) == "B", Eval( xBlock ), NIL )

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
