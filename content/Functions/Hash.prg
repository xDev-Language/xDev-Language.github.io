/*
 * $DOC$
 * $NAME$
 * Hash()
 *
 * $ONELINER$
 * Create a new hash from pairs of keys and values
 *
 * $SYNTAX$
 * Hash( [xKey1, xValue1 [, xKeyN, xValueN]] ) --> hHash
 *
 * $ARGUMENTS$
 * `xKey1` ... `xKeyN`: the keys. Each key can be a string, a number, a date
 * or a logical value.
 *
 * `xValue1` ... `xValueN`: the values. A value can be of any type, also NIL.
 *
 * $RETURNS$
 * A new hash with the given pairs. Without arguments the hash is empty.
 *
 * $DESCRIPTION$
 * Hash() makes a new hash and adds the arguments to it as pairs: the first
 * argument is a key, the second its value, the third the next key and so on.
 *
 * The pairs keep the order of the arguments. The first pair has position 1.
 *
 * When a key comes more than once, the last value wins. The key keeps the
 * position where it came first. A number key is compared by value, so 1 and
 * 1.0 are the same key.
 *
 * The new hash is case sensitive, so "a" and "A" are two keys. AutoAdd is
 * on.
 *
 * Every call returns a new hash. Two calls never share one.
 *
 * The literal `{ "a" => 1, "b" => 2 }` is the same as
 * `Hash( "a", 1, "b", 2 )`, and `{ => }` is the same as `Hash()`.
 *
 * $NOTES$
 * An odd number of arguments raises an argument error. A key of another
 * type, for example NIL, an array or a code block, also raises an argument
 * error.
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
 * IsHash(), HSet(), HGet(), HGetKeys(), HGetValues(), HAllocate(), HGetCaseMatch(), HGetAutoAdd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := Hash( "b", 1, "a", 2 )
   LOCAL hEmpty := Hash()
   LOCAL hTwice := Hash( "a", 1, "b", 2, "a", 3 )
   LOCAL hNum := Hash( 1, "one", 1.0, "uno" )
   LOCAL hCase := Hash( "a", 1, "A", 2 )
   LOCAL hTypes := Hash( "s", 1, 2, 2, Date(), 3, .T., 4 )
   LOCAL hNil := Hash( "a", NIL )
   LOCAL hFirst := Hash()
   LOCAL hSecond := Hash()

   s_Check( 'ValType( Hash() )            ', ValType( hEmpty ), "H" )
   s_Check( 'Len( Hash() )                ', Len( hEmpty ), 0 )
   s_Check( 'Len( hData )                 ', Len( hData ), 2 )
   s_Check( 'Keys keep argument order     ', HGetKeys( hData )[ 1 ], "b" )
   s_Check( 'Second key                   ', HGetKeys( hData )[ 2 ], "a" )
   s_Check( 'hData[ "a" ]                 ', hData[ "a" ], 2 )

   s_Check( 'Duplicate key: one pair      ', Len( hTwice ), 2 )
   s_Check( 'Duplicate key: last value    ', hTwice[ "a" ], 3 )
   s_Check( 'Duplicate key: first place   ', HGetKeys( hTwice )[ 1 ], "a" )

   s_Check( '1 and 1.0 are the same key   ', Len( hNum ), 1 )
   s_Check( 'Value under 1                ', hNum[ 1 ], "uno" )

   s_Check( 'Case sensitive: two keys     ', Len( hCase ), 2 )
   s_Check( 'HGetCaseMatch( Hash() )      ', HGetCaseMatch( hEmpty ), .T. )
   s_Check( 'HGetAutoAdd( Hash() )        ', HGetAutoAdd( hEmpty ), .T. )

   s_Check( 'Four key types               ', Len( hTypes ), 4 )
   s_Check( 'NIL value is stored          ', HHasKey( hNil, "a" ), .T. )

   HSet( hFirst, "x", 1 )
   s_Check( 'Every call gives a new hash  ', Len( hSecond ), 0 )

   s_Check( 'Literal { => } is a hash     ', ValType( { => } ), "H" )
   s_Check( 'Literal { "a" => 1 }         ', HGetKeys( { "a" => 1 } )[ 1 ], "a" )

   s_Check( 'Hash( "a" ): error           ', s_ErrorCode( {|| Hash( "a" ) } ), 1102 )
   s_Check( 'Hash( "a", 1, "b" ): error   ', s_ErrorCode( {|| Hash( "a", 1, "b" ) } ), 1102 )
   s_Check( 'Hash( NIL, 1 ): error        ', s_ErrorCode( {|| Hash( NIL, 1 ) } ), 1102 )
   s_Check( 'Hash( {}, 1 ): error         ', s_ErrorCode( {|| Hash( {}, 1 ) } ), 1102 )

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

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
