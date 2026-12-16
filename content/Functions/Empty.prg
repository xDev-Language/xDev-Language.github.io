/*
 * $DOC$
 * $NAME$
 * Empty()
 *
 * $ONELINER$
 * Determine whether a value is empty
 *
 * $SYNTAX$
 * Empty( xValue ) --> lEmpty
 *
 * $ARGUMENTS$
 * `xValue`: any value.
 *
 * $RETURNS$
 * .T. when the value is empty, otherwise .F.
 *
 * $DESCRIPTION$
 * What is empty depends on the type:
 *
 * | Type | Empty when |
 * |---|---|
 * | NIL | always |
 * | string | it is "" or holds only spaces, tabs and line ends |
 * | number | it is 0 |
 * | date | it is an empty date |
 * | logical | it is .F. |
 * | array | it has no elements |
 * | hash | it has no pairs |
 * | code block | never |
 *
 * Empty() is used to check input, such as a field that the user left
 * blank, and an optional argument that was not passed.
 *
 * $NOTES$
 * Empty() never raises an error. Called without an argument it returns
 * .T.
 *
 * A string with a no-break space or another character from outside ASCII
 * is not empty.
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
 * Blank(), ValType(), Len()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Empty( NIL )                      ', Empty( NIL ), .T. )
   s_Check( 'Empty( "" )                       ', Empty( "" ), .T. )
   s_Check( 'Empty( "   " )                    ', Empty( "   " ), .T. )
   s_Check( 'Empty( Chr( 9 ) + Chr( 10 ) )     ', Empty( Chr( 9 ) + Chr( 10 ) ), .T. )
   s_Check( 'Empty( " x " )                    ', Empty( " x " ), .F. )
   s_Check( 'Empty( 0 )                        ', Empty( 0 ), .T. )
   s_Check( 'Empty( 0.0 )                      ', Empty( 0.0 ), .T. )
   s_Check( 'Empty( -1 )                       ', Empty( -1 ), .F. )
   s_Check( 'Empty( SToD( "" ) )               ', Empty( SToD( "" ) ), .T. )
   s_Check( 'Empty( Date() )                   ', Empty( Date() ), .F. )
   s_Check( 'Empty( .F. )                      ', Empty( .F. ), .T. )
   s_Check( 'Empty( {} )                       ', Empty( {} ), .T. )
   s_Check( 'Empty( { 0 } )                    ', Empty( { 0 } ), .F. )
   s_Check( 'Empty( { "a" => 1 } )             ', Empty( { "a" => 1 } ), .F. )
   s_Check( 'Empty( {|| NIL } )                ', Empty( {|| NIL } ), .F. )
   s_Check( 'Empty()                           ', Empty(), .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
