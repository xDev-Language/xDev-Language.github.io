/*
 * $DOC$
 * $NAME$
 * IsHash()
 *
 * $ONELINER$
 * Test if a value is a hash
 *
 * $SYNTAX$
 * IsHash( xValue ) --> lIsHash
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is a hash, otherwise .F.
 *
 * $DESCRIPTION$
 * IsHash() checks the type of `xValue`. It returns .T. only for a hash, made
 * by Hash() or by a literal like `{ "a" => 1 }` or `{ => }`. An empty hash is
 * also a hash.
 *
 * An array, an object or a value of any other type gives .F.
 *
 * `IsHash( xValue )` gives the same answer as `ValType( xValue ) == "H"`.
 *
 * $NOTES$
 * IsHash() never raises an error. Without an argument it returns .F.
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
 * Hash(), IsArray(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL hData := { "a" => 1 }

   s_Check( 'IsHash( { "a" => 1 } )       ', IsHash( hData ), .T. )
   s_Check( 'IsHash( { => } )             ', IsHash( { => } ), .T. )
   s_Check( 'IsHash( Hash() )             ', IsHash( Hash() ), .T. )
   s_Check( 'IsHash( {} )                 ', IsHash( {} ), .F. )
   s_Check( 'IsHash( { 1, 2 } )           ', IsHash( { 1, 2 } ), .F. )
   s_Check( 'IsHash( "H" )                ', IsHash( "H" ), .F. )
   s_Check( 'IsHash( 1 )                  ', IsHash( 1 ), .F. )
   s_Check( 'IsHash( NIL )                ', IsHash( NIL ), .F. )
   s_Check( 'IsHash()                     ', IsHash(), .F. )
   s_Check( 'IsHash(): no error           ', s_ErrorCode( {|| IsHash() } ), 0 )
   s_Check( 'Same as ValType() == "H"     ', IsHash( hData ), ValType( hData ) == "H" )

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
