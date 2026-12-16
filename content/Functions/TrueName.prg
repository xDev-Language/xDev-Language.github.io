/*
 * $DOC$
 * $NAME$
 * TrueName()
 *
 * $ONELINER$
 * Complete a relative path to include the root directory
 *
 * $SYNTAX$
 * TrueName( cPath ) --> cRoot
 *
 * $ARGUMENTS$
 * `cPath`: the name of a file or a folder.
 *
 * $RETURNS$
 * The same name with the full path.
 *
 * $DESCRIPTION$
 * TrueName() starts from the current folder and works out `.` and `..`. The
 * result stays good when the program changes the folder later, and two names
 * of the same file become equal.
 *
 * $NOTES$
 * The file does not have to exist. File() checks that.
 *
 * `cPath` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * TrueName( "." ) == DirName()                            OK
 * Right( TrueName( "xdev.txt" ), 8 )                      OK
 * TrueName( "sub/../xdev.txt" ) == TrueName( "xdev.txt" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DirName(), ExeName(), File()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'TrueName( "." ) == DirName()                            ', TrueName( "." ) == DirName(), .T. )
   Check( 'Right( TrueName( "xdev.txt" ), 8 )                      ', Right( TrueName( "xdev.txt" ), 8 ), "xdev.txt" )
   Check( 'TrueName( "sub/../xdev.txt" ) == TrueName( "xdev.txt" ) ', TrueName( "sub/../xdev.txt" ) == TrueName( "xdev.txt" ), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
