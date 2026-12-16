/*
 * $DOC$
 * $NAME$
 * DBEdit()
 *
 * $ONELINER$
 * Browse records in a table layout
 *
 * $SYNTAX$
 * DBEdit( [nTop], [nLeft], [nBottom], [nRight], [acColumns], [bUserFunction], [acColumnSayPictures | cColumnSayPicture], [acColumnHeaders | cColumnHeader], [acHeadingSeparators | cHeadingSeparator], [acColumnSeparators | cColumnSeparator], [acFootingSeparators | cFootingSeparator], [acColumnFootings | cColumnFooting] ) --> NIL
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the window of the table. The
 * defaults are 0, 0, MaxRow() and MaxCol().
 * `acColumns`: an array with one element for each column. An element is
 * the name of a field, a name with an alias such as `"People->NAME"`, or
 * a code block that returns the value of the column. Without the array
 * all the fields of the current work area are the columns.
 * `bUserFunction`: a code block called with the mode and the index of the
 * current column.
 * `acColumnSayPictures`: the pictures of the columns.
 * `acColumnHeaders`: the headings of the columns. The default heading is
 * the name of the field.
 * `acHeadingSeparators`: the lines under the headings. The default is a
 * double line.
 * `acColumnSeparators`: the lines between the columns. The default is a
 * single line.
 * `acFootingSeparators`: the lines over the footings. There is none by
 * default.
 * `acColumnFootings`: the footings of the columns. There is none by
 * default.
 * Each of the last five arguments is an array with a text for each
 * column, or one text used for all the columns.
 *
 * $RETURNS$
 * Always `NIL`.
 *
 * $DESCRIPTION$
 * DBEdit() shows the records of the current work area as rows and lets
 * the user move through them. It is built on TBrowse.
 *
 * Up and Down move by a row, PgUp and PgDn by a window, Ctrl+PgUp and
 * Ctrl+PgDn to the first and the last record. Left and Right move by a
 * column. Home and End go to the first and the last column on the screen,
 * Ctrl+Home and Ctrl+End to the first and the last column of the table.
 * Ctrl+Left and Ctrl+Right scroll the columns.
 *
 * Without a user function Enter and Esc end DBEdit(). With one they are
 * left to the function, like every other key DBEdit() does not handle.
 *
 * The user function gets the mode and the index of the current column in
 * `acColumns`. The modes are `DE_IDLE` when the rows are drawn and no key
 * waits, `DE_HITTOP` and `DE_HITBOTTOM` after a move past the first or
 * the last record, `DE_EMPTY` when the work area has no records, and
 * `DE_EXCEPT` for a key DBEdit() does not handle. LastKey() gives the
 * key. The record of the current row is the current record.
 *
 * The function returns `DE_ABORT` to end DBEdit(), `DE_CONT` to continue,
 * or `DE_REFRESH` to read and draw all the rows again.
 *
 * $NOTES$
 * The user function is a code block, not the name of a function. A column
 * with an expression is a code block, not a text.
 *
 * `DE_REFRESH` is meant for the mode `DE_EXCEPT`. Returned in the mode
 * `DE_IDLE` every time, it makes DBEdit() draw the rows without end.
 *
 * After `DE_CONT` in the mode `DE_EXCEPT` the current row is drawn again,
 * so a field the function changed shows its new value.
 *
 * A code block set with SetKey() runs for its key before DBEdit() sees
 * the key.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions RDD
 *
 * $HEADER$
 * dbedit.ch
 *
 * $SEEALSO$
 * TBrowse, TBColumn, TBrowseDB(), FieldBlock(), FieldWBlock(), AChoice(), MemoEdit()
 *
 * $DOCEND$
 */

#include "inkey.ch"
#include "dbedit.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL i

   DbCreate( "people", { { "NAME", "C", 20, 0 }, { "AGE", "N", 3, 0 } } )
   DbUseArea( .T., , "people", "People" )
   FOR i := 1 TO 30
      DbAppend()
      FieldPut( 1, "Person " + LTrim( Str( i ) ) )
      FieldPut( 2, 20 + i )
   NEXT

   DbGoTop()

   Scroll()
   DispOutAt( 0, 0, "Enter adds a year, Esc ends" )
   DBEdit( 2, 5, 15, 45, { "NAME", "AGE" }, {| nMode, nColumn | s_Keys( nMode, nColumn ) }, NIL, { "Name", "Age" } )

   DbCloseArea()
   FErase( "people.dbf" )

RETURN

// Enter changes the field AGE of the current record, Esc ends DBEdit()
STATIC FUNCTION s_Keys( nMode, nColumn )

   Unused( nColumn )
   IF nMode == DE_EXCEPT
      DO CASE
      CASE LastKey() == K_ESC
         RETURN DE_ABORT
      CASE LastKey() == K_ENTER
         FieldPut( 2, FieldGet( 2 ) + 1 )
      ENDCASE
   ENDIF

RETURN DE_CONT
