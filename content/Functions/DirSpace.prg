/*
 * $DOC$
 * $NAME$
 * DirSpace()
 *
 * $ONELINER$
 * Return the available, free, used or total space of the disk of a directory
 *
 * $SYNTAX$
 * DirSpace( cDirName, [nInfoType] ) --> nBytes
 *
 * $ARGUMENTS$
 * `cDirName`: a directory on the disk, with or without a path. A name
 * without a path is looked up in the current directory. `"."` means the
 * current directory.
 *
 * `nInfoType`: what to return. The constants of fileio.ch name the values:
 *
 * `DISK_AVAIL` (0): the bytes the current user can still write.
 * `DISK_FREE` (1): all free bytes of the disk.
 * `DISK_USED` (2): the used bytes.
 * `DISK_TOTAL` (3): the size of the disk.
 *
 * Omitted or NIL means `DISK_AVAIL`.
 *
 * $RETURNS$
 * The number of bytes. -1 when the disk cannot be read.
 *
 * $DESCRIPTION$
 * DirSpace() asks the operating system about the disk that holds
 * `cDirName`. Any directory of the disk gives the same numbers.
 *
 * `DISK_AVAIL` can be smaller than `DISK_FREE`. Space above a disk quota,
 * or space kept for the system administrator, is free but not available.
 *
 * On Linux `DISK_USED` is the total minus the free bytes. On Windows it is
 * the total minus the available bytes.
 *
 * $NOTES$
 * DirSpace() sets FError(). It is 0 when the disk was read. Otherwise it is
 * the error code of the operating system, for example when `cDirName` does
 * not exist.
 *
 * A drive letter alone, such as `"C"`, is the name of a directory, not a
 * drive. On Windows write `"C:\"`.
 *
 * Divide the result by 1073741824 to get gigabytes.
 *
 * `cDirName` that is missing or not a string, and `nInfoType` that is not a
 * number from 0 to 3, raise argument error 1102.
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
 * DiskSpace(), DiskFree(), DiskTotal(), DiskUsed(), FError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cDir := "xdev_doc_dirspace_test"
   LOCAL nTotal

   DirBuild( cDir )
   nTotal := DirSpace( cDir, DISK_TOTAL )

   s_Check( 'DirSpace( cDir ) > 0                  ', DirSpace( cDir ) > 0, .T. )
   s_Check( 'FError() after it                     ', FError(), 0 )
   s_Check( 'DirSpace( cDir, DISK_TOTAL ) > 0      ', nTotal > 0, .T. )
   s_Check( 'DISK_AVAIL <= DISK_TOTAL              ', DirSpace( cDir, DISK_AVAIL ) <= nTotal, .T. )
   s_Check( 'DISK_FREE <= DISK_TOTAL               ', DirSpace( cDir, DISK_FREE ) <= nTotal, .T. )
   s_Check( 'DISK_USED >= 0                        ', DirSpace( cDir, DISK_USED ) >= 0, .T. )
   s_Check( 'DISK_USED <= DISK_TOTAL               ', DirSpace( cDir, DISK_USED ) <= nTotal, .T. )
   s_Check( 'DirSpace( "." ) > 0                   ', DirSpace( "." ) > 0, .T. )

   s_Check( 'DirSpace() of a missing directory     ', DirSpace( cDir + "/missing" ), -1 )
   s_Check( 'FError() after it is not 0            ', FError() != 0, .T. )

   s_Check( 'DirSpace( 1 ): error                  ', s_ErrorCode( {|| DirSpace( 1 ) } ), 1102 )
   s_Check( 'DirSpace( cDir, 4 ): error            ', s_ErrorCode( {|| DirSpace( cDir, 4 ) } ), 1102 )
   s_Check( 'DirSpace( cDir, -1 ): error           ', s_ErrorCode( {|| DirSpace( cDir, -1 ) } ), 1102 )
   s_Check( 'DirSpace( cDir, "0" ): error          ', s_ErrorCode( {|| DirSpace( cDir, "0" ) } ), 1102 )

   DirRemove( cDir )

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
