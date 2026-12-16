/*
 * $DOC$
 * $NAME$
 * GtIsGraphic()
 *
 * $ONELINER$
 * Check whether the screen driver draws in pixels
 *
 * $SYNTAX$
 * GtIsGraphic() --> lGraphic
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the screen driver draws its own window in pixels, `.F.` when
 * it writes characters to a text terminal.
 *
 * $DESCRIPTION$
 * A driver that draws in pixels knows the size of a cell, has a palette
 * the program can change, and draws lines, shapes and the pictures of
 * GtSetGlyph(). A driver of a text terminal shows only the characters of
 * the font of the terminal.
 *
 * A program asks GtIsGraphic() before it uses pictures or pixels, and
 * writes ordinary characters when the result is `.F.`.
 *
 * - GTWVT, GTXWC, GTSDL3 and GTGLFW return `.T.`.
 * - GTANSI returns `.F.`.
 *
 * $NOTES$
 * GtIsGraphic() needs a screen driver. Without one it raises an error.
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
 * GtGetFontWidth(), GtGetFontSize(), GtSetGlyph()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   IF GtIsGraphic()
      ? "The driver draws in pixels."
      ? "A cell has", GtGetFontWidth(), "by", GtGetFontSize(), "pixels."
   ELSE
      ? "The driver writes to a text terminal."
   ENDIF

   Inkey( 0 )

RETURN
