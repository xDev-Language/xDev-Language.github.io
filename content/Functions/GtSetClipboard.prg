/*
 * $DOC$
 * $NAME$
 * GtSetClipboard()
 *
 * $ONELINER$
 * Put a text into the clipboard of the system
 *
 * $SYNTAX$
 * GtSetClipboard( cText ) --> NIL
 *
 * $ARGUMENTS$
 * `cText`: the text for the clipboard, in UTF-8. An empty string empties
 * the clipboard.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * GtSetClipboard() replaces the text of the clipboard with `cText`. Other
 * programs can paste it, and GtGetClipboard() gives it back.
 *
 * The text is put into the clipboard as it is. The line ends are not
 * changed, so a text for other programs should end its lines with Eol().
 *
 * $NOTES$
 * GtSetClipboard() needs a screen driver. Without one it raises an error.
 * `cText` that is not a string raises an argument error.
 *
 * In a text terminal on Linux the driver sends the text to the terminal
 * with an escape sequence. Not every terminal puts it into the clipboard
 * of the system.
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
 * GtGetClipboard(), TextEdit(), Eol()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   GtSetClipboard( "Zażółć gęślą jaźń" )

   ? GtGetClipboard()
   ? GtGetClipboard() == "Zażółć gęślą jaźń"

   Inkey( 0 )

RETURN
