/*
 * $DOC$
 * $NAME$
 * FileUnlock()
 *
 * $ONELINER$
 * Release a lock on a byte range of an open file
 *
 * $SYNTAX$
 * FileUnlock( pHandle, nStart, nLen ) --> lSuccess
 *
 * $ARGUMENTS$
 * `pHandle`: a file resource returned by FileOpen() or FileTemp().
 *
 * `nStart`: the offset of the first byte of the range, counted from 0.
 *
 * `nLen`: the number of bytes in the range. It must be greater than 0.
 *
 * $RETURNS$
 * .T. when the range was released, .F. when it was not.
 *
 * $DESCRIPTION$
 * FileUnlock() releases a lock that FileLock() set on the same file.
 * Pass the same `nStart` and `nLen` that were given to FileLock().
 * Exclusive and shared locks are released in the same way.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code:
 *
 * - 6 when `pHandle` is already closed.
 * - 13 when `nStart` is negative, `nLen` is 0 or negative, or the range
 *   does not fit in a 64-bit offset.
 * - Another system error code for other failures. On Windows FError()
 *   holds the code that Windows reports.
 *
 * FileError() returns the same value as FError().
 *
 * $NOTES$
 * On Windows the range must be exactly a range that was locked through
 * the same handle. Otherwise FileUnlock() returns .F. On Linux the range
 * may be any part of the locked bytes, and releasing a range that is not
 * locked also succeeds.
 *
 * Closing the handle with FileClose() also releases its locks.
 *
 * `pHandle` that is not a file resource, or `nStart` or `nLen` that is
 * missing or not numeric, raises argument error 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * fileio.ch
 *
 * $SEEALSO$
 * FileLock(), FileLockTest(), FileOpen(), FileClose(), FError(), FileError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev_doc_fileunlock.txt"
   LOCAL pFile

   MemoWrit( cName, "0123456789", .F. )
   pFile := FileOpen( cName, FO_READWRITE )

   IF pFile == NIL
      QOut( "FileOpen() failed", FError() )
      FErase( cName )
      RETURN
   ENDIF

   s_Check( 'Lock bytes 0 to 4               ', FileLock( pFile, 0, 5 ), .T. )
   s_Check( 'Unlock bytes 0 to 4             ', FileUnlock( pFile, 0, 5 ), .T. )
   s_Check( 'FError() after success          ', FError(), 0 )
   s_Check( 'Lock the same range again       ', FileLock( pFile, 0, 5 ), .T. )
   s_Check( 'Unlock it again                 ', FileUnlock( pFile, 0, 5 ), .T. )
   s_Check( 'Shared lock                     ', FileLock( pFile, 3, 4, FLX_SHARED ), .T. )
   s_Check( 'Unlock shared lock              ', FileUnlock( pFile, 3, 4 ), .T. )
   s_Check( 'Negative start                  ', FileUnlock( pFile, -1, 5 ), .F. )
   s_Check( 'FError() for negative start     ', FError(), 13 )
   s_Check( 'Zero length                     ', FileUnlock( pFile, 0, 0 ), .F. )
   s_Check( 'FError() for zero length        ', FError(), 13 )

   FileClose( pFile )

   s_Check( 'Closed handle                   ', FileUnlock( pFile, 0, 5 ), .F. )
   s_Check( 'FError() for closed handle      ', FError(), 6 )
   s_Check( 'FileUnlock( cName ): error      ', s_ErrorCode( {|| FileUnlock( cName, 0, 5 ) } ), 1102 )
   s_Check( 'Text start: error               ', s_ErrorCode( {|| FileUnlock( pFile, "0", 5 ) } ), 1102 )
   s_Check( 'Missing length: error           ', s_ErrorCode( {|| FileUnlock( pFile, 0 ) } ), 1102 )

   FErase( cName )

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
