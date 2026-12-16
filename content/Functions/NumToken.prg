/*
 * $DOC$
 * $NAME$
 * NumToken()
 *
 * $ONELINER$
 * Return the number of tokens in a string
 *
 * $SYNTAX$
 * NumToken( cString, [cDelimiter], [nSkipWidth] ) --> nCount
 *
 * $ARGUMENTS$
 * `cString`: the string to split.
 *
 * `cDelimiter`: the characters that end a token. The default is the space,
 * the tab, the line end, the punctuation marks and `/\<>()^#&%+-*`.
 *
 * `nSkipWidth`: how many delimiters in a row count as one. The default 0
 * means any number.
 *
 * $RETURNS$
 * The number of tokens. 0 for an empty string.
 *
 * $DESCRIPTION$
 * A token is a piece of text between delimiters, usually a word. NumToken()
 * counts them and Token() reads them one by one:
 * `FOR n := 1 TO NumToken( cString )`.
 *
 * For a list where a field can be empty give `nSkipWidth` 1. Then
 * `"one,two,,four"` has four tokens and the third one is empty.
 *
 * $NOTES$
 * Each character of `cDelimiter` is a delimiter. Only ASCII characters work.
 *
 * The delimiters can be left out: `NumToken( cString, 1 )`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * NumToken( "Good Morning!" )                       OK
 * NumToken( "Yes!  That is it. Maybe not?", ".!?" ) OK
 * NumToken( cString, "," )                          OK
 * NumToken( cString, ",", 1 )                       OK
 * NumToken( "" )                                    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtToken(), NumAt(), Token()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cString := "one,two,,four"

   Check( 'NumToken( "Good Morning!" )                       ', NumToken( "Good Morning!" ), 2 )
   Check( 'NumToken( "Yes!  That is it. Maybe not?", ".!?" ) ', NumToken( "Yes!  That is it. Maybe not?", ".!?" ), 3 )
   Check( 'NumToken( cString, "," )                          ', NumToken( cString, "," ), 3 )
   Check( 'NumToken( cString, ",", 1 )                       ', NumToken( cString, ",", 1 ), 4 )
   Check( 'NumToken( "" )                                    ', NumToken( "" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
