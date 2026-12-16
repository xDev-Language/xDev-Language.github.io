/*
 * $DOC$
 * $NAME$
 * Blank()
 *
 * $ONELINER$
 * Return an empty value for the data types A, C, D, L, M and N
 *
 * $SYNTAX$
 * Blank( xValue, [lSpaces] ) --> xEmptyValue
 *
 * $ARGUMENTS$
 * `xValue`: a value of the type you need. A string, number, date or logical
 * variable given with `@` is emptied too.
 *
 * `lSpaces`: `.T.` gives for a string as many spaces as it has bytes. The
 * default `.F.` gives an empty string.
 *
 * $RETURNS$
 * An empty value of the same type: `""`, 0, an empty date, `.F.`, an empty
 * array or an empty hash. Other types give `.F.`.
 *
 * $DESCRIPTION$
 * Blank() makes an empty record without asking for the type of each field.
 * With `lSpaces` a text keeps its width, which a GET needs.
 *
 * $NOTES$
 * An array or a hash given with `@` does not change.
 *
 * `lSpaces` that is not a logical value raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Blank( 99 )                 OK
 * Blank( .T. )                OK
 * Blank( "abc" )              OK
 * Blank( "abc", .T. )         OK
 * Empty( Blank( Date() ) )    OK
 * Blank( @cName )             OK
 * cName                       OK
 * Len( Blank( aList ) )       OK
 * Len( aList )                OK
 * ValType( Blank( hPerson ) ) OK
 * Len( Blank( hPerson ) )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * Empty(), Space(), ValType()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName   := "Anna"
   LOCAL aList   := { 1, 2, 3 }
   LOCAL hPerson := { "name" => "Anna" }

   Check( 'Blank( 99 )                 ', Blank( 99 ), 0 )
   Check( 'Blank( .T. )                ', Blank( .T. ), .F. )
   Check( 'Blank( "abc" )              ', Blank( "abc" ), "" )
   Check( 'Blank( "abc", .T. )         ', Blank( "abc", .T. ), "   " )
   Check( 'Empty( Blank( Date() ) )    ', Empty( Blank( Date() ) ), .T. )
   Check( 'Blank( @cName )             ', Blank( @cName ), "" )
   Check( 'cName                       ', cName, "" )
   Check( 'Len( Blank( aList ) )       ', Len( Blank( aList ) ), 0 )
   Check( 'Len( aList )                ', Len( aList ), 3 )
   Check( 'ValType( Blank( hPerson ) ) ', ValType( Blank( hPerson ) ), "H" )
   Check( 'Len( Blank( hPerson ) )     ', Len( Blank( hPerson ) ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
