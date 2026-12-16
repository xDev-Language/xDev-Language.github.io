/*
 * $DOC$
 * $NAME$
 * GtGetClipboard()
 *
 * $ONELINER$
 * Get the text of the clipboard of the system
 *
 * $SYNTAX$
 * GtGetClipboard() --> cText
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The text of the clipboard in UTF-8. An empty string when the clipboard
 * has no text.
 *
 * $DESCRIPTION$
 * GtGetClipboard() reads the text that this or another program has put
 * into the clipboard. The clipboard is not changed.
 *
 * The text comes as it is, with the line ends of the program that put it
 * there. A program that splits it into lines should take Chr( 13 ) +
 * Chr( 10 ), Chr( 10 ) and Chr( 13 ) as line ends.
 *
 * $NOTES$
 * GtGetClipboard() needs a screen driver. Without one it raises an error.
 *
 * In a text terminal on Linux a program cannot read the clipboard of the
 * terminal. GtGetClipboard() then gives the text the program itself put
 * there with GtSetClipboard(). A text pasted in the terminal comes as
 * keys, as if typed.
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
 * GtSetClipboard(), TextEdit(), MemoEdit()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cText := GtGetClipboard()

   IF cText == ""
      ? "The clipboard has no text"
   ELSE
      ? "The clipboard has " + LTrim( Str( Len( cText ) ) ) + " characters:"
      ? cText
   ENDIF

   Inkey( 0 )

RETURN
