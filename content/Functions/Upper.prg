/*
 * $DOC$
 * $NAME$
 * Upper()
 *
 * $ONELINER$
 * Convert lowercase letters to uppercase
 *
 * $SYNTAX$
 * Upper( cString ) --> cUpperString
 *
 * $ARGUMENTS$
 * `cString`: the text to convert.
 *
 * $RETURNS$
 * A copy of `cString` with every lowercase letter changed to uppercase.
 *
 * $DESCRIPTION$
 * Upper() works on UTF-8 text. Besides the ASCII letters it converts the
 * Latin letters with diacritics, such as the Polish "ąćęłńóśźż", and the
 * Greek, Cyrillic and Armenian letters. Other characters stay unchanged.
 *
 * Each letter changes alone, so the number of characters stays the same.
 * A letter whose uppercase form needs more letters stays unchanged: "ß"
 * remains "ß". The dotless "ı" becomes "I", so the result can have fewer
 * bytes.
 *
 * $NOTES$
 * A byte that is not part of a valid UTF-8 character is copied unchanged,
 * so Upper() does not damage binary data.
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
 * Lower(), IsUpper(), IsLower()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Upper( "xDev" )              ', Upper( "xDev" ), "XDEV" )
   s_Check( 'Upper( "żółć" )              ', Upper( "żółć" ), "ŻÓŁĆ" )
   s_Check( 'Upper( "αβγ" )               ', Upper( "αβγ" ), "ΑΒΓ" )
   s_Check( 'Upper( "привет" )            ', Upper( "привет" ), "ПРИВЕТ" )
   s_Check( 'Upper( "straße" )            ', Upper( "straße" ), "STRAßE" )
   s_Check( 'Upper( "ÿ" )                 ', Upper( "ÿ" ), "Ÿ" )
   s_Check( 'Upper( "ı" )                 ', Upper( "ı" ), "I" )
   s_Check( 'Upper( "a1 + b2" )           ', Upper( "a1 + b2" ), "A1 + B2" )
   s_Check( 'Upper( "a" + BChr( 255 ) )   ', Upper( "a" + BChr( 255 ) ), "A" + BChr( 255 ) )
   s_Check( 'Upper( 1 ): expected error   ', s_Fails( {|| Upper( 1 ) } ), .T. )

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
