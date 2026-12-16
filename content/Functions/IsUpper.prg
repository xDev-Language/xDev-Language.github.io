/*
 * $DOC$
 * $NAME$
 * IsUpper()
 *
 * $ONELINER$
 * Determine whether the first character of a string is an uppercase letter
 *
 * $SYNTAX$
 * IsUpper( cString ) --> lUpper
 *
 * $ARGUMENTS$
 * `cString`: the text whose first character is tested.
 *
 * $RETURNS$
 * .T. when the first character is an uppercase letter, otherwise .F.
 *
 * $DESCRIPTION$
 * IsUpper() tests only the first character of the text. A letter is
 * uppercase when Lower() changes it. That covers the ASCII letters, the
 * Latin letters with diacritics, such as "Ż", and the Greek, Cyrillic and
 * Armenian letters.
 *
 * An empty string, a digit, a punctuation mark, a letter without case and
 * a byte that is not part of a valid UTF-8 character give .F.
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
 * IsLower(), Upper(), Lower()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'IsUpper( "Xdev" )              ', IsUpper( "Xdev" ), .T. )
   s_Check( 'IsUpper( "xDev" )              ', IsUpper( "xDev" ), .F. )
   s_Check( 'IsUpper( "Żaba" )              ', IsUpper( "Żaba" ), .T. )
   s_Check( 'IsUpper( "Ωmega" )             ', IsUpper( "Ωmega" ), .T. )
   s_Check( 'IsUpper( "Привет" )            ', IsUpper( "Привет" ), .T. )
   s_Check( 'IsUpper( "1A" )                ', IsUpper( "1A" ), .F. )
   s_Check( 'IsUpper( "" )                  ', IsUpper( "" ), .F. )
   s_Check( 'IsUpper( BChr( 255 ) )         ', IsUpper( BChr( 255 ) ), .F. )
   s_Check( 'IsUpper( 1 ): expected error   ', s_Fails( {|| IsUpper( 1 ) } ), .T. )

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
