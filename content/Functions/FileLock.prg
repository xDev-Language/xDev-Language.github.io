/*
 * $DOC$
 * $NAME$
 * FileLock()
 *
 * $ONELINER$
 * Lock a byte range of an open file
 *
 * $SYNTAX$
 * FileLock( pHandle, nStart, nLen, [nType := FLX_EXCLUSIVE + FLX_NO_WAIT] ) --> lSuccess
 *
 * $ARGUMENTS$
 * `pHandle`: a file resource returned by FileOpen() or FileTemp().
 *
 * `nStart`: the offset of the first byte to lock, counted from 0.
 *
 * `nLen`: the number of bytes to lock. It must be greater than 0.
 *
 * `nType`: the kind of lock, a sum of the constants from `fileio.ch`.
 * FLX_EXCLUSIVE (0) or FLX_SHARED (256) selects the lock.
 * FLX_NO_WAIT (0) or FLX_WAIT (512) selects what happens when another
 * lock is in the way. Omitted or NIL means an exclusive lock without
 * waiting.
 *
 * $RETURNS$
 * .T. when the range was locked, .F. when it was not.
 *
 * $DESCRIPTION$
 * FileLock() locks `nLen` bytes of the file, starting at `nStart`. The
 * range may lie past the end of the file.
 *
 * An exclusive lock keeps every other lock away from the range. A shared
 * lock allows other shared locks but no exclusive one.
 *
 * Without FLX_WAIT the call returns .F. at once when the range is locked
 * by someone else. With FLX_WAIT it waits until the range is free.
 *
 * Release the range with FileUnlock(), using the same `nStart` and `nLen`.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code:
 *
 * - 6 when `pHandle` is already closed.
 * - 13 when `nStart` is negative, `nLen` is 0 or negative, the range does
 *   not fit in a 64-bit offset, or `nType` contains other bits than
 *   FLX_SHARED and FLX_WAIT.
 * - 33 when the range is locked by someone else.
 * - Another system error code for other failures. On Windows FError()
 *   holds the code that Windows reports.
 *
 * FileError() returns the same value as FError().
 *
 * $NOTES$
 * Windows and Linux lock in different ways:
 *
 * - On Windows a lock belongs to the handle. A second handle of the same
 *   program cannot lock a range that the first one holds. A range that is
 *   locked already cannot be locked exclusively again, even through the
 *   same handle.
 * - On Linux a lock belongs to the process. Locks of the same program never
 *   conflict, a new lock on the same range replaces the old one. Closing
 *   any handle of the file releases all locks the program holds on it.
 * - On Linux an exclusive lock needs a handle opened for writing and a
 *   shared lock needs a handle opened for reading. Otherwise FileLock()
 *   fails with FError() 6. Open the file with FO_READWRITE to use both.
 *
 * Locks are advisory on Linux. They stop only other locks, not reading or
 * writing.
 *
 * `pHandle` that is not a file resource, `nStart` or `nLen` that is
 * missing or not numeric, or `nType` that is given but not numeric or NIL
 * raises argument error 1102.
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
 * FileUnlock(), FileLockTest(), FileOpen(), FileClose(), FError(), FileError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev_doc_filelock.txt"
   LOCAL pFile

   MemoWrit( cName, "0123456789", .F. )
   pFile := FileOpen( cName, FO_READWRITE )

   IF pFile == NIL
      QOut( "FileOpen() failed", FError() )
      FErase( cName )
      RETURN
   ENDIF

   s_Check( 'Exclusive lock                ', FileLock( pFile, 0, 5 ), .T. )
   s_Check( 'FError() after success        ', FError(), 0 )
   s_Check( 'Unlock exclusive lock         ', FileUnlock( pFile, 0, 5 ), .T. )
   s_Check( 'Shared lock                   ', FileLock( pFile, 0, 5, FLX_SHARED ), .T. )
   s_Check( 'Unlock shared lock            ', FileUnlock( pFile, 0, 5 ), .T. )
   s_Check( 'Lock with FLX_WAIT            ', FileLock( pFile, 2, 3, FLX_EXCLUSIVE + FLX_WAIT ), .T. )
   s_Check( 'Unlock FLX_WAIT lock          ', FileUnlock( pFile, 2, 3 ), .T. )
   s_Check( 'Range past the end of file    ', FileLock( pFile, 100, 10 ), .T. )
   s_Check( 'Unlock past the end of file   ', FileUnlock( pFile, 100, 10 ), .T. )
   s_Check( 'Negative start                ', FileLock( pFile, -1, 5 ), .F. )
   s_Check( 'FError() for negative start   ', FError(), 13 )
   s_Check( 'Zero length                   ', FileLock( pFile, 0, 0 ), .F. )
   s_Check( 'FError() for zero length      ', FError(), 13 )
   s_Check( 'Unknown lock type             ', FileLock( pFile, 0, 5, 1 ), .F. )
   s_Check( 'FError() for unknown type     ', FError(), 13 )

   FileClose( pFile )

   s_Check( 'Closed handle                 ', FileLock( pFile, 0, 5 ), .F. )
   s_Check( 'FError() for closed handle    ', FError(), 6 )
   s_Check( 'FileLock( cName ): error      ', s_ErrorCode( {|| FileLock( cName, 0, 5 ) } ), 1102 )
   s_Check( 'Text start: error             ', s_ErrorCode( {|| FileLock( pFile, "0", 5 ) } ), 1102 )
   s_Check( 'Missing length: error         ', s_ErrorCode( {|| FileLock( pFile, 0 ) } ), 1102 )
   s_Check( 'Text type: error              ', s_ErrorCode( {|| FileLock( pFile, 0, 5, "S" ) } ), 1102 )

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
