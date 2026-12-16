/*
 * $DOC$
 * $NAME$
 * Transform()
 *
 * $ONELINER$
 * Convert any value into a formatted character string
 *
 * $SYNTAX$
 * Transform( exp, cSayPicture ) --> cFormatString
 *
 * $ARGUMENTS$
 * `exp`: the value to format, a string, a number, a date or a logical value.
 *
 * `cSayPicture`: the picture. It has functions, a template or both, with a
 * space between them: `"@R 99-999"`.
 *
 * $RETURNS$
 * The formatted text.
 *
 * $DESCRIPTION$
 * Transform() prepares a value for the screen or a printout. The value
 * itself does not change.
 *
 * Functions begin with `@` and apply to the whole value:
 *
 * - `@!` upper case letters,
 * - `@B` a number is moved to the left,
 * - `@C` `CR` after a positive number,
 * - `@X` `DB` after a negative number,
 * - `@(` a negative number in parentheses,
 * - `@Z` spaces in place of zero,
 * - `@D` a date as set by SET DATE,
 * - `@E` the day before the month, and in numbers a comma before the
 *   fraction,
 * - `@R` other characters of the template are put between the characters of
 *   the value. Without it they cover them.
 *
 * A template describes the value character by character:
 *
 * - `9` and `#` a digit of a number,
 * - `.` and `,` the decimal point and the separator of thousands,
 * - `$` and `*` the character is written in place of leading spaces,
 * - `!` one character in upper case,
 * - `A`, `L`, `N`, `X` one character,
 * - `L` a logical value as T or F, `Y` as Y or N.
 *
 * $NOTES$
 * Stars in place of a number mean that it does not fit in the template.
 *
 * A template shorter than the string cuts it.
 *
 * `@!` and `!` change only the letters A to Z.
 *
 * A value of another type or `cSayPicture` that is not a string raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Transform( "Łódź", "XXXX" )        OK
 * Transform( "Łódź", "XX" )          OK
 * Transform( "ąęśćźż", "@R XX-XX" )  OK
 * Transform( "żółw", "@R X.X.X.X" )  OK
 * Transform( "zażółć", "@!" )        OK
 * Transform( "abc", "@R !!-X" )      OK
 * Transform( "ab", "@R XX-XX" )      OK
 * Transform( "kółko", "X-XX" )       OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DToC(), PadR(), Str(), Upper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Transform( "Łódź", "XXXX" )        ', Transform( "Łódź", "XXXX" ), "Łódź" )
   Check( 'Transform( "Łódź", "XX" )          ', Transform( "Łódź", "XX" ), "Łó" )
   Check( 'Transform( "ąęśćźż", "@R XX-XX" )  ', Transform( "ąęśćźż", "@R XX-XX" ), "ąę-ść" )
   Check( 'Transform( "żółw", "@R X.X.X.X" )  ', Transform( "żółw", "@R X.X.X.X" ), "ż.ó.ł.w" )
   Check( 'Transform( "zażółć", "@!" )        ', Transform( "zażółć", "@!" ), "ZAżółć" )
   Check( 'Transform( "abc", "@R !!-X" )      ', Transform( "abc", "@R !!-X" ), "AB-c" )
   Check( 'Transform( "ab", "@R XX-XX" )      ', Transform( "ab", "@R XX-XX" ), "ab-  " )
   Check( 'Transform( "kółko", "X-XX" )       ', Transform( "kółko", "X-XX" ), "k-łk" )

RETURN

STATIC PROCEDURE Check( cTitle, cResult, cExpected )

   QOut( cTitle + IIF( cResult == cExpected, "OK", "ERROR: [" + cResult + "]" ) )

RETURN
