/*
 * $DOC$
 * $NAME$
 * FileValid()
 *
 * $ONELINER$
 * Test if a string contains a valid file name
 *
 * $SYNTAX$
 * FileValid( cFileName, [nMaxName], [nMaxExtension], [lNoExtension], [lSpaces] ) --> lIsValid
 *
 * $ARGUMENTS$
 * `cFileName`: the file name to check, without a path.
 *
 * `nMaxName`: the greatest length of the name before the dot. Without it any
 * length.
 *
 * `nMaxExtension`: the greatest length of the extension. Without it any
 * length.
 *
 * `lNoExtension`: `.T.` does not allow an extension. The default is `.F.`.
 *
 * `lSpaces`: `.F.` does not allow spaces. The default is `.T.`.
 *
 * $RETURNS$
 * `.T.` when a file can have this name, `.F.` when it cannot.
 *
 * $DESCRIPTION$
 * FileValid() checks a name that the user has typed, before the file is
 * created. It does not look at the disk. File() checks whether a file
 * exists.
 *
 * $NOTES$
 * Windows does not allow `< > : " / \ | ? *`, a space or a dot at the end and
 * device names such as `CON`. Linux does not allow `/`.
 *
 * The lengths count bytes, so a Polish letter counts as two.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * FileValid( "letter.txt" )               OK
 * FileValid( "my letter.txt" )            OK
 * FileValid( "my letter.txt", , , , .F. ) OK
 * FileValid( "readme.txt", 8, 3 )         OK
 * FileValid( "longername.txt", 8, 3 )     OK
 * FileValid( "readme.txt", , , .T. )      OK
 * FileValid( "dir/file.txt" )             OK
 * FileValid( ".." )                       OK
 * FileValid( "" )                         OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * File(), TrueName()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'FileValid( "letter.txt" )               ', FileValid( "letter.txt" ), .T. )
   Check( 'FileValid( "my letter.txt" )            ', FileValid( "my letter.txt" ), .T. )
   Check( 'FileValid( "my letter.txt", , , , .F. ) ', FileValid( "my letter.txt", , , , .F. ), .F. )
   Check( 'FileValid( "readme.txt", 8, 3 )         ', FileValid( "readme.txt", 8, 3 ), .T. )
   Check( 'FileValid( "longername.txt", 8, 3 )     ', FileValid( "longername.txt", 8, 3 ), .F. )
   Check( 'FileValid( "readme.txt", , , .T. )      ', FileValid( "readme.txt", , , .T. ), .F. )
   Check( 'FileValid( "dir/file.txt" )             ', FileValid( "dir/file.txt" ), .F. )
   Check( 'FileValid( ".." )                       ', FileValid( ".." ), .F. )
   Check( 'FileValid( "" )                         ', FileValid( "" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
