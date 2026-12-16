/*
 * $DOC$
 * $NAME$
 * Scrollbar
 *
 * $ONELINER$
 * Bar that shows a position in a range
 *
 * $SYNTAX$
 * ScrollBar( nStart, nEnd, nOffset, [bBlock], [nOrient] ) --> oScrollBar
 *
 * $ARGUMENTS$
 * `nStart, nEnd`: the positions of the two arrows, rows of a vertical bar or columns of a
 * horizontal one.
 * `nOffset`: the column of a vertical bar or the row of a horizontal one.
 * `bBlock`: the code block stored in `sBlock`.
 * `nOrient`: 1 for a vertical bar, 2 for a horizontal one. The default is 1.
 *
 * $RETURNS$
 * A new ScrollBar object, or NIL when nStart, nEnd or nOffset is not a number.
 *
 * $DESCRIPTION$
 * A scroll bar has an arrow at each end and a thumb between them. The place of the thumb
 * follows from `current` and `total`.
 *
 * A vertical scroll bar can be assigned to `vScroll` of a ListBox object, which then
 * updates it.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `barLength` | Number of positions between the arrows. Read-only. |
 * | `bitmaps` | Kept for compatibility. The text screen does not use it. |
 * | `cargo` | Any value of the program. |
 * | `colorSpec` | Two colors: the bar, the arrows with the thumb. |
 * | `current` | Number of the current item. A new object has 1. |
 * | `end` | Position of the next arrow. |
 * | `offset` | Column of a vertical bar or row of a horizontal one. |
 * | `orient` | 1 for a vertical bar, 2 for a horizontal one. |
 * | `sBlock` | Code block evaluated without arguments by update(). |
 * | `start` | Position of the previous arrow. |
 * | `style` | Four characters: previous arrow, bar, thumb, next arrow. The default is `↑░▓↓` or `←░▓→`. |
 * | `thumbPos` | Place of the thumb, from 1 to `barLength`. Read-only. |
 * | `total` | Number of items. A new object has 100. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `display() --> self` | Draws the scroll bar. Nothing is drawn when `total` or `barLength` is less than 2. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTSCROLLUNITDEC or HTSCROLLUNITINC on an arrow, HTSCROLLBLOCKDEC or HTSCROLLBLOCKINC before or after the thumb, HTSCROLLTHUMBDRAG on the thumb, otherwise HTNOWHERE. |
 * | `update() --> self` | Evaluates `sBlock` and moves the thumb to the place of `current`. |
 *
 * $NOTES$
 * Assigning `current` does not draw anything. Call update() after it.
 *
 * A new object takes its colors from SetColor(). `NIL` assigned to `colorSpec` takes them
 * again.
 *
 * $EXAMPLES$
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * button.ch for the HT constants
 *
 * $SEEALSO$
 * ListBox, TBrowse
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

   LOCAL oBar := ScrollBar( 2, 12, 4 )
   LOCAL nKey

   oBar:total := 50

   Scroll()
   DispOutAt( 14, 4, "Up and Down move the thumb. Esc exits." )
   oBar:display()

   DO WHILE .T.
      DispOutAt( 2, 8, "Item " + Str( oBar:current, 2 ) + " of 50" )
      nKey := Inkey( 0, INKEY_KEYBOARD )
      IF nKey == K_ESC
         EXIT
      ELSEIF nKey == K_DOWN
         oBar:current := Min( oBar:current + 1, oBar:total )
      ELSEIF nKey == K_UP
         oBar:current := Max( oBar:current - 1, 1 )
      ENDIF
      oBar:update()
   ENDDO

   RETURN
