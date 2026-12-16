/*
 * $DOC$
 * $NAME$
 * FileDelete()
 *
 * $ONELINER$
 * Delete files specified by a file mask and file attributes
 *
 * $SYNTAX$
 * FileDelete( cFileMask, [nAttributes] ) --> lDeleted
 *
 * $ARGUMENTS$
 * `cFileMask`: the files to delete, with `*` and `?` and a path when needed.
 *
 * `nAttributes`: also delete files with these attributes, FA_HIDDEN,
 * FA_SYSTEM or their sum. By default such files stay.
 *
 * $RETURNS$
 * `.T.` when at least one file was deleted, `.F.` when none.
 *
 * $DESCRIPTION$
 * FileDelete() deletes all files that match the mask, for example the
 * temporary files of a program: `FileDelete( "*.tmp" )`. Folders stay.
 *
 * $NOTES$
 * The files do not go to the recycle bin. Check the mask with ADir() first.
 *
 * `.T.` does not mean that all files were deleted. A file in use can stay.
 *
 * `cFileMask` that is not a string or `nAttributes` that is not a number
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * FileDelete( "fd*.tmp" )                  OK
 * File( "fd1.tmp" ) .OR. File( "fd2.tmp" ) OK
 * FileDelete( "fd*.tmp" )                  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * fileio.ch
 *
 * $SEEALSO$
 * ADir(), DeleteFile(), FErase(), FileAttr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lFirst  := MemoWrit( "fd1.tmp", "1", .F. )
   LOCAL lSecond := MemoWrit( "fd2.tmp", "2", .F. )

   Check( 'FileDelete( "fd*.tmp" )                  ', FileDelete( "fd*.tmp" ), .T. )
   Check( 'File( "fd1.tmp" ) .OR. File( "fd2.tmp" ) ', File( "fd1.tmp" ) .OR. File( "fd2.tmp" ), .F. )
   Check( 'FileDelete( "fd*.tmp" )                  ', FileDelete( "fd*.tmp" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
