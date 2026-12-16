/*
 * $DOC$
 * $NAME$
 * FileHandle()
 *
 * $ONELINER$
 * Return the numeric operating system handle of an open file
 *
 * $SYNTAX$
 * FileHandle( pHandle ) --> nOsHandle | -1
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp().
 *
 * $RETURNS$
 * The operating system handle of the file as a number, or -1 when
 * `pHandle` was closed.
 *
 * $DESCRIPTION$
 * FileHandle() gives the handle that `pHandle` uses inside. On Linux it is
 * the file descriptor, on Windows the value of the file handle. The number
 * works with the functions for numeric handles, such as FRead(), FWrite(),
 * FSeek() and FileHandleEof().
 *
 * The number is only borrowed. `pHandle` still owns the file and shares
 * its position with the number, so a FSeek() on the number moves the
 * position seen by FileSeek() too. Do not close the number with FClose().
 * Close `pHandle` with FileClose(), after which the number is no longer
 * valid.
 *
 * Every call returns the same number while the file is open. FError() is
 * set to 0 for an open handle and to 6 for a closed one.
 *
 * $NOTES$
 * `pHandle` that is missing or not a file handle (a numeric handle of
 * FOpen() too) raises argument error 1102.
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
 * FileOpen(), FileClose(), FileSeek(), FileHandleEof(), FRead(), FWrite(), FSeek(), FClose(), FileError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-filehandle.tmp"
   LOCAL pFile
   LOCAL nHandle

   FileSave( cName, "abc" )
   pFile := FileOpen( cName, FO_READWRITE )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   nHandle := FileHandle( pFile )
   s_Check( 'Numeric result                  ', ValType( nHandle ), "N" )
   s_Check( 'Valid handle                    ', nHandle != -1, .T. )
   s_Check( 'FError() after success          ', FError(), 0 )
   s_Check( 'Same number on the next call    ', FileHandle( pFile ), nHandle )
   s_Check( 'FSeek() on the number           ', FSeek( nHandle, 0, FS_END ), 3 )
   s_Check( 'FileSeek() sees the same place  ', FileSeek( pFile, 0, FS_RELATIVE ), 3 )
   s_Check( 'FWrite() on the number          ', FWrite( nHandle, "d" ), 1 )
   s_Check( 'FileSize() sees the new byte    ', FileSize( pFile ), 4 )
   FileClose( pFile )

   s_Check( 'Closed handle: expected -1      ', FileHandle( pFile ), -1 )
   s_Check( 'Closed handle FError()          ', FError(), 6 )
   s_Check( 'File contents                   ', FileLoad( cName ), "abcd" )
   s_Check( 'Missing handle: error 1102      ', s_ErrorCode( {|| FileHandle() } ), 1102 )
   s_Check( 'Numeric handle: error 1102      ', s_ErrorCode( {|| FileHandle( nHandle ) } ), 1102 )
   s_Check( 'Test file removed               ', FErase( cName ), 0 )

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
