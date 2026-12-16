/*
 * $DOC$
 * $NAME$
 * TopBar()
 *
 * $ONELINER$
 * Create a new top bar menu object
 *
 * $SYNTAX$
 * TopBar( nRow, nLeft, nRight ) --> oTopBar | NIL
 *
 * $ARGUMENTS$
 * `nRow`: the screen row of the menu.
 * `nLeft`: the first screen column of the menu.
 * `nRight`: the last screen column of the menu.
 *
 * All three are required. A number with decimals is cut to a whole
 * number. The values are not checked against the size of the screen.
 *
 * $RETURNS$
 * A new TopBarMenu object without items and without a selected item. Its
 * class name is `TOPBARMENU`. `NIL` when an argument is missing or is not
 * a number.
 *
 * $DESCRIPTION$
 * TopBar() creates the object only. It draws nothing. The variables `row`,
 * `left` and `right` hold the arguments. `itemCount` and `current` are 0.
 * display() draws the bar.
 *
 * With the colors that SetColor() has at the start of the program, the
 * colors of the menu are `"N/W,W/N,W+/W,W+/N,N+/W,W/N"`. After a change of
 * SetColor() they are taken from it: its fifth, second, fourth, second,
 * first and third color. A missing color is replaced by the first one.
 *
 * The TopBarMenu entry describes the variables and the methods of the
 * object. Its items are MenuItem objects, usually each one with a submenu
 * made by Popup(). MenuModal() runs the menu with the keys and the mouse.
 *
 * $NOTES$
 * TopBar() raises no argument error. A wrong argument gives `NIL`, also
 * without a screen driver. With three numbers TopBar() needs a screen
 * driver. Without one it raises error 1901.
 *
 * The example puts the keys with KeyPut() before MenuModal(), so it does
 * not wait for the user. It saves the screen first and restores it at the
 * end, because the bar stays on the screen. s_ErrorCode() shows that a
 * wrong argument raises no error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * button.ch for the HT constants
 *
 * $SEEALSO$
 * TopBarMenu, MenuItem, Popup(), MenuModal(), SetColor()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL oBar  := TopBar( 0, 0, MaxCol() )
   LOCAL oFile := Popup()
   LOCAL cScreen
   LOCAL nId
   LOCAL lClosed

   // A new object without items
   s_Check( 'TopBar() gives an object             ', ValType( oBar ), "O" )
   s_Check( 'of the class TOPBARMENU              ', oBar:ClassName(), "TOPBARMENU" )
   s_Check( 'row is 0                             ', oBar:row, 0 )
   s_Check( 'left is 0                            ', oBar:left, 0 )
   s_Check( 'right is MaxCol()                    ', oBar:right, MaxCol() )
   s_Check( 'no items                             ', oBar:itemCount, 0 )
   s_Check( 'no selected item                     ', oBar:current, 0 )
   s_Check( 'the default colors                   ', oBar:colorSpec, "N/W,W/N,W+/W,W+/N,N+/W,W/N" )
   s_Check( 'Decimals are cut: row is 1           ', TopBar( 1.8, 2, 30 ):row, 1 )

   // Wrong arguments give NIL without an error
   s_Check( 'TopBar() without arguments is NIL    ', TopBar(), NIL )
   s_Check( 'TopBar( 0, 0 ) is NIL                ', TopBar( 0, 0 ), NIL )
   s_Check( 'TopBar( "0", 0, 10 ) is NIL          ', TopBar( "0", 0, 10 ), NIL )
   s_Check( 'and raises no error                  ', s_ErrorCode( {|| TopBar( "0", 0, 10 ) } ), 0 )

   // A bar with one submenu
   oFile:addItem( MenuItem( "&Open", {|| NIL }, 0, "", 1 ) )
   oFile:addItem( MenuItem( "&Save", {|| NIL }, 0, "", 2 ) )
   oBar:addItem( MenuItem( "&File", oFile, 0, "", 10 ) )
   s_Check( 'One item on the bar                  ', oBar:itemCount, 1 )
   s_Check( 'Alt+F selects the item 1             ', oBar:getAccel( K_ALT_F ), 1 )

   // MenuModal() with the keys put first: Enter opens "File", Down selects
   // "Save", Enter chooses it. Nothing is printed while the menu is shown
   Keyboard( "" )
   KeyPut( K_ENTER )
   KeyPut( K_DOWN )
   KeyPut( K_ENTER )
   cScreen := SaveScreen( 0, 0, MaxRow(), MaxCol() )
   nId := MenuModal( oBar, 1 )
   lClosed := ! oFile:isOpen()
   RestScreen( 0, 0, MaxRow(), MaxCol(), cScreen )
   s_Check( 'MenuModal() returns the ID 2         ', nId, 2 )
   s_Check( 'and the submenu is closed            ', lClosed, .T. )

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
