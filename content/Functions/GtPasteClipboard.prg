/*
 * $DOC$
 * $NAME$
 * GtPasteClipboard()
 *
 * $ONELINER$
 * Type the text of the clipboard as keys
 *
 * $SYNTAX$
 * GtPasteClipboard() --> lPasted
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the text of the clipboard was put into the keyboard buffer,
 * `.F.` when it could not be read.
 *
 * $DESCRIPTION$
 * GtPasteClipboard() puts the text of the clipboard into the keyboard
 * buffer. Inkey() then gives its characters one after another, as if the
 * user typed them, so any GET, MemoEdit() or other code that reads keys
 * takes the text.
 *
 * The clipboard is not changed. GtGetClipboard() gives the same text as a
 * string.
 *
 * $NOTES$
 * GtPasteClipboard() needs a screen driver. Without one it raises an
 * error.
 *
 * In a text terminal on Linux the driver types the text the program itself
 * put into the clipboard with GtSetClipboard(). A text pasted in the
 * terminal comes as keys without this function.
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
 * GtGetClipboard(), GtSetClipboard(), Inkey(), GtKeyChar()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cText := ""
   LOCAL nKey

   GtSetClipboard( "Text from the clipboard" )
   ? GtPasteClipboard()

   // the characters come from Inkey() as if they were typed
   DO WHILE ( nKey := Inkey() ) != 0
      cText += GtKeyChar( nKey )
   ENDDO

   ? cText
   Inkey( 0 )

RETURN
