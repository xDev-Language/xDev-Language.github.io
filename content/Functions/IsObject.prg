/*
 * $DOC$
 * $NAME$
 * IsObject()
 *
 * $ONELINER$
 * Test if a value is an object
 *
 * $SYNTAX$
 * IsObject( xValue ) --> lIsObject
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is an object, otherwise .F.
 *
 * $DESCRIPTION$
 * IsObject() checks the type of `xValue`. It returns .T. for an object of
 * any class, for example an Error object made by ErrorNew().
 *
 * An object is not an array. IsObject() gives .T. for it and IsArray() gives
 * .F. A plain array, also an empty one, gives .F. in IsObject(). A hash, a
 * code block, NIL and the other types also give .F.
 *
 * `IsObject( xValue )` gives the same answer as `ValType( xValue ) == "O"`.
 *
 * Only the first argument is tested. Further arguments are ignored.
 *
 * $NOTES$
 * IsObject() never raises an error. Without an argument it returns .F.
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
 * ErrorNew(), IsArray(), IsHash(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oError := ErrorNew()

   s_Check( 'IsObject( ErrorNew() )        ', IsObject( oError ), .T. )
   s_Check( 'IsArray( ErrorNew() )         ', IsArray( oError ), .F. )
   s_Check( 'IsObject( {} )                ', IsObject( {} ), .F. )
   s_Check( 'IsObject( { oError } )        ', IsObject( { oError } ), .F. )
   s_Check( 'IsObject( { => } )            ', IsObject( { => } ), .F. )
   s_Check( 'IsObject( {|| oError } )      ', IsObject( {|| oError } ), .F. )
   s_Check( 'IsObject( "O" )               ', IsObject( "O" ), .F. )
   s_Check( 'IsObject( NIL )               ', IsObject( NIL ), .F. )
   s_Check( 'IsObject()                    ', IsObject(), .F. )
   s_Check( 'IsObject( 1, oError )         ', IsObject( 1, oError ), .F. )
   s_Check( 'IsObject(): no error          ', s_ErrorCode( {|| IsObject() } ), 0 )
   s_Check( 'Same as ValType() == "O"      ', IsObject( oError ), ValType( oError ) == "O" )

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
