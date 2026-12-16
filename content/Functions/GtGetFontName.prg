/*
 * $DOC$
 * $NAME$
 * GtGetFontName()
 *
 * $ONELINER$
 * Return the name of the font of the window
 *
 * $SYNTAX$
 * GtGetFontName() --> cName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The name of the font the screen driver draws the text with. An empty
 * string in a text terminal.
 *
 * $DESCRIPTION$
 * GtGetFontName() returns the name the screen driver keeps for its font.
 * GtSetFont() can change it in some drivers.
 *
 * - GTWVT returns the face name of its font in UTF-8, "Courier New" at
 *   the start. GtSetFont() with a name stores the new name and makes the
 *   font again, so GtGetFontName() returns the name that was set. The
 *   driver does not check that the system has a font of that name.
 * - GTXWC returns the family name that the loaded font reports, or
 *   "fixed" when it reports none. At the start it loads a fixed font of 9
 *   by 18 pixels. GtSetFont() with a name loads a font of that family,
 *   GtGetFontName() then returns the family the new font reports. When no
 *   such font is found the old font and its name stay.
 * - GTSDL3 and GTGLFW always return "Fixed 9x18": they draw with a fixed
 *   font of their own, 9 by 18 pixels, and a new name given to GtSetFont()
 *   does not change it.
 * - GTANSI returns an empty string: the terminal chooses the font.
 *
 * $NOTES$
 * GtGetFontName() only reads the name. An argument is ignored and raises
 * no error.
 *
 * GtGetFontName() needs a screen driver. Without one it raises error 1901.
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
 * GtSetFont(), GtGetFontSize(), GtGetFontWidth(), GtIsFontBold(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL cName := GtGetFontName()

   s_Check( 'GtGetFontName() is a string       ', ValType( cName ), "C" )
   s_Check( 'Graphic driver gives a name       ', IIF( GtIsGraphic(), Empty( cName ), .F. ), .F. )
   s_Check( 'Text driver gives ""              ', IIF( GtIsGraphic(), "", cName ), "" )
   s_Check( 'Two calls give the same name      ', GtGetFontName(), cName )
   s_Check( 'Argument ignored, no error        ', s_ErrorCode( {|| GtGetFontName( 1 ) } ), 0 )

   ? "Font:", cName
   ? "Cell:", GtGetFontWidth(), "x", GtGetFontSize()

   Inkey( 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
