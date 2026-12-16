/*
 * $DOC$
 * $NAME$
 * Get
 *
 * $ONELINER$
 * Field that displays and edits a variable
 *
 * $SYNTAX$
 * GetNew( [nRow], [nCol], [bBlock], [cVarName], [cPicture], [cColorSpec] ) --> oGet
 *
 * $ARGUMENTS$
 * `nRow, nCol`: the screen position of the field. The default is the cursor position.
 * `bBlock`: the code block that connects the field with a variable. Without an argument it
 * returns the value, with one it assigns it.
 * `cVarName`: the name of the variable.
 * `cPicture`: the picture that formats the value and limits the input.
 * `cColorSpec`: the colors of the field. The default comes from SetColor().
 *
 * $RETURNS$
 * A new Get object.
 *
 * $DESCRIPTION$
 * A Get object shows the value of a variable and lets the user edit it. ReadModal() edits
 * an array of Get objects one after another.
 *
 * During editing the text is in `buffer`. The variable changes when assign() is called,
 * which READ does when the user leaves the field.
 *
 * Positions count characters, not bytes.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `badDate` | .T. when the buffer holds an invalid date. Read-only. |
 * | `block` | Code block that reads and assigns the variable. |
 * | `buffer` | Text being edited. NIL without the input focus, and then an assignment is ignored. |
 * | `cargo` | Any value of the program. |
 * | `changed` | .T. when the buffer was changed. Read-only. |
 * | `clear` | .T. when the next character replaces the whole value. Set for numbers and for `@K`. |
 * | `col` | Screen column of the field. |
 * | `colorSpec` | Two colors: without and with the input focus. |
 * | `decPos` | Position of the decimal point. NIL when the value is not a number or the field has no focus. Read-only. |
 * | `exitState` | How the user left the field, one of the GE constants. |
 * | `hasFocus` | .T. when the field has the input focus. Read-only. |
 * | `message` | Text that READ shows on the message row. |
 * | `minus` | .T. when a minus sign was entered or the number is negative. |
 * | `name` | Name of the variable. |
 * | `original` | Value from before the editing. NIL without the input focus. Read-only. |
 * | `picture` | Picture of the field. |
 * | `pos` | Cursor position in the buffer, from 1. NIL without the input focus. Read-only. |
 * | `postBlock` | Code block that checks the new value, as VALID does. It receives the Get object. .F. keeps the user in the field. |
 * | `preBlock` | Code block that allows the editing, as WHEN does. It receives the Get object. .F. skips the field. |
 * | `reader` | Code block that replaces the standard editing in READ. It receives the Get object. |
 * | `rejected` | .T. when the last character was not accepted. Read-only. |
 * | `row` | Screen row of the field. |
 * | `subscript` | Array of subscripts when the variable is an array element. |
 * | `type` | Type of the value, as ValType() returns it. Read-only. |
 * | `typeOut` | .T. when the cursor tried to leave the buffer. Read-only. |
 *
 * $METHODS$
 * **State**
 *
 * | Method | Description |
 * |---|---|
 * | `assign() --> self` | Puts the value of the buffer into the variable. |
 * | `colorDisp( [cColorSpec] ) --> self` | Sets the colors and draws the field. |
 * | `display() --> self` | Draws the field. |
 * | `hitTest( nMouseRow, nMouseCol ) --> nHit` | Returns HTCLIENT on the field, otherwise HTNOWHERE. |
 * | `killFocus() --> self` | Ends the editing and shows the value of the variable. |
 * | `reset() --> self` | Fills the buffer from the variable again. |
 * | `setFocus() --> self` | Starts the editing. |
 * | `undo() --> self` | Puts the original value back into the variable and the buffer. |
 * | `unTransform() --> xValue` | Returns the buffer converted to the type of the variable. |
 * | `updateBuffer() --> self` | Fills the buffer from the variable and draws the field. |
 * | `varGet() --> xValue` | Returns the value of the variable. |
 * | `varPut( xValue ) --> xValue` | Assigns a value to the variable. |
 *
 * **Cursor movement**
 *
 * | Method | Description |
 * |---|---|
 * | `end() --> self` | Moves the cursor after the last character that is not a space. |
 * | `home() --> self` | Moves the cursor to the first position. |
 * | `left() --> self` | Moves the cursor one character to the left. |
 * | `right() --> self` | Moves the cursor one character to the right. |
 * | `toDecPos() --> self` | Moves the cursor after the decimal point. |
 * | `wordLeft() --> self` | Moves the cursor one word to the left. |
 * | `wordRight() --> self` | Moves the cursor one word to the right. |
 *
 * **Editing**
 *
 * | Method | Description |
 * |---|---|
 * | `backspace() --> self` | Deletes the character to the left of the cursor. |
 * | `delete() --> self` | Deletes the character under the cursor. |
 * | `delEnd() --> self` | Deletes from the cursor to the end. |
 * | `delLeft() --> self` | Same as backspace(). |
 * | `delRight() --> self` | Deletes the character to the right of the cursor. |
 * | `delWordLeft() --> self` | Deletes the word to the left of the cursor. |
 * | `delWordRight() --> self` | Deletes the word under the cursor and the spaces after it. |
 *
 * **Text entry**
 *
 * | Method | Description |
 * |---|---|
 * | `insert( cChar ) --> self` | Inserts one character at the cursor. |
 * | `overStrike( cChar ) --> self` | Replaces the character under the cursor. |
 *
 * $NOTES$
 * The picture function `@S` followed by a number limits the visible width. The text
 * scrolls inside the field.
 *
 * In READ, Shift+Ins types the text of the clipboard into the field, as if the user typed
 * it. Line ends and other control characters are left out. ReadInsert() decides between
 * insert and overstrike, and the typing stops at the end of the field. Ins alone switches
 * between insert and overstrike. Shift+Ins has the key code of Ins, so READ reads the state
 * of Shift from the keyboard.
 *
 * $EXAMPLES$
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * getexit.ch for the GE constants, button.ch for the HT constants
 *
 * $SEEALSO$
 * TBColumn, GtGetClipboard()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cName := Space( 20 )
   LOCAL nAge  := 0
   LOCAL aGets := {}

   Scroll()
   DispOutAt( 2, 4, "Name" )
   DispOutAt( 3, 4, "Age" )

   AAdd( aGets, GetNew( 2, 10, {| x | IIF( x == NIL, cName, cName := x ) }, "cName" ) )
   AAdd( aGets, GetNew( 3, 10, {| x | IIF( x == NIL, nAge, nAge := x ) }, "nAge", "999" ) )
   aGets[ 1 ]:display()
   aGets[ 2 ]:display()

   ReadModal( aGets )

   DispOutAt( 5, 4, RTrim( cName ) + ", " + LTrim( Str( nAge ) ) )
   Inkey( 0 )

   RETURN
