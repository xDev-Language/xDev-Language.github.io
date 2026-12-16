/*
 * $DOC$
 * $NAME$
 * SetFAttr()
 *
 * $ONELINER$
 * Set file attributes
 *
 * $SYNTAX$
 * SetFAttr( cFileName, [nAttributes] ) --> nErrorCode
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the file, with a path when needed.
 *
 * `nAttributes`: the sum of the new attributes from `fileio.ch`. The default
 * is FA_ARCHIVE, a plain file.
 *
 * $RETURNS$
 * 0 when the attributes were set, or a negative error code:
 *
 * - -2 the file was not found,
 * - -3 the path was not found,
 * - -5 access denied.
 *
 * $DESCRIPTION$
 * SetFAttr() can protect a file from changes with FA_READONLY or hide it
 * with FA_HIDDEN. A call without `nAttributes` takes the protection off.
 *
 * All attributes are set at once. To add one to the others write
 * `SetFAttr( cFile, BitOr( FileAttr( cFile ), FA_READONLY ) )`.
 *
 * $NOTES$
 * On Linux only FA_READONLY works. FA_HIDDEN and FA_SYSTEM give an error
 * code.
 *
 * `cFileName` that is not a string or `nAttributes` that is not a number
 * raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * SetFAttr( "setfattr.txt", FA_READONLY )           OK
 * BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ) OK
 * SetFAttr( "setfattr.txt" )                        OK
 * BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ) OK
 * SetFAttr( "no-such-file.txt" )                    OK
 * FErase( "setfattr.txt" )                          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * fileio.ch
 *
 * $SEEALSO$
 * BitOr(), FileAttr(), SetFDaTi()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL lText := MemoWrit( "setfattr.txt", "xDev", .F. )

   Check( 'SetFAttr( "setfattr.txt", FA_READONLY )           ', SetFAttr( "setfattr.txt", FA_READONLY ), 0 )
   Check( 'BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ) ', BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ), FA_READONLY )
   Check( 'SetFAttr( "setfattr.txt" )                        ', SetFAttr( "setfattr.txt" ), 0 )
   Check( 'BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ) ', BitAnd( FileAttr( "setfattr.txt" ), FA_READONLY ), 0 )
   Check( 'SetFAttr( "no-such-file.txt" )                    ', SetFAttr( "no-such-file.txt" ), -2 )
   Check( 'FErase( "setfattr.txt" )                          ', FErase( "setfattr.txt" ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
