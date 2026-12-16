/*
 * $DOC$
 * $NAME$
 * TextEdit()
 *
 * $ONELINER$
 * Edit or browse a text with marking, the clipboard and undo
 *
 * $SYNTAX$
 * TextEdit( [cString], [nTop], [nLeft], [nBottom], [nRight], [lEditMode], [nTabSize] ) --> cTextBuffer
 *
 * $ARGUMENTS$
 * `cString`: the text to edit. Without it the editor starts empty.
 * `nTop`, `nLeft`, `nBottom`, `nRight`: the window of the editor. The
 * defaults are 0, 0, MaxRow() and MaxCol().
 * `lEditMode`: `.T.` lets the user change the text, `.F.` only shows it.
 * The default is `.T.`.
 * `nTabSize`: the distance of the tab stops. The default is 4.
 *
 * $RETURNS$
 * The edited text when the user ends with Ctrl+S. `cString` when the user
 * ends with Esc or closes the window.
 *
 * $DESCRIPTION$
 * TextEdit() edits a text of many lines in a window of the screen. It
 * draws no frame and does not save the screen under the window. The lines
 * are not wrapped: a line wider than the window scrolls the text left and
 * right.
 *
 * Up, Down, Left and Right move the cursor. Ctrl+Left and Ctrl+Right move
 * by a word. Home and End go to the ends of the line, Ctrl+Home and
 * Ctrl+End to the ends of the text. PgUp and PgDn move by a window.
 *
 * Shift with any of these keys marks the text from the cursor. Ctrl+A
 * marks the whole text. The marked text is shown in the second color of
 * SetColor(). Left and Right without Shift take the mark off and put the
 * cursor at its beginning or at its end.
 *
 * Ctrl+C or Ctrl+Ins copies the marked text to the clipboard. Ctrl+X or
 * Shift+Del cuts it. Ctrl+V or Shift+Ins puts the text of the clipboard in
 * place of the marked text or at the cursor.
 *
 * Enter breaks the line. Del and Backspace delete the marked text or one
 * character, Ctrl+Del and Ctrl+Backspace a word. Tab puts a tab into the
 * text, shown as spaces up to the next tab stop. A typed character takes
 * the place of the marked text. Ins switches between insert and
 * overstrike.
 *
 * Ctrl+Z takes the last change back, Ctrl+Y or Ctrl+Shift+Z makes it
 * again. Up to 64 changes are kept. Characters typed one after another
 * into a word are one change.
 *
 * Ctrl+S ends with the text saved, Esc gives the changes up.
 *
 * The mouse puts the cursor where it is clicked. Shift with a click marks
 * the text up to the place of the click, and dragging marks the text the
 * mouse passes. A double click marks a word. The wheel scrolls the text by
 * three lines.
 *
 * With `lEditMode` `.F.` the keys that change the text do nothing. The
 * text can still be marked and copied.
 *
 * $NOTES$
 * The lines of the result end with the line end of `cString`. When
 * `cString` has no line end, the line end of the system is used. The
 * clipboard gets the line end of the system.
 *
 * Soft carriage returns of `cString` are removed.
 *
 * After TextEdit() LastKey() gives `K_CTRL_S` when the text was saved,
 * otherwise the key that ended the editor.
 *
 * A code block set with SetKey() runs for its key before the editor sees
 * the key.
 *
 * TextEdit() needs a screen driver. MemoEdit() is the editor with the
 * classic keys and the user function, TextEdit() the one with the keys of
 * the clipboard and undo.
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
 * MemoEdit(), GtSetClipboard(), GtGetClipboard(), SetKey(), LastKey()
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

   LOCAL cText := "Edit this text." + Chr( 13 ) + Chr( 10 ) + "Ctrl+S saves it, Esc gives the changes up."

   SetColor( "W/N,N/W" )
   Scroll()
   DispBox( 2, 9, 9, 50 )
   cText := TextEdit( cText, 3, 10, 8, 49 )

   SetPos( 11, 0 )
   QOut( IIF( LastKey() == K_CTRL_S, "Saved:", "Given up:" ) )
   QOut( cText )
   Inkey( 0 )

RETURN
