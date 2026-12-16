/*
 * $DOC$
 * $NAME$
 * MemoEdit()
 *
 * $ONELINER$
 * Display or edit character strings and memo fields
 *
 * $SYNTAX$
 * MemoEdit( [cString], [nTop], [nLeft], [nBottom], [nRight], [lEditMode], [bUserFunction], [nLineLength], [nTabSize], [nTextBufferRow], [nTextBufferColumn], [nWindowRow], [nWindowColumn] ) --> cTextBuffer
 *
 * $ARGUMENTS$
 * `cString`: the text to edit. Without it the editor starts empty.
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the window of the editor. The
 * defaults are 0, 0, MaxRow() and MaxCol().
 * `lEditMode`: `.T.` lets the user change the text, `.F.` only shows it.
 * The default is `.T.`.
 * `bUserFunction`: a code block called with the mode, the line and the
 * column of the cursor. `.F.` in its place shows the text and returns at
 * once.
 * `nLineLength`: the length of a line. A longer line is wrapped. A line
 * length greater than the window scrolls the text left and right. The
 * default is `nRight - nLeft`.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 * `nTextBufferRow`, `nTextBufferColumn`: the line and the column of the
 * text where the cursor starts. The line counts from 1, the column from
 * 0. The defaults are 1 and 0.
 * `nWindowRow`, `nWindowColumn`: the row and the column of the window
 * where the cursor starts, both from 0. The defaults are 0 and
 * `nTextBufferColumn`.
 *
 * $RETURNS$
 * The edited text when the user ends with Ctrl+W. `cString` when the user
 * ends with Esc.
 *
 * $DESCRIPTION$
 * MemoEdit() edits a text of many lines in a window of the screen. It
 * draws no frame and does not save the screen under the window.
 *
 * Up, Down, Left and Right move the cursor. Ctrl+Left and Ctrl+Right move
 * by a word. Home and End go to the ends of the line, Ctrl+Home to the top
 * of the window. PgUp and PgDn move by a window, Ctrl+PgUp and Ctrl+PgDn
 * go to the ends of the text.
 *
 * Enter starts a new paragraph. Del and Backspace delete a character,
 * Ctrl+Y the line and Ctrl+T the word to the right. Tab puts spaces up to
 * the next tab stop. Ins switches between insert and overstrike. Ctrl+W
 * ends with the text saved, Esc gives the changes up.
 *
 * Shift with a key of the cursor marks the text from the cursor. The
 * marked text is shown in the second color of SetColor(). Ctrl+Ins copies
 * it to the clipboard and keeps the mark. Shift+Del cuts it, Del and
 * Backspace delete it, and a typed character takes its place. Shift+Ins
 * puts the text of the clipboard at the cursor or in place of the marked
 * text. Any other key takes the mark off. Ctrl+C, Ctrl+V and Ctrl+X keep
 * their classic meaning: PgDn, Ins and Down.
 *
 * With `lEditMode` `.F.` the keys that change the text do nothing. Up and
 * Down then scroll the text in the window. The text can still be marked
 * and copied.
 *
 * A line longer than `nLineLength` is wrapped at a space. In the result a
 * wrapped line ends with a soft carriage return and a line feed,
 * `Chr( 141 ) + Chr( 10 )`. The spaces between the words stay. A
 * paragraph ends with the line end of `cString`. HardCR() and MemoTran()
 * convert the soft carriage returns.
 *
 * The user function is called with three values: the mode, the line of
 * the cursor from 1 and its column from 0. The modes are `ME_INIT` before
 * the text is shown, `ME_IDLE` when no key waits, and `ME_UNKEY` or
 * `ME_UNKEYX` for a key the editor leaves to the function. `ME_UNKEYX`
 * says the text was changed. Such keys are the control keys, the function
 * keys and the Alt keys, also Esc, Ins and Ctrl+W. LastKey() gives the
 * key.
 *
 * The function returns `ME_DEFAULT` for the usual action of the key,
 * `ME_IGNORE` to drop the key, `ME_DATA` to put the key into the text,
 * `ME_TOGGLEWRAP` or `ME_TOGGLESCROLL` to switch word wrap or scrolling,
 * `ME_WORDRIGHT` or `ME_BOTTOMRIGHT` to move the cursor. A number from 1
 * to 31 does the action of the key with that code.
 *
 * In the mode `ME_INIT` the function can return `ME_TOGGLEWRAP`,
 * `ME_TOGGLESCROLL` or 22 to switch word wrap, scrolling or insert. It is
 * called again after each of them. Any other result starts the editing.
 *
 * $NOTES$
 * The user function is a code block, not the name of a function.
 *
 * MemoEdit() is part of the library xtui and needs a screen driver.
 *
 * With word wrap the soft carriage returns of `cString` are removed and
 * the lines are wrapped again. Tabs in `cString` become spaces.
 *
 * Ctrl+B has the same key code as Ctrl+Right and moves by a word. Ctrl+End
 * has the same key code as Ctrl+W and saves the text.
 *
 * A code block set with SetKey() runs for its key before the editor sees
 * the key.
 *
 * The keys of the marked text and of the clipboard do not go to the user
 * function. Shift+Ins and Shift+Del have the key codes of Ins and Del, so
 * the editor reads the state of Shift from the keyboard.
 *
 * TextEdit() is the other editor, with Ctrl+C, Ctrl+X, Ctrl+V and undo.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * memoedit.ch
 *
 * $SEEALSO$
 * TextEdit(), HardCR(), MemoTran(), MemoLine(), MLCount(), ReadInsert(), AChoice(), DBEdit(), GtGetClipboard()
 *
 * $DOCEND$
 */

#include "inkey.ch"
#include "memoedit.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cText := "Edit this text. Ctrl+W saves it, Esc gives the changes up."

   Scroll()
   DispBox( 2, 9, 9, 50 )
   cText := MemoEdit( cText, 3, 10, 8, 49, .T., {| nMode, nLine, nCol | s_Status( nMode, nLine, nCol ) } )

   SetPos( 11, 0 )
   QOut( "Lines: " + LTrim( Str( MLCount( cText, 39 ) ) ) )
   QOut( HardCR( cText ) )
   Inkey( 0 )

RETURN

// Show the place of the cursor when the editor waits for a key
STATIC FUNCTION s_Status( nMode, nLine, nCol )

   IF nMode == ME_IDLE
      DispOutAt( 0, 0, PadR( "Line " + LTrim( Str( nLine ) ) + ", column " + LTrim( Str( nCol ) ), 40 ) )
   ENDIF

RETURN ME_DEFAULT
