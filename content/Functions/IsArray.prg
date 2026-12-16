/*
 * $DOC$
 * $NAME$
 * IsArray()
 *
 * $ONELINER$
 * Determine whether a value is an array
 *
 * $SYNTAX$
 * IsArray( xValue ) --> lArray
 *
 * $ARGUMENTS$
 * `xValue`: the value to test. It can be of any type.
 *
 * $RETURNS$
 * .T. when `xValue` is an array, otherwise .F.
 *
 * $DESCRIPTION$
 * IsArray() tests the type of the value, not its contents. An empty array
 * and an array with elements both give .T.
 *
 * An object is not an array for IsArray() and gives .F. A hash, a
 * string, a number, NIL and the other types also give .F.
 *
 * $NOTES$
 * IsArray() never raises an error. Without an argument it returns .F.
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
 * ValType(), Len(), IsNil(), IsNumber()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aList := { 1, "two", .T. }

   s_Check( 'IsArray( {} )                  ', IsArray( {} ), .T. )
   s_Check( 'IsArray( aList )               ', IsArray( aList ), .T. )
   s_Check( 'IsArray( aList[ 2 ] )          ', IsArray( aList[ 2 ] ), .F. )
   s_Check( 'IsArray( { {} } )              ', IsArray( { {} } ), .T. )
   s_Check( 'IsArray( "{}" )                ', IsArray( "{}" ), .F. )
   s_Check( 'IsArray( 0 )                   ', IsArray( 0 ), .F. )
   s_Check( 'IsArray( NIL )                 ', IsArray( NIL ), .F. )
   s_Check( 'IsArray()                      ', IsArray(), .F. )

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
