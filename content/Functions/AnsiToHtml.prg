/*
 * $DOC$
 * $NAME$
 * AnsiToHtml()
 *
 * $ONELINER$
 * Escape the HTML markup characters of a string
 *
 * $SYNTAX$
 * AnsiToHtml( cString ) --> cHtml
 *
 * $ARGUMENTS$
 * `cString`: the text to escape.
 *
 * $RETURNS$
 * A copy of `cString` that can stand as text in an HTML page.
 *
 * $DESCRIPTION$
 * AnsiToHtml() replaces three characters with HTML entities. Each entity is
 * written as below and ends with a semicolon, Chr( 59 ):
 *
 * - `<` becomes `&lt` and a semicolon.
 * - `>` becomes `&gt` and a semicolon.
 * - `&` becomes `&amp` and a semicolon.
 *
 * All other bytes stay as they are. This includes double and single quotes,
 * line breaks, and UTF-8 characters such as "ż", which are not turned into
 * entities. The string is UTF-8 already, so there is no code page
 * conversion. Escape sequences for terminal colors, which start with
 * Chr( 27 ), are not converted either.
 *
 * An existing entity is kept as it is, so the function can run twice on the
 * same text without escaping it again. An `&` counts as the start of an
 * entity when a semicolon follows it with at least one character between
 * them, and none of these characters is a space, a tab, a line break, `<`,
 * `>` or `&`. Any such text is kept, also when it is no known entity name.
 *
 * $NOTES$
 * Text that only looks like an entity, for example "R&D" followed by a
 * semicolon, is not escaped.
 *
 * `cString` that is missing or not a string raises error 1102.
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
 * StrTran(), StrIsUTF8()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   // The semicolon that ends each entity
   LOCAL cEnd := Chr( 59 )

   // The three escaped characters
   s_Check( 'Less than', AnsiToHtml( "a < b" ), "a &lt" + cEnd + " b" )
   s_Check( 'Greater than', AnsiToHtml( "a > b" ), "a &gt" + cEnd + " b" )
   s_Check( 'Ampersand', AnsiToHtml( "R & D" ), "R &amp" + cEnd + " D" )
   s_Check( 'Tag', AnsiToHtml( "<b>" ), "&lt" + cEnd + "b&gt" + cEnd )

   // Other characters stay
   s_Check( 'Empty string', AnsiToHtml( "" ), "" )
   s_Check( 'Double quotes', AnsiToHtml( 'say "hi"' ), 'say "hi"' )
   s_Check( 'Single quotes', AnsiToHtml( "it's" ), "it's" )
   s_Check( 'UTF-8 characters', AnsiToHtml( "zażółć" ), "zażółć" )
   s_Check( 'Line break', AnsiToHtml( "a" + Chr( 10 ) + "b" ), "a" + Chr( 10 ) + "b" )
   s_Check( 'Color escape sequence', AnsiToHtml( Chr( 27 ) + "[31mred" ), Chr( 27 ) + "[31mred" )

   // Existing entities are kept
   s_Check( 'Named entity', AnsiToHtml( "&amp" + cEnd ), "&amp" + cEnd )
   s_Check( 'Numeric entity', AnsiToHtml( "&#65" + cEnd ), "&#65" + cEnd )
   s_Check( 'Unknown name is kept too', AnsiToHtml( "R&D" + cEnd ), "R&D" + cEnd )
   s_Check( 'UTF-8 name is kept too', AnsiToHtml( "&ż" + cEnd ), "&ż" + cEnd )

   // An ampersand that starts no entity
   s_Check( 'Nothing between', AnsiToHtml( "&" + cEnd ), "&amp" + cEnd + cEnd )
   s_Check( 'No semicolon', AnsiToHtml( "&lt" ), "&amp" + cEnd + "lt" )
   s_Check( 'Space before the semicolon', AnsiToHtml( "&a b" + cEnd ), "&amp" + cEnd + "a b" + cEnd )
   s_Check( 'Less than before the semicolon', AnsiToHtml( "&a<b" + cEnd ), "&amp" + cEnd + "a&lt" + cEnd + "b" + cEnd )
   s_Check( 'Two ampersands', AnsiToHtml( "&&lt" + cEnd ), "&amp" + cEnd + "&lt" + cEnd )

   // Running it twice changes nothing more
   s_Check( 'Twice', AnsiToHtml( AnsiToHtml( "a<b & c>d" ) ), AnsiToHtml( "a<b & c>d" ) )

   // Wrong arguments
   s_Check( 'Expected error: number', s_ErrorCode( {|| AnsiToHtml( 1 ) } ), 1102 )
   s_Check( 'Expected error: no argument', s_ErrorCode( {|| AnsiToHtml() } ), 1102 )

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
