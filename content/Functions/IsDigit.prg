/*
 * $DOC$
 * $NAME$
 * IsDigit()
 *
 * $ONELINER$
 * Determine whether the first character of a string is a digit
 *
 * $SYNTAX$
 * IsDigit( cString ) --> lDigit
 *
 * $ARGUMENTS$
 * `cString`: the text whose first character is tested.
 *
 * $RETURNS$
 * .T. when the first character is a digit from "0" to "9", otherwise .F.
 *
 * $DESCRIPTION$
 * IsDigit() tests only the first byte of the text. Only the ASCII digits
 * "0" to "9" give .T.
 *
 * An empty string, a letter, a space, a sign such as "-" or "+", a decimal
 * point and any character outside ASCII give .F. Digits of other scripts
 * also give .F.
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
 * IsAlpha(), IsAlNum(), IsXDigit(), Val()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'IsDigit( "2026" )              ', IsDigit( "2026" ), .T. )
   s_Check( 'IsDigit( "0x" )                ', IsDigit( "0x" ), .T. )
   s_Check( 'IsDigit( "9" )                 ', IsDigit( "9" ), .T. )
   s_Check( 'IsDigit( "A1" )                ', IsDigit( "A1" ), .F. )
   s_Check( 'IsDigit( "-1" )                ', IsDigit( "-1" ), .F. )
   s_Check( 'IsDigit( " 1" )                ', IsDigit( " 1" ), .F. )
   s_Check( 'IsDigit( ".5" )                ', IsDigit( ".5" ), .F. )
   s_Check( 'IsDigit( "٣" )                 ', IsDigit( "٣" ), .F. )
   s_Check( 'IsDigit( "" )                  ', IsDigit( "" ), .F. )
   s_Check( 'IsDigit( BChr( 255 ) )         ', IsDigit( BChr( 255 ) ), .F. )
   s_Check( 'IsDigit( 1 ): expected error   ', s_Fails( {|| IsDigit( 1 ) } ), .T. )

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
