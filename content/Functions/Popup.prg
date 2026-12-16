/*
 * $DOC$
 * $NAME$
 * Popup()
 *
 * $ONELINER$
 * Create a new pop-up menu object
 *
 * $SYNTAX$
 * Popup( [nTop], [nLeft], [nBottom], [nRight] ) --> oPopUp
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the top row and the left column of the menu. Without
 * them the menu is placed by `nBottom` and `nRight`, or it is centered on
 * the screen.
 * `nBottom`, `nRight`: the bottom row and the right column of the menu.
 * They are used only to place the menu when `nTop` or `nLeft` is missing.
 *
 * Each argument can be omitted or `NIL`. A number with decimals is cut to
 * a whole number.
 *
 * $RETURNS$
 * A new PopUpMenu object, closed and without items. Its class name is
 * `POPUPMENU`.
 *
 * $DESCRIPTION$
 * Popup() creates the object only. It draws nothing. The variables `top`,
 * `left`, `bottom` and `right` hold the arguments, and an argument that is
 * missing gives `NIL`. `itemCount` and `current` are 0.
 *
 * The menu gets its place when it is opened or displayed:
 *
 * - without `nTop` the top row is `nBottom` minus the number of items
 *   minus 1. Without `nBottom` too, the menu is centered between the top
 *   and the bottom of the screen.
 * - without `nLeft` the left column is `nRight` minus the width minus 1.
 *   Without `nRight` too, the menu is centered between the left and the
 *   right side of the screen.
 * - a menu that would go past the bottom or the right side of the screen
 *   is moved up or left, and never above row 0 or left of column 0.
 * - then `bottom` becomes `top` plus the number of items plus 1, and
 *   `right` becomes `left` plus `width` plus 1. A given `nBottom` or
 *   `nRight` is replaced.
 *
 * The default border is a single line, `B_SINGLE + SEPARATOR_SINGLE` of
 * box.ch and button.ch. With the colors that SetColor() has at the start
 * of the program, the colors of the menu are
 * `"N/W,W/N,W+/W,W+/N,N+/W,W/N"`. After a change of SetColor() they are
 * taken from it: its fifth, second, fourth, second, first and third color.
 * A missing color is replaced by the first one.
 *
 * The PopUpMenu entry describes the variables and the methods of the
 * object. MenuModal() runs a menu with the keys and the mouse.
 *
 * $NOTES$
 * An argument that is given and is neither a number nor `NIL` raises
 * argument error 1102. This check comes first. Then Popup() needs a screen
 * driver. Without one it raises error 1901.
 *
 * A pop-up menu can be the top menu of MenuModal(). After Esc MenuModal()
 * closes it. After a chosen item the menu stays open, and the program
 * closes it with close().
 *
 * The example puts the keys with KeyPut() before MenuModal(), so it does
 * not wait for the user. close() restores the screen under the menu.
 * s_ErrorCode() catches the argument error so that the example continues.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * box.ch and button.ch for the border constants and MENU_SEPARATOR
 *
 * $SEEALSO$
 * PopUpMenu, MenuItem, TopBar(), MenuModal(), SetColor()
 *
 * $DOCEND$
 */

#include "box.ch"
#include "button.ch"
#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL oMenu := Popup()
   LOCAL cScreen
   LOCAL aResult
   LOCAL lRestored
   LOCAL nId

   // A new object without a place
   s_Check( 'Popup() gives an object              ', ValType( oMenu ), "O" )
   s_Check( 'of the class POPUPMENU               ', oMenu:ClassName(), "POPUPMENU" )
   s_Check( 'top is NIL                           ', oMenu:top, NIL )
   s_Check( 'left is NIL                          ', oMenu:left, NIL )
   s_Check( 'bottom is NIL                        ', oMenu:bottom, NIL )
   s_Check( 'right is NIL                         ', oMenu:right, NIL )
   s_Check( 'no items                             ', oMenu:itemCount, 0 )
   s_Check( 'no selected item                     ', oMenu:current, 0 )
   s_Check( 'the menu is closed                   ', oMenu:isOpen(), .F. )
   s_Check( 'the default border                   ', oMenu:border, B_SINGLE + SEPARATOR_SINGLE )
   s_Check( 'the default colors                   ', oMenu:colorSpec, "N/W,W/N,W+/W,W+/N,N+/W,W/N" )

   // The arguments
   oMenu := Popup( 2, 4 )
   s_Check( 'Popup( 2, 4 ): top is 2              ', oMenu:top, 2 )
   s_Check( 'left is 4                            ', oMenu:left, 4 )
   s_Check( 'bottom is NIL                        ', oMenu:bottom, NIL )
   s_Check( 'Decimals are cut: top is 2           ', Popup( 2.9, 4.5 ):top, 2 )

   // open() places the menu and close() restores the screen. Nothing is
   // printed while the menu is open, the results are kept and checked later
   s_AddItems( oMenu )
   cScreen := SaveScreen( 0, 0, MaxRow(), MaxCol() )
   oMenu:open()
   aResult := { oMenu:isOpen(), oMenu:top, oMenu:bottom, oMenu:right - oMenu:left - oMenu:width }
   oMenu:close()
   lRestored := SaveScreen( 0, 0, MaxRow(), MaxCol() ) == cScreen
   s_Check( 'open(): the menu is open             ', aResult[ 1 ], .T. )
   s_Check( 'top stays 2                          ', aResult[ 2 ], 2 )
   s_Check( 'bottom is top + 3 items + 1          ', aResult[ 3 ], 6 )
   s_Check( 'right is left + width + 1            ', aResult[ 4 ], 1 )
   s_Check( 'close(): the menu is closed          ', oMenu:isOpen(), .F. )
   s_Check( 'and the screen is restored           ', lRestored, .T. )

   // Placed by the bottom row and the right column
   oMenu := Popup( NIL, NIL, 10, 40 )
   s_AddItems( oMenu )
   oMenu:open()
   aResult := { oMenu:top, oMenu:bottom, oMenu:right }
   oMenu:close()
   s_Check( 'Popup( NIL, NIL, 10, 40 ): top is 6  ', aResult[ 1 ], 6 )
   s_Check( 'bottom is 10                         ', aResult[ 2 ], 10 )
   s_Check( 'right is 40                          ', aResult[ 3 ], 40 )

   // Centered
   oMenu := Popup()
   s_AddItems( oMenu )
   oMenu:open()
   aResult := { oMenu:top }
   oMenu:close()
   s_Check( 'Popup(): centered top row            ', aResult[ 1 ], Int( ( MaxRow() + 1 - 5 ) / 2 ) )

   // MenuModal() with the keys put first: Down selects "Save", Enter chooses it
   Keyboard( "" )
   KeyPut( K_DOWN )
   KeyPut( K_ENTER )
   cScreen := SaveScreen( 0, 0, MaxRow(), MaxCol() )
   nId := MenuModal( oMenu, 1 )
   oMenu:close()
   lRestored := SaveScreen( 0, 0, MaxRow(), MaxCol() ) == cScreen
   s_Check( 'MenuModal() returns the ID 2         ', nId, 2 )
   s_Check( 'and the screen is restored           ', lRestored, .T. )

   s_Check( 'Argument error 1102: string top      ', s_ErrorCode( {|| Popup( "2" ) } ), 1102 )
   s_Check( 'Argument error 1102: logical right   ', s_ErrorCode( {|| Popup( 2, 4, 10, .T. ) } ), 1102 )

RETURN

// Three items with the IDs 1, 2 and 3
STATIC PROCEDURE s_AddItems( oMenu )

   oMenu:addItem( MenuItem( "&Open", {|| NIL }, 0, "", 1 ) )
   oMenu:addItem( MenuItem( "&Save", {|| NIL }, 0, "", 2 ) )
   oMenu:addItem( MenuItem( "&Close", {|| NIL }, 0, "", 3 ) )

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
