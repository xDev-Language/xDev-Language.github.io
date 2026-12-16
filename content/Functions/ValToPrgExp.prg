/*
 * $DOC$
 * $NAME$
 * ValToPrgExp()
 *
 * $ONELINER$
 * Convert a value to the source text of an expression
 *
 * $SYNTAX$
 * ValToPrgExp( xValue ) --> cExpression
 *
 * $ARGUMENTS$
 * `xValue`: a value of any type, including NIL.
 *
 * $RETURNS$
 * xDev source text of an expression that gives the value again.
 *
 * $DESCRIPTION$
 * ValToPrgExp() writes each type as follows:
 *
 * - NIL: `NIL`.
 * - logical value: `.T.` or `.F.`.
 * - integer: its digits, with a minus sign when negative, such as `42`
 *   or `-7`.
 * - other number: up to 15 significant digits without zeros at the end,
 *   so 2.50 gives `2.5` and 1 / 3 gives `0.333333333333333`. Very large or
 *   very small values use the scientific form, such as `1e+20`.
 * - date: `SToD( "yyyymmdd" )`, and `SToD( "" )` for an empty date.
 * - string: see below.
 * - array: `{ ` with the elements separated by `, ` and then ` }`, such as
 *   `{ 1, "a", .T. }`. An empty array gives `{}`.
 * - hash: the pairs as `key => value`, such as `{ "a" => 1 }`. An empty
 *   hash gives `{ => }`.
 * - code block: `{|| Block }` and object: `{ ClassName Object }`, the same
 *   labels as CStr(). They do not give the block or the object again.
 * - pointer: `0x` followed by the address in upper case hexadecimal digits.
 *
 * A string is written in double quotes. A string that contains a double
 * quote is written in single quotes. A string that contains both kinds of
 * quotes is written as `e"..."`, with a backslash before each double quote
 * and each backslash. A control character (code 0 to 31, or 127) is
 * written as Chr( n ), and the pieces are joined with ` + `:
 *
 * "Line 1" + Chr( 10 ) + "Line 2"
 *
 * Other characters, also UTF-8 letters, are copied unchanged. An empty
 * string gives `""`.
 *
 * Arrays and hashes are written with all their elements, nested to any
 * depth. An array or a hash that contains itself would never end, so at the
 * point where it appears inside itself `NIL` is written instead. An array
 * that only appears twice, without containing itself, is written twice in
 * full.
 *
 * The result does not depend on SET DATE, SET DECIMALS or other settings.
 *
 * $NOTES$
 * ValToPrgExp() writes source text only. xDev has no macro compiler, so the
 * text is meant to be copied into a program. The number of decimals of a
 * number is not kept: 2.50 and 2.5 give the same text.
 *
 * A call without any argument raises argument error 1102. ValToPrgExp( NIL )
 * is valid and gives "NIL". The example catches a deliberate argument error
 * and verifies its error code. A missing or different error fails the check.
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
 * CStr(), StringToLiteral(), Str(), DToS(), SToD(), Chr(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aSelf := { 1, NIL }
   LOCAL aInner := { 1 }

   aSelf[ 2 ] := aSelf

   s_Check( 'NIL', ValToPrgExp( NIL ), "NIL" )
   s_Check( 'True', ValToPrgExp( .T. ), ".T." )
   s_Check( 'False', ValToPrgExp( .F. ), ".F." )
   s_Check( 'Integer', ValToPrgExp( 42 ), "42" )
   s_Check( 'Negative integer', ValToPrgExp( -7 ), "-7" )
   s_Check( 'Long integer', ValToPrgExp( 12345678901 ), "12345678901" )
   s_Check( 'Decimals', ValToPrgExp( 2.50 ), "2.5" )
   s_Check( 'Fifteen digits', ValToPrgExp( 1 / 3 ), "0.333333333333333" )
   s_Check( 'Date', ValToPrgExp( SToD( "20261215" ) ), 'SToD( "20261215" )' )
   s_Check( 'Empty date', ValToPrgExp( SToD( "" ) ), 'SToD( "" )' )
   s_Check( 'String', ValToPrgExp( "xDev" ), '"xDev"' )
   s_Check( 'Empty string', ValToPrgExp( "" ), '""' )
   s_Check( 'UTF-8 string', ValToPrgExp( "żółć" ), '"żółć"' )
   s_Check( 'Backslash', ValToPrgExp( "C:\xDev" ), '"C:\xDev"' )
   s_Check( 'Double quote inside', ValToPrgExp( 'a"b' ), "'a" + '"b' + "'" )
   s_Check( 'Both quotes inside', ValToPrgExp( 'say "hi" it' + "'s" ), 'e"say \"hi\" it' + "'s" + '"' )
   s_Check( 'Control characters', ValToPrgExp( "Line 1" + Chr( 10 ) + "Line 2" ), '"Line 1" + Chr( 10 ) + "Line 2"' )
   s_Check( 'Control character first', ValToPrgExp( Chr( 9 ) + "x" ), 'Chr( 9 ) + "x"' )
   s_Check( 'Zero byte', ValToPrgExp( Chr( 0 ) ), "Chr( 0 )" )
   s_Check( 'Array', ValToPrgExp( { 1, "a", .T. } ), '{ 1, "a", .T. }' )
   s_Check( 'Empty array', ValToPrgExp( {} ), "{}" )
   s_Check( 'Nested array', ValToPrgExp( { 1, { 2, 3 } } ), "{ 1, { 2, 3 } }" )
   s_Check( 'Array inside itself', ValToPrgExp( aSelf ), "{ 1, NIL }" )
   s_Check( 'Same array twice', ValToPrgExp( { aInner, aInner } ), "{ { 1 }, { 1 } }" )
   s_Check( 'Hash', ValToPrgExp( { "a" => 1 } ), '{ "a" => 1 }' )
   s_Check( 'Hash with array', ValToPrgExp( { "k" => { 1, 2 } } ), '{ "k" => { 1, 2 } }' )
   s_Check( 'Empty hash', ValToPrgExp( Hash() ), "{ => }" )
   s_Check( 'Code block', ValToPrgExp( {|| 1 } ), "{|| Block }" )
   s_Check( 'Same as StringToLiteral()', ValToPrgExp( 'a"b' + Chr( 13 ) ), StringToLiteral( 'a"b' + Chr( 13 ) ) )

   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| ValToPrgExp() } ), 1102 )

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
