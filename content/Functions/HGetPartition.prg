/*
 * $DOC$
 * $NAME$
 * HGetPartition()
 *
 * $ONELINER$
 * Tell if a hash is partitioned, always .F.
 *
 * $SYNTAX$
 * HGetPartition( hHash, [@nPageSize], [@nLevel] ) --> lPartitioned
 *
 * $ARGUMENTS$
 * `hHash`: the hash to check.
 *
 * `@nPageSize`: accepted for compatibility. It is not changed.
 *
 * `@nLevel`: accepted for compatibility. It is not changed.
 *
 * $RETURNS$
 * Always .F.
 *
 * $DESCRIPTION$
 * An xDev hash is never partitioned. It has one lookup table that grows by
 * itself as pairs are added, so there are no pages and no levels.
 *
 * HGetPartition() checks that `hHash` is a hash and returns .F. Variables
 * passed by reference as `@nPageSize` and `@nLevel` keep the values they
 * had before the call.
 *
 * HSetPartition() is accepted too, and it does not change this result.
 *
 * $NOTES$
 * `hHash` that is not a hash raises an argument error. The other arguments
 * are not checked.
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
 * HSetPartition(), HGetCaseMatch(), HGetAutoAdd()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1, "b" => 2 }
   LOCAL nPageSize := 7
   LOCAL nLevel := 3

   s_Check( 'HGetPartition( hData )       ', HGetPartition( hData ), .F. )
   s_Check( 'HGetPartition( { => } )      ', HGetPartition( { => } ), .F. )

   s_Check( 'With references              ', HGetPartition( hData, @nPageSize, @nLevel ), .F. )
   s_Check( 'nPageSize is not changed     ', nPageSize, 7 )
   s_Check( 'nLevel is not changed        ', nLevel, 3 )

   HSetPartition( hData, 16, 2 )
   s_Check( 'After HSetPartition()        ', HGetPartition( hData ), .F. )

   s_Check( 'HGetPartition( {} ): error   ', s_ErrorCode( {|| HGetPartition( {} ) } ), 1102 )
   s_Check( 'HGetPartition(): error       ', s_ErrorCode( {|| HGetPartition() } ), 1102 )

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
