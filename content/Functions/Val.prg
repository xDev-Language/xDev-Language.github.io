/*
 * $DOC$
 * $NAME$
 * Val()
 *
 * $ONELINER$
 * Convert the number at the start of a string to a numeric value
 *
 * $SYNTAX$
 * Val( cNumber ) --> nNumber
 *
 * $ARGUMENTS$
 * `cNumber`: the text that starts with a number.
 *
 * $RETURNS$
 * The number, or 0 when the text does not start with one.
 *
 * $DESCRIPTION$
 * Val() skips the leading spaces and reads an optional sign, the digits,
 * and a dot followed by more digits. It stops at the first other
 * character, so Val( "12 kg" ) is 12. Val() and Str() do the reverse of
 * each other.
 *
 * Only this simple form is a number. Val() reads no exponent, so
 * Val( "1e3" ) is 1. It reads no hexadecimal number, so Val( "0x10" ) is
 * 0. A comma is no decimal point, so Val( "1,5" ) is 1.
 *
 * $NOTES$
 * Only spaces are skipped at the start. A text that starts with a tab
 * gives 0.
 *
 * CToN() converts a number written in another base.
 *
 * `cNumber` that is missing or not a string raises an argument error.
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
 * Str(), CToN()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Val( "42" )                  ', Val( "42" ), 42 )
   s_Check( 'Val( "  -3.5" )              ', Val( "  -3.5" ), -3.5 )
   s_Check( 'Val( "+7" )                  ', Val( "+7" ), 7 )
   s_Check( 'Val( ".5" )                  ', Val( ".5" ), 0.5 )
   s_Check( 'Val( "12 kg" )               ', Val( "12 kg" ), 12 )
   s_Check( 'Val( "abc" )                 ', Val( "abc" ), 0 )
   s_Check( 'Val( "" )                    ', Val( "" ), 0 )
   s_Check( 'Val( "1e3" )                 ', Val( "1e3" ), 1 )
   s_Check( 'Val( "0x10" )                ', Val( "0x10" ), 0 )
   s_Check( 'Val( "1,5" )                 ', Val( "1,5" ), 1 )
   s_Check( 'Val( Chr( 9 ) + "5" )        ', Val( Chr( 9 ) + "5" ), 0 )
   s_Check( 'Val( Str( 3.14 ) )           ', Val( Str( 3.14 ) ), 3.14 )
   s_Check( 'Val( 1 ): expected error     ', s_Fails( {|| Val( 1 ) } ), .T. )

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
