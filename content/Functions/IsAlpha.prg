/*
 * $DOC$
 * $NAME$
 * IsAlpha()
 *
 * $ONELINER$
 * Determine whether the first character of a string is a letter
 *
 * $SYNTAX$
 * IsAlpha( cString ) --> lAlpha
 *
 * $ARGUMENTS$
 * `cString`: the text whose first character is tested.
 *
 * $RETURNS$
 * .T. when the first character is a letter, otherwise .F.
 *
 * $DESCRIPTION$
 * IsAlpha() tests only the first character of the text. The letters are
 * taken from a fixed table of Unicode ranges. It covers the ASCII letters,
 * the Latin letters with diacritics, such as "Ż", and the Greek, Cyrillic,
 * Armenian, Hebrew, Arabic and Thai letters. It also covers the Japanese
 * kana, the CJK ideographs and the Korean Hangul syllables.
 *
 * An empty string, a digit, a space, a punctuation mark, a character
 * outside the table and a byte that is not part of a valid UTF-8 character
 * give .F.
 *
 * $NOTES$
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
 * IsDigit(), IsAlNum(), IsUpper(), IsLower()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'IsAlpha( "xDev" )              ', IsAlpha( "xDev" ), .T. )
   s_Check( 'IsAlpha( "Żaba" )              ', IsAlpha( "Żaba" ), .T. )
   s_Check( 'IsAlpha( "Ωmega" )             ', IsAlpha( "Ωmega" ), .T. )
   s_Check( 'IsAlpha( "Привет" )            ', IsAlpha( "Привет" ), .T. )
   s_Check( 'IsAlpha( "漢字" )                ', IsAlpha( "漢字" ), .T. )
   s_Check( 'IsAlpha( "1A" )                ', IsAlpha( "1A" ), .F. )
   s_Check( 'IsAlpha( " A" )                ', IsAlpha( " A" ), .F. )
   s_Check( 'IsAlpha( "_a" )                ', IsAlpha( "_a" ), .F. )
   s_Check( 'IsAlpha( "" )                  ', IsAlpha( "" ), .F. )
   s_Check( 'IsAlpha( BChr( 255 ) )         ', IsAlpha( BChr( 255 ) ), .F. )
   s_Check( 'IsAlpha( 1 ): expected error   ', s_Fails( {|| IsAlpha( 1 ) } ), .T. )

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
