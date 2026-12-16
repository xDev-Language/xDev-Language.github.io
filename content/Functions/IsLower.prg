/*
 * $DOC$
 * $NAME$
 * IsLower()
 *
 * $ONELINER$
 * Determine whether the first character of a string is a lowercase letter
 *
 * $SYNTAX$
 * IsLower( cString ) --> lLower
 *
 * $ARGUMENTS$
 * `cString`: the text whose first character is tested.
 *
 * $RETURNS$
 * .T. when the first character is a lowercase letter, otherwise .F.
 *
 * $DESCRIPTION$
 * IsLower() tests only the first character of the text. A letter is
 * lowercase when Upper() changes it. That covers the ASCII letters, the
 * Latin letters with diacritics, such as "ż", and the Greek, Cyrillic and
 * Armenian letters. The German "ß" is lowercase too, although Upper()
 * leaves it unchanged.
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
 * IsUpper(), Lower(), Upper()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'IsLower( "xDev" )              ', IsLower( "xDev" ), .T. )
   s_Check( 'IsLower( "Xdev" )              ', IsLower( "Xdev" ), .F. )
   s_Check( 'IsLower( "żaba" )              ', IsLower( "żaba" ), .T. )
   s_Check( 'IsLower( "ßa" )                ', IsLower( "ßa" ), .T. )
   s_Check( 'IsLower( "ωmega" )             ', IsLower( "ωmega" ), .T. )
   s_Check( 'IsLower( "1a" )                ', IsLower( "1a" ), .F. )
   s_Check( 'IsLower( "" )                  ', IsLower( "" ), .F. )
   s_Check( 'IsLower( BChr( 255 ) )         ', IsLower( BChr( 255 ) ), .F. )
   s_Check( 'IsLower( 1 ): expected error   ', s_Fails( {|| IsLower( 1 ) } ), .T. )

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
