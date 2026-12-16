/*
 * $DOC$
 * $NAME$
 * ValType()
 *
 * $ONELINER$
 * Return the type of a value as one letter
 *
 * $SYNTAX$
 * ValType( xValue ) --> cType
 *
 * $ARGUMENTS$
 * `xValue`: any value.
 *
 * $RETURNS$
 * One letter that names the type:
 *
 * | Letter | Type |
 * |---|---|
 * | `A` | array |
 * | `B` | code block |
 * | `C` | string |
 * | `D` | date |
 * | `H` | hash |
 * | `L` | logical |
 * | `N` | number of any numeric type |
 * | `O` | object |
 * | `P` | pointer |
 * | `S` | structure |
 * | `U` | NIL or a missing argument |
 *
 * $DESCRIPTION$
 * ValType() checks the arguments of a function that accepts more than one
 * type, and an optional argument that was not passed. All numeric types,
 * such as INT64 and FLOAT64, give "N".
 *
 * ValType() never raises an error. Called without an argument it returns
 * "U".
 *
 * $NOTES$
 * An object is tested before an array, so an object gives "O", never "A".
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
 * Empty(), Blank(), SClone(), ErrorNew()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL nCount AS INT64 := 5

   s_Check( 'ValType( NIL )                ', ValType( NIL ), "U" )
   s_Check( 'ValType()                     ', ValType(), "U" )
   s_Check( 'ValType( "xDev" )             ', ValType( "xDev" ), "C" )
   s_Check( 'ValType( 3.14 )               ', ValType( 3.14 ), "N" )
   s_Check( 'ValType( nCount )             ', ValType( nCount ), "N" )
   s_Check( 'ValType( Date() )             ', ValType( Date() ), "D" )
   s_Check( 'ValType( .T. )                ', ValType( .T. ), "L" )
   s_Check( 'ValType( { 1, 2 } )           ', ValType( { 1, 2 } ), "A" )
   s_Check( 'ValType( { "a" => 1 } )       ', ValType( { "a" => 1 } ), "H" )
   s_Check( 'ValType( {|| 1 } )            ', ValType( {|| 1 } ), "B" )
   s_Check( 'ValType( ErrorNew() )         ', ValType( ErrorNew() ), "O" )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
