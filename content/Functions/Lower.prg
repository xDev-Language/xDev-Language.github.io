/*
 * $DOC$
 * $NAME$
 * Lower()
 *
 * $ONELINER$
 * Convert uppercase letters to lowercase
 *
 * $SYNTAX$
 * Lower( cString ) --> cLowerString
 *
 * $ARGUMENTS$
 * `cString`: the text to convert.
 *
 * $RETURNS$
 * A copy of `cString` with every uppercase letter changed to lowercase.
 *
 * $DESCRIPTION$
 * Lower() works on UTF-8 text. Besides the ASCII letters it converts the
 * Latin letters with diacritics, such as the Polish "ĄĆĘŁŃÓŚŹŻ", and the
 * Greek, Cyrillic and Armenian letters. Other characters stay unchanged.
 *
 * Each letter changes alone, so the number of characters stays the same.
 * The capital "İ" with a dot becomes "i", so the result can have fewer
 * bytes. A Greek "Σ" always becomes "σ", also at the end of a word.
 *
 * $NOTES$
 * A byte that is not part of a valid UTF-8 character is copied unchanged,
 * so Lower() does not damage binary data.
 *
 * `cString` that is missing or not a string raises an argument error.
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
 * Upper(), IsLower(), IsUpper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Lower( "XDEV" )              ', Lower( "XDEV" ), "xdev" )
   s_Check( 'Lower( "ŻÓŁĆ" )              ', Lower( "ŻÓŁĆ" ), "żółć" )
   s_Check( 'Lower( "ΑΒΓ" )               ', Lower( "ΑΒΓ" ), "αβγ" )
   s_Check( 'Lower( "ПРИВЕТ" )            ', Lower( "ПРИВЕТ" ), "привет" )
   s_Check( 'Lower( "Ÿ" )                 ', Lower( "Ÿ" ), "ÿ" )
   s_Check( 'Lower( "İ" )                 ', Lower( "İ" ), "i" )
   s_Check( 'Lower( "A1 + B2" )           ', Lower( "A1 + B2" ), "a1 + b2" )
   s_Check( 'Lower( "A" + BChr( 255 ) )   ', Lower( "A" + BChr( 255 ) ), "a" + BChr( 255 ) )
   s_Check( 'Lower( 1 ): expected error   ', s_Fails( {|| Lower( 1 ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
