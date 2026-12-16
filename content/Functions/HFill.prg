/*
 * $DOC$
 * $NAME$
 * HFill()
 *
 * $ONELINER$
 * Store the same value under every key of a hash
 *
 * $SYNTAX$
 * HFill( hHash, xValue ) --> NIL
 *
 * $ARGUMENTS$
 * `hHash`: the hash to change.
 *
 * `xValue`: the value to store. It can be of any type, also NIL.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * HFill() replaces the value of every pair in `hHash` with `xValue`. The
 * keys, their number and their order stay the same. No pair is added or
 * removed, so an empty hash stays empty.
 *
 * The hash is changed in place. Every variable that holds the same hash
 * sees the change.
 *
 * An array, a hash, an object or a code block in `xValue` is not copied.
 * Every pair holds the same one, so a change made through one key is seen
 * through all other keys. Use a loop with AClone() or HClone() when each
 * pair needs its own copy.
 *
 * $NOTES$
 * `hHash` that is not a hash raises an argument error. A missing `xValue`
 * also raises an argument error. An explicit NIL is accepted.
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
 * HSet(), HGetValues(), HEval(), HClone()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => "two", "c" => .T. }
   LOCAL hSame := hData
   LOCAL hEmpty := { => }
   LOCAL hList := { "x" => 1, "y" => 2 }

   HFill( hData, 0 )
   s_Check( 'HFill( hData, 0 ): "a"       ', hData[ "a" ], 0 )
   s_Check( 'HFill( hData, 0 ): "b"       ', hData[ "b" ], 0 )
   s_Check( 'HFill( hData, 0 ): "c"       ', hData[ "c" ], 0 )
   s_Check( 'Len( hData ) unchanged       ', Len( hData ), 3 )
   s_Check( 'Key order unchanged          ', HGetKeys( hData )[ 3 ], "c" )
   s_Check( 'Changed in place             ', hSame[ "b" ], 0 )

   s_Check( 'HFill() returns NIL          ', HFill( hData, "z" ), NIL )
   s_Check( 'All values are "z"           ', hData[ "a" ] + hData[ "b" ] + hData[ "c" ], "zzz" )

   HFill( hData, NIL )
   s_Check( 'HFill( hData, NIL )          ', hData[ "a" ], NIL )
   s_Check( 'Keys stay after NIL          ', HHasKey( hData, "a" ), .T. )

   HFill( hEmpty, 1 )
   s_Check( 'Empty hash stays empty       ', Len( hEmpty ), 0 )

   HFill( hList, {} )
   AAdd( hList[ "x" ], 1 )
   s_Check( 'One array shared by all keys ', Len( hList[ "y" ] ), 1 )

   s_Check( 'HFill( {}, 0 ): error        ', s_ErrorCode( {|| HFill( {}, 0 ) } ), 1102 )
   s_Check( 'HFill( hData ): error        ', s_ErrorCode( {|| HFill( hData ) } ), 1102 )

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
