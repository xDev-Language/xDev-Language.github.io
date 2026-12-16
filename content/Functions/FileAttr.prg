/*
 * $DOC$
 * $NAME$
 * FileAttr()
 *
 * $ONELINER$
 * Return the attributes of a file
 *
 * $SYNTAX$
 * FileAttr( cFileName ) --> nAttributes
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file or folder, with a path when needed.
 *
 * $RETURNS$
 * The sum of the attributes. 0 when the file does not exist.
 *
 * $DESCRIPTION$
 * The attributes are in `fileio.ch`:
 *
 * | Name | Value | Meaning |
 * |---|---|---|
 * | FA_READONLY | 1 | read only |
 * | FA_HIDDEN | 2 | hidden |
 * | FA_SYSTEM | 4 | system file |
 * | FA_DIRECTORY | 16 | folder |
 * | FA_ARCHIVE | 32 | changed since the last backup |
 * | FA_NORMAL | 128 | no attributes |
 *
 * Test one of them with BitAnd():
 * `BitAnd( FileAttr( cFile ), FA_READONLY ) > 0`.
 *
 * $NOTES$
 * On Linux there are no hidden and system attributes, and every plain file
 * has FA_ARCHIVE.
 *
 * `cFileName` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * BitAnd( FileAttr( "fileattr.txt" ), FA_DIRECTORY ) OK
 * BitAnd( FileAttr( "." ), FA_DIRECTORY )            OK
 * FileAttr( "no-such-file.txt" )                     OK
 * FErase( "fileattr.txt" )                           OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * fileio.ch
 *
 * $SEEALSO$
 * BitAnd(), FileDate(), FileTime(), SetFAttr()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL lText := MemoWrit( "fileattr.txt", "xDev", .F. )

   Check( 'BitAnd( FileAttr( "fileattr.txt" ), FA_DIRECTORY ) ', BitAnd( FileAttr( "fileattr.txt" ), FA_DIRECTORY ), 0 )
   Check( 'BitAnd( FileAttr( "." ), FA_DIRECTORY )            ', BitAnd( FileAttr( "." ), FA_DIRECTORY ), FA_DIRECTORY )
   Check( 'FileAttr( "no-such-file.txt" )                     ', FileAttr( "no-such-file.txt" ), 0 )
   Check( 'FErase( "fileattr.txt" )                           ', FErase( "fileattr.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
