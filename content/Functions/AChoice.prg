/*
 * $DOC$
 * $NAME$
 * AChoice()
 *
 * $ONELINER$
 * Execute a pop-up menu
 *
 * $SYNTAX$
 * AChoice( nTop, nLeft, nBottom, nRight, acMenuItems, [alSelectableItems | lSelectableItems], [bUserBlock], [nInitialItem], [nWindowRow] ) --> nPosition
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the window of the menu. Values
 * outside the screen are moved to its edge.
 *
 * `acMenuItems`: an array with the texts of the items. The menu ends at the
 * first element that is not a string.
 *
 * `alSelectableItems`: an array with one element per item. `.F.` means that
 * the item cannot be chosen. An element can also be a code block that
 * returns `.T.` or `.F.`. An item without an element can be chosen.
 *
 * `lSelectableItems`: one logical value for all the items.
 *
 * `bUserBlock`: a code block that takes part in the menu, see below.
 *
 * `nInitialItem`: the item chosen at the start, 1 by default.
 *
 * `nWindowRow`: the row of the window where the first chosen item stands,
 * from 0.
 *
 * $RETURNS$
 * The number of the chosen item. 0 when the user left the menu or when no
 * item can be chosen.
 *
 * $DESCRIPTION$
 * AChoice() shows a list in a window and waits for a choice. A list longer
 * than the window scrolls. AChoice() draws no frame and does not restore the
 * screen.
 *
 * | Key | Action |
 * |---|---|
 * | Up, Down | the previous or next item that can be chosen |
 * | PgUp, PgDn | one window up or down |
 * | Ctrl+Home, Ctrl+End | the first or last item in the window |
 * | Ctrl+PgUp, Ctrl+PgDn | the first or last item of the menu |
 * | Home, End | the first or last item of the menu |
 * | Enter | choose the item |
 * | Esc, Left, Right | leave the menu, the result is 0 |
 * | a letter | the next item that starts with it |
 *
 * With `bUserBlock` the keys from Home down in this table go to the block.
 * The block gets the mode, the number of the current item and its row in the
 * window. The modes are in `achoice.ch`:
 *
 * | Mode | Meaning |
 * |---|---|
 * | `AC_IDLE` | no key waits |
 * | `AC_HITTOP` | a move above the first item |
 * | `AC_HITBOTTOM` | a move below the last item |
 * | `AC_EXCEPT` | a key AChoice() leaves to the block, see LastKey() |
 * | `AC_NOITEM` | no item can be chosen |
 *
 * The block returns what to do next:
 *
 * | Value | Meaning |
 * |---|---|
 * | `AC_ABORT` | leave the menu, the result is 0 |
 * | `AC_SELECT` | choose the current item |
 * | `AC_CONT` | go on |
 * | `AC_GOTO` | go to the next item that starts with the last key |
 *
 * A block that does not return a number means `AC_CONT`.
 *
 * $NOTES$
 * The colors come from SetColor(): the standard color for the items, the
 * enhanced color for the current item and the unselected color for the items
 * that cannot be chosen.
 *
 * AChoice() needs a screen driver.
 *
 * A window position that is not a number, or `acMenuItems` that is not an
 * array, raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * achoice.ch
 *
 * $SEEALSO$
 * LastKey(), SetColor()
 *
 * $DOCEND$
 */

#include "inkey.ch"
#include "achoice.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aMenu      := { "New", "Open", "-------", "Save", "Exit" }
   LOCAL aAvailable := { .T., .T., .F., .T., .T. }
   LOCAL nChoice

   SetColor( "W+/B,N/W,,,W/B" )

   // the user presses Down twice and Enter; the line "-------" is skipped
   Keyboard( Chr( K_DOWN ) + Chr( K_DOWN ) + Chr( K_ENTER ) )
   Check( 'Down, Down, Enter        ', AChoice( 2, 40, 6, 50, aMenu, aAvailable ), 4 )

   // the first letter jumps to the item
   Keyboard( "s" + Chr( K_ENTER ) )
   Check( 'S, Enter                 ', AChoice( 2, 40, 6, 50, aMenu, aAvailable ), 4 )

   Keyboard( Chr( K_END ) + Chr( K_ENTER ) )
   Check( 'End, Enter               ', AChoice( 2, 40, 6, 50, aMenu, aAvailable ), 5 )

   Keyboard( Chr( K_ESC ) )
   Check( 'Esc                      ', AChoice( 2, 40, 6, 50, aMenu, aAvailable ), 0 )

   // a code block decides whether an item is available
   aAvailable[ 2 ] := {|| File( "data.txt" ) }
   Keyboard( Chr( K_DOWN ) + Chr( K_ENTER ) )
   Check( 'Down, Enter, no data.txt ', AChoice( 2, 40, 6, 50, aMenu, aAvailable ), 4 )

   // a user block handles the keys AChoice() leaves to it
   Keyboard( Chr( K_DOWN ) + Chr( K_ENTER ) )
   nChoice := AChoice( 2, 40, 6, 50, aMenu, .T., {| nMode | s_MenuKeys( nMode ) } )
   Check( 'Down, Enter, user block  ', nChoice, 2 )

   // now it is your turn
   nChoice := AChoice( 2, 40, 6, 50, aMenu, { .T., .T., .F., .T., .T. } )
   QOut( "You chose " + IIF( nChoice == 0, "nothing", aMenu[ nChoice ] ) )

   Inkey( 0 )

RETURN

STATIC FUNCTION s_MenuKeys( nMode )

   IF nMode == AC_EXCEPT
      DO CASE
      CASE LastKey() == K_ENTER
         RETURN AC_SELECT
      CASE LastKey() == K_ESC
         RETURN AC_ABORT
      ENDCASE
   ENDIF

RETURN AC_CONT

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
