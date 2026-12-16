/*
 * $DOC$
 * $NAME$
 * DeleteFile()
 *
 * $ONELINER$
 * Delete a file with error handling
 *
 * $SYNTAX$
 * DeleteFile( cFileName ) --> nErrorCode
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * $RETURNS$
 * 0 when the file was deleted, or a negative error code:
 *
 * - -2 the file was not found,
 * - -3 the path was not found,
 * - -5 access denied.
 *
 * $DESCRIPTION$
 * DeleteFile() deletes one file and tells why it did not work. FErase() does
 * the same, but it returns only -1 and FError() has the code.
 *
 * $NOTES$
 * The file does not go to the recycle bin.
 *
 * Masks with `*` and `?` do not work. Use FileDelete() for them.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DeleteFile( "deletefile.txt" ) OK
 * File( "deletefile.txt" )       OK
 * DeleteFile( "deletefile.txt" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * FErase(), FError(), FileDelete()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lText := MemoWrit( "deletefile.txt", "xDev", .F. )

   Check( 'DeleteFile( "deletefile.txt" ) ', DeleteFile( "deletefile.txt" ), 0 )
   Check( 'File( "deletefile.txt" )       ', File( "deletefile.txt" ), .F. )
   Check( 'DeleteFile( "deletefile.txt" ) ', DeleteFile( "deletefile.txt" ), -2 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
