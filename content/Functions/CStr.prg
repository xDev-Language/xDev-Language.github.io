/*
 * $DOC$
 * $NAME$
 * CStr()
 *
 * $ONELINER$
 * Convert a value of any type to a string
 *
 * $SYNTAX$
 * CStr( xValue ) --> cString
 *
 * $ARGUMENTS$
 * `xValue`: a value of any type, including NIL.
 *
 * $RETURNS$
 * The value as a string, for the screen or a log.
 *
 * $DESCRIPTION$
 * CStr() never fails on the type of its argument. It writes each type as
 * follows:
 *
 * - string: the string itself, byte for byte.
 * - number: the same text as Str( `xValue` ).
 * - date: eight digits `yyyymmdd` as from DToS(), eight spaces for an
 *   empty date.
 * - logical value: `".T."` or `".F."`.
 * - NIL: `"NIL"`.
 * - array: `"{ Array of n Items }"` with the number of elements.
 * - hash: `"{ Hash of n Items }"` with the number of pairs.
 * - object: `"{ ClassName Object }"` with the name of the class.
 * - code block: `"{|| Block }"`.
 * - pointer: the address in upper case hexadecimal digits without a
 *   prefix, as from NumToHex().
 *
 * A number is aligned to the right in 10 columns, and a longer number makes
 * the text longer. An integer is written in full. Any other number is
 * written with up to 15 significant digits and without zeros at the end,
 * so 1 / 3 gives "0.333333333333333". Very large or very small values use
 * the scientific form. Use AllTrim( CStr( n ) ) to drop the leading spaces.
 *
 * The result does not depend on SET DATE, SET DECIMALS or other settings.
 * The elements of an array or a hash are not written, only their count.
 *
 * CStr() compared with similar functions:
 *
 * - Str() converts only numbers, and also accepts a length and decimals.
 * - Transform() formats only strings, numbers, dates and logical values,
 *   under the control of a picture, and raises an argument error for any
 *   other type.
 * - XToC() gives a fixed length per type, for example for an index key,
 *   and writes a number as 8 binary bytes.
 * - ValToPrgExp() writes a value as an expression that gives the value
 *   again: a string in quotes, a date as SToD( "yyyymmdd" ) and the
 *   elements of an array.
 *
 * $NOTES$
 * A call without any argument raises argument error 1102. CStr( NIL ) is
 * valid and gives "NIL".
 * The example catches a deliberate argument error and verifies its error
 * code. A missing or different error fails the check.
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
 * Str(), Transform(), XToC(), ValToPrgExp(), DToS(), NToC(), NumToHex(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'String', CStr( "xDev" ), "xDev" )
   s_Check( 'Empty string', CStr( "" ), "" )
   s_Check( 'Bytes unchanged', CStr( BChr( 255 ) + Chr( 0 ) ), BChr( 255 ) + Chr( 0 ) )
   s_Check( 'Integer', CStr( 42 ), "        42" )
   s_Check( 'Negative integer', CStr( -5 ), "        -5" )
   s_Check( 'Long integer', CStr( 12345678901 ), "12345678901" )
   s_Check( 'Decimals', CStr( 3.14 ), "      3.14" )
   s_Check( 'Rounding noise', CStr( 0.1 + 0.2 ), "       0.3" )
   s_Check( 'Fifteen digits', CStr( 1 / 3 ), "0.333333333333333" )
   s_Check( 'Same as Str()', CStr( 3.14 ), Str( 3.14 ) )
   s_Check( 'Trimmed', AllTrim( CStr( 42 ) ), "42" )
   s_Check( 'Date', CStr( SToD( "20261215" ) ), "20261215" )
   s_Check( 'Empty date', CStr( SToD( "" ) ), Space( 8 ) )
   s_Check( 'True', CStr( .T. ), ".T." )
   s_Check( 'False', CStr( .F. ), ".F." )
   s_Check( 'NIL', CStr( NIL ), "NIL" )
   s_Check( 'Array', CStr( { 1, 2, 3 } ), "{ Array of 3 Items }" )
   s_Check( 'Empty array', CStr( {} ), "{ Array of 0 Items }" )
   s_Check( 'Hash', CStr( { "x" => 10, "y" => 20 } ), "{ Hash of 2 Items }" )
   s_Check( 'Code block', CStr( {|| 1 } ), "{|| Block }" )
   s_Check( 'ValToPrgExp() of string', ValToPrgExp( "xDev" ), '"xDev"' )
   s_Check( 'ValToPrgExp() of date', ValToPrgExp( SToD( "20261215" ) ), 'SToD( "20261215" )' )

   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| CStr() } ), 1102 )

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
