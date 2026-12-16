/*
 * $DOC$
 * $NAME$
 * Soundex()
 *
 * $ONELINER$
 * Convert a string to its four-character sound code
 *
 * $SYNTAX$
 * Soundex( cString ) --> cSoundexCode
 *
 * $ARGUMENTS$
 * `cString`: the text to code, usually a surname.
 *
 * $RETURNS$
 * A string of exactly 4 characters: an uppercase letter and three digits,
 * or `"0000"` when `cString` has no ASCII letter.
 *
 * $DESCRIPTION$
 * Soundex() gives names that sound alike the same code, so `"Smith"` and
 * `"Smyth"` both give `"S530"`. Lowercase and uppercase letters are equal.
 *
 * Soundex() works on bytes and knows only the ASCII letters A to Z and a to
 * z. Every other byte is skipped as if it were not there: digits, spaces,
 * punctuation and every byte of a letter outside ASCII. Such letters are
 * not treated as vowels and do not separate equal codes.
 *
 * The code is built this way:
 *
 * 1. The first ASCII letter of `cString`, in uppercase, is the first
 * character. A leading `"Ż"` is skipped, so `"Żak"` gives `"A200"`.
 *
 * 2. Every later letter gets a digit:
 *    - B F P V give 1
 *    - C G J K Q S X Z give 2
 *    - D T give 3
 *    - L gives 4
 *    - M N give 5
 *    - R gives 6
 *    - A E I O U H W Y give 0
 *
 * 3. A digit is added only when it is not 0 and differs from the digit of
 * the letter just before it. The first letter also has a digit, so in
 * `"Pfister"` the F is not added after the P.
 *
 * 4. A letter with 0, including H and W, separates equal digits, so the
 * same digit after it is added again. `"Ashcraft"` gives `"A226"`. Some
 * Soundex variants let H and W pass and give `"A261"` there.
 *
 * 5. After three digits the rest is ignored. A shorter code is filled with
 * `"0"` up to 4 characters.
 *
 * $NOTES$
 * Two different names can give the same code and similar names can give
 * different codes. Use Soundex() to find candidates, not as a proof of
 * equality.
 *
 * A `cString` that is missing or not a string raises argument error 1102.
 *
 * The example deliberately calls the function with invalid arguments.
 * These calls must raise argument error 1102. s_ErrorCode() catches the
 * error so that the example continues. A missing or different error fails
 * the check labelled 'Expected argument error'.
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
 * IsAlpha(), Upper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Smith', Soundex( "Smith" ), "S530" )
   s_Check( 'Smyth', Soundex( "Smyth" ), "S530" )
   s_Check( 'Lowercase', Soundex( "smith" ), "S530" )
   s_Check( 'Leading spaces', Soundex( "  Smith" ), "S530" )
   s_Check( 'Robert', Soundex( "Robert" ), "R163" )
   s_Check( 'Rupert', Soundex( "Rupert" ), "R163" )
   s_Check( 'Equal codes in a row', Soundex( "Tymczak" ), "T522" )
   s_Check( 'First letter code counts', Soundex( "Pfister" ), "P236" )
   s_Check( 'H separates equal codes', Soundex( "Ashcraft" ), "A226" )
   s_Check( 'Vowel separates equal codes', Soundex( "Bab" ), "B100" )
   s_Check( 'Punctuation does not separate', Soundex( "B-b" ), "B000" )
   s_Check( 'Apostrophe', Soundex( "O'Hara" ), "O600" )
   s_Check( 'Filled with zeros', Soundex( "Lee" ), "L000" )
   s_Check( 'Letter outside ASCII skipped', Soundex( "Żak" ), "A200" )
   s_Check( 'Letter outside ASCII inside', Soundex( "Łukasz" ), "U220" )
   s_Check( 'No letters', Soundex( "123" ), "0000" )
   s_Check( 'Empty string', Soundex( "" ), "0000" )

   s_Check( 'Expected argument error: non-string', s_ErrorCode( {|| Soundex( 1 ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Soundex() } ), 1102 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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
