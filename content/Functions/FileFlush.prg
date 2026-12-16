/*
 * $DOC$
 * $NAME$
 * FileFlush()
 *
 * $ONELINER$
 * Write the buffers of an open file to the disk
 *
 * $SYNTAX$
 * FileFlush( pHandle, [lDirtyOnly := .F.] ) --> lOK
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp().
 * `lDirtyOnly`: accepted for compatibility and ignored.
 *
 * $RETURNS$
 * .T. when the buffers were written, .F. when `pHandle` was closed or the
 * system reported an error.
 *
 * $DESCRIPTION$
 * The xDev runtime gives every FileWrite() and FileWriteAt() straight to
 * the operating system, which may keep the data in memory for a while.
 * FileFlush() asks the system to write this data to the disk and waits
 * until it is done. It does the same as FileCommit().
 *
 * FileFlush() sets FError() to 0 after success, to 6 for a closed handle
 * and to the error of the system otherwise. The file contents, size and
 * position do not change.
 *
 * $NOTES$
 * Writing to the disk takes time. Call FileFlush() after a group of writes,
 * not after each one. Under Windows a file opened only for reading gives
 * .F. and FError() 5.
 *
 * `pHandle` that is missing or not a file handle (a numeric handle of
 * FOpen() too) raises argument error 1102. `lDirtyOnly` that is given and
 * is neither NIL nor logical also raises argument error 1102.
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
 * FileCommit(), FileWrite(), FileWriteAt(), FileOpen(), FileClose(), FileError(), FCommit()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-fileflush.tmp"
   LOCAL pFile

   FileSave( cName, "abc" )
   pFile := FileOpen( cName, FO_READWRITE )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   FileWrite( pFile, "xy" )
   s_Check( 'Open handle                     ', FileFlush( pFile ), .T. )
   s_Check( 'FError() after success          ', FError(), 0 )
   s_Check( 'lDirtyOnly .T. is accepted      ', FileFlush( pFile, .T. ), .T. )
   s_Check( 'Position stays at 2             ', FileSeek( pFile, 0, FS_RELATIVE ), 2 )
   s_Check( 'File size unchanged             ', FileSize( pFile ), 3 )
   FileClose( pFile )

   s_Check( 'File contents                   ', FileLoad( cName ), "xyc" )
   s_Check( 'Closed handle: expected .F.     ', FileFlush( pFile ), .F. )
   s_Check( 'Closed handle FError()          ', FError(), 6 )
   s_Check( 'Missing handle: error 1102      ', s_ErrorCode( {|| FileFlush() } ), 1102 )
   s_Check( 'Numeric handle: error 1102      ', s_ErrorCode( {|| FileFlush( 1 ) } ), 1102 )
   s_Check( 'Numeric lDirtyOnly: error 1102  ', s_ErrorCode( {|| FileFlush( pFile, 1 ) } ), 1102 )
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
