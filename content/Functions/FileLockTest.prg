/*
 * $DOC$
 * $NAME$
 * FileLockTest()
 *
 * $ONELINER$
 * Check whether a byte range of an open file could be locked
 *
 * $SYNTAX$
 * FileLockTest( pHandle, nStart, nLen, [nType := FLX_EXCLUSIVE] ) --> nResult
 *
 * $ARGUMENTS$
 * `pHandle`: a file resource returned by FileOpen() or FileTemp().
 *
 * `nStart`: the offset of the first byte of the range, counted from 0.
 *
 * `nLen`: the number of bytes in the range. It must be greater than 0.
 *
 * `nType`: the kind of lock to test, FLX_EXCLUSIVE (0) or FLX_SHARED (256)
 * from `fileio.ch`. FLX_WAIT (512) is accepted but has no effect, the test
 * never waits. Omitted or NIL means FLX_EXCLUSIVE.
 *
 * $RETURNS$
 * 0 when the lock could be set now, a positive number when another lock
 * is in the way, or -1 on error.
 *
 * $DESCRIPTION$
 * FileLockTest() checks whether a lock of the kind `nType` could be set on
 * `nLen` bytes starting at `nStart`. The test does not keep a lock.
 *
 * The positive number differs between the systems:
 *
 * - On Linux it is the process ID of a process that holds a conflicting
 *   lock.
 * - On Windows it is always 1. The system does not tell which process
 *   holds the lock.
 *
 * FError() is set after each call. It is 0 after the results 0 and a
 * positive number. After -1 it holds the error code:
 *
 * - 6 when `pHandle` is already closed.
 * - 13 when `nStart` is negative, `nLen` is 0 or negative, the range does
 *   not fit in a 64-bit offset, or `nType` contains other bits than
 *   FLX_SHARED and FLX_WAIT.
 * - Another system error code for other failures.
 *
 * FileError() returns the same value as FError().
 *
 * $NOTES$
 * On Windows the test really sets the lock for a moment and releases it
 * at once. On Linux it only asks the system.
 *
 * Locks of the own program are seen differently. On Linux they never
 * conflict, so the result is 0 even when the program itself holds the
 * range. On Windows a range locked through any handle of the program, the
 * same handle included, gives 1 for an exclusive test.
 *
 * The answer is only a snapshot. Another process can lock the range right
 * after the test. Use FileLock() when the range must really be held.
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
 * FileLock(), FileUnlock(), FileOpen(), FileClose(), FError(), FileError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev_doc_filelocktest.txt"
   LOCAL pFile

   MemoWrit( cName, "0123456789", .F. )
   pFile := FileOpen( cName, FO_READWRITE )

   IF pFile == NIL
      QOut( "FileOpen() failed", FError() )
      FErase( cName )
      RETURN
   ENDIF

   s_Check( 'Free range, exclusive test    ', FileLockTest( pFile, 0, 5 ), 0 )
   s_Check( 'FError() after success        ', FError(), 0 )
   s_Check( 'Free range, shared test       ', FileLockTest( pFile, 0, 5, FLX_SHARED ), 0 )
   s_Check( 'FLX_WAIT is accepted          ', FileLockTest( pFile, 0, 5, FLX_WAIT ), 0 )
   s_Check( 'Range past the end of file    ', FileLockTest( pFile, 100, 10 ), 0 )
   s_Check( 'The test keeps no lock        ', FileLock( pFile, 0, 5 ), .T. )
   s_Check( 'Release that lock             ', FileUnlock( pFile, 0, 5 ), .T. )
   s_Check( 'Negative start                ', FileLockTest( pFile, -1, 5 ), -1 )
   s_Check( 'FError() for negative start   ', FError(), 13 )
   s_Check( 'Zero length                   ', FileLockTest( pFile, 0, 0 ), -1 )
   s_Check( 'FError() for zero length      ', FError(), 13 )
   s_Check( 'Unknown lock type             ', FileLockTest( pFile, 0, 5, 1 ), -1 )
   s_Check( 'FError() for unknown type     ', FError(), 13 )

   FileClose( pFile )

   s_Check( 'Closed handle                 ', FileLockTest( pFile, 0, 5 ), -1 )
   s_Check( 'FError() for closed handle    ', FError(), 6 )
   s_Check( 'FileLockTest( cName ): error  ', s_ErrorCode( {|| FileLockTest( cName, 0, 5 ) } ), 1102 )
   s_Check( 'Text start: error             ', s_ErrorCode( {|| FileLockTest( pFile, "0", 5 ) } ), 1102 )
   s_Check( 'Missing length: error         ', s_ErrorCode( {|| FileLockTest( pFile, 0 ) } ), 1102 )
   s_Check( 'Text type: error              ', s_ErrorCode( {|| FileLockTest( pFile, 0, 5, "S" ) } ), 1102 )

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
