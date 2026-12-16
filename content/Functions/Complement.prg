/*
 * $DOC$
 * $NAME$
 * Complement()
 *
 * $ONELINER$
 * Create the complement of a value of type C, D, L, M or N
 *
 * $SYNTAX$
 * Complement( xValue ) --> xComplement
 *
 * $ARGUMENTS$
 * `xValue`: a string, a number, a date or a logical value.
 *
 * $RETURNS$
 * The opposite value of the same type.
 *
 * $DESCRIPTION$
 * A greater value gets a smaller complement, so it turns the order around.
 * An index on `Complement( FIELD->DATE )` begins with the newest date.
 *
 * - a number changes its sign,
 * - a logical value changes to the other one,
 * - a date is counted back from 3000-01-01,
 * - in a string every byte gets the opposite bits.
 *
 * The complement of the complement is the first value again.
 *
 * $NOTES$
 * The complement of a string is not text. Use it for sorting, not for the
 * screen.
 *
 * A value of another type raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Complement( .T. )                            OK
 * Complement( .F. )                            OK
 * Complement( 99 )                             OK
 * Complement( -9.9 )                           OK
 * Asc( Complement( "A" ) )                     OK
 * Complement( Complement( "xDev" ) )           OK
 * DToS( Complement( SToD( "19000101" ) ) )     OK
 * DToS( Complement( SToD( "" ) ) )             OK
 * Empty( Complement( SToD( "30000101" ) ) )    OK
 * Complement( Complement( dToday ) ) == dToday OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ASort(), CharNOT(), Descend()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL dToday := Date()

   Check( 'Complement( .T. )                            ', Complement( .T. ), .F. )
   Check( 'Complement( .F. )                            ', Complement( .F. ), .T. )
   Check( 'Complement( 99 )                             ', Complement( 99 ), -99 )
   Check( 'Complement( -9.9 )                           ', Complement( -9.9 ), 9.9 )
   Check( 'BAsc( Complement( "A" ) )                    ', BAsc( Complement( "A" ) ), 190 )
   Check( 'Complement( Complement( "xDev" ) )           ', Complement( Complement( "xDev" ) ), "xDev" )
   Check( 'DToS( Complement( SToD( "19000101" ) ) )     ', DToS( Complement( SToD( "19000101" ) ) ), "10991231" )
   Check( 'DToS( Complement( SToD( "" ) ) )             ', DToS( Complement( SToD( "" ) ) ), "30000101" )
   Check( 'Empty( Complement( SToD( "30000101" ) ) )    ', Empty( Complement( SToD( "30000101" ) ) ), .T. )
   Check( 'Complement( Complement( dToday ) ) == dToday ', Complement( Complement( dToday ) ) == dToday, .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
