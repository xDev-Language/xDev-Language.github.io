/*
 * $DOC$
 * $NAME$
 * TBrowse
 *
 * $ONELINER$
 * Table that browses rows of data
 *
 * $SYNTAX$
 * TBrowseNew( [nTop], [nLeft], [nBottom], [nRight] ) --> oTBrowse
 * TBrowseDB( [nTop], [nLeft], [nBottom], [nRight] ) --> oTBrowse
 *
 * $ARGUMENTS$
 * `nTop, nLeft, nBottom, nRight`: the screen area of the browse. The default is the whole
 * screen.
 *
 * $RETURNS$
 * A new TBrowse object without columns.
 *
 * $DESCRIPTION$
 * A browse shows rows of any data source: an array, a database file or a text. Three code
 * blocks move in the data: `goTopBlock`, `goBottomBlock` and `skipBlock`. TBColumn objects
 * return the values.
 *
 * TBrowseDB() sets the three blocks for the current work area. TBrowseNew() leaves them to
 * the program.
 *
 * The movement methods note the change of the screen. stabilize() carries it out step by
 * step, forceStable() does it all at once.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `autoLite` | .T. highlights the current cell. The default is .T. |
 * | `border` | Eight characters drawn around the browse, or an empty text. |
 * | `cargo` | Any value of the program. |
 * | `colCount` | Number of columns. Read-only. |
 * | `colorSpec` | Color pairs of the browse. The columns choose them by number. The default is SetColor(). |
 * | `colPos` | Column of the cursor, from 1. |
 * | `colSep` | Column separator. The default is a space. |
 * | `footSep` | Footing separator. |
 * | `freeze` | Number of columns on the left that do not scroll. |
 * | `goBottomBlock` | Code block that moves to the last row of the data. |
 * | `goTopBlock` | Code block that moves to the first row of the data. |
 * | `headSep` | Heading separator. |
 * | `hitBottom` | .T. when the cursor tried to pass the end of the data. |
 * | `hitTop` | .T. when the cursor tried to pass the beginning of the data. |
 * | `leftVisible` | First visible column that is not frozen. Read-only. |
 * | `mColPos` | Column under the mouse. |
 * | `message` | Text that describes the browse. The program can show it on a status line. |
 * | `mRowPos` | Data row under the mouse. |
 * | `nBottom` | Bottom screen row. |
 * | `nLeft` | Left screen column. |
 * | `nRight` | Right screen column. |
 * | `nTop` | Top screen row. |
 * | `rightVisible` | Last visible column that is not frozen. Read-only. |
 * | `rowCount` | Number of visible data rows. Read-only. |
 * | `rowPos` | Row of the cursor, from 1. |
 * | `skipBlock` | Code block that moves in the data. It receives the number of rows, negative for backward, and returns how many rows it moved. |
 * | `stable` | .T. when everything is on the screen. |
 *
 * $METHODS$
 * **Cursor movement**
 *
 * | Method | Description |
 * |---|---|
 * | `down() --> self` | Moves the cursor down one row. |
 * | `end() --> self` | Moves the cursor to the last visible column. |
 * | `goBottom() --> self` | Moves to the last row of the data. |
 * | `goTop() --> self` | Moves to the first row of the data. |
 * | `home() --> self` | Moves the cursor to the first visible column. |
 * | `left() --> self` | Moves the cursor one column to the left. |
 * | `pageDown() --> self` | Moves down one screen of rows. |
 * | `pageUp() --> self` | Moves up one screen of rows. |
 * | `panEnd() --> self` | Moves the cursor to the last column. |
 * | `panHome() --> self` | Moves the cursor to the first column. |
 * | `panLeft() --> self` | Moves the view one column to the left. |
 * | `panRight() --> self` | Moves the view one column to the right. |
 * | `right() --> self` | Moves the cursor one column to the right. |
 * | `up() --> self` | Moves the cursor up one row. |
 *
 * **Columns**
 *
 * | Method | Description |
 * |---|---|
 * | `addColumn( oTBColumn ) --> self` | Adds a column at the end. |
 * | `colWidth( nColumn ) --> nWidth` | Returns the width of a column on the screen, or 0 when there is no such column. |
 * | `delColumn( nPosition ) --> oTBColumn` | Removes a column and returns it. |
 * | `getColumn( nColumn ) --> oTBColumn` | Returns a column, or NIL when there is no such column. |
 * | `insColumn( nPosition, oTBColumn ) --> oTBColumn` | Inserts a column and returns it. |
 * | `setColumn( nColumn, oTBColumn ) --> oTBColumn` | Replaces a column and returns the old one. |
 *
 * **Display**
 *
 * | Method | Description |
 * |---|---|
 * | `colorRect( aRect, aColors ) --> self` | Changes the colors of a group of cells. aRect is `{ nTop, nLeft, nBottom, nRight }` in rows and columns of the browse, aColors holds the numbers of the normal and the highlighted color. |
 * | `configure() --> self` | Computes the layout again, for example after a change of a column. |
 * | `deHilite() --> self` | Draws the current cell without the highlight. |
 * | `forceStable() --> self` | Stabilizes the browse to the end. |
 * | `hilite() --> self` | Highlights the current cell. |
 * | `invalidate() --> self` | Draws everything again at the next stabilization, without reading the data. |
 * | `refreshAll() --> self` | Reads and draws all rows at the next stabilization. |
 * | `refreshCurrent() --> self` | Reads and draws the current row at the next stabilization. |
 * | `stabilize() --> lStable` | Does one step of the stabilization. Returns .T. when the browse is stable. |
 *
 * **Keys, mouse and settings**
 *
 * | Method | Description |
 * |---|---|
 * | `applyKey( nKey ) --> nResult` | Runs the action of a key. Returns TBR_CONTINUE, TBR_EXIT, or TBR_EXCEPTION when the key has no action. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTCELL, HTHEADING, HTFOOTING, HTHEADSEP, HTFOOTSEP, HTCOLSEP or a border constant, otherwise HTNOWHERE. |
 * | `setKey( nKey, [bBlock] ) --> bPrevious` | Sets the code block of a key. It receives the browse and the key and returns one of the TBR results. NIL removes the key. Key 0 takes all keys without an action. |
 * | `setstyle( nStyle, [lNewSetting] ) --> self` | Stores a logical setting under a number. The browse does not use these settings. Own numbers start with TBR_CUSTOM. |
 *
 * $NOTES$
 * applyKey() knows these keys from the start: the arrows, Home, End, PgUp, PgDn, the same
 * keys with Ctrl except Ctrl+Up and Ctrl+Down, Esc and the left mouse button. Esc returns
 * TBR_EXIT.
 *
 * $EXAMPLES$
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * tbrowse.ch for the TBR constants, button.ch for the HT constants
 *
 * $SEEALSO$
 * TBrowseNew(), TBColumnNew(), TBColumn, Scrollbar, ListBox
 *
 * $DOCEND$
 */

#include "inkey.ch"
#include "tbrowse.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aData   := { { "Anna", "Gdańsk" }, { "Jan", "Kraków" }, { "Ewa", "Warszawa" }, { "Piotr", "Lublin" } }
   LOCAL nRow    := 1
   LOCAL oBrowse := TBrowseNew( 2, 4, 8, 30 )

   oBrowse:headSep       := "─"
   oBrowse:goTopBlock    := {|| nRow := 1 }
   oBrowse:goBottomBlock := {|| nRow := Len( aData ) }
   oBrowse:skipBlock     := {| n, nOld | nOld := nRow, nRow := Max( 1, Min( Len( aData ), nRow + n ) ), nRow - nOld }
   oBrowse:addColumn( TBColumnNew( "Name", {|| PadR( aData[ nRow ][ 1 ], 10 ) } ) )
   oBrowse:addColumn( TBColumnNew( "City", {|| PadR( aData[ nRow ][ 2 ], 10 ) } ) )

   Scroll()
   DispOutAt( 10, 4, "Arrows move the cursor. Esc exits." )

   DO WHILE .T.
      oBrowse:forceStable()
      IF oBrowse:applyKey( Inkey( 0, INKEY_KEYBOARD ) ) == TBR_EXIT
         EXIT
      ENDIF
   ENDDO

   RETURN
