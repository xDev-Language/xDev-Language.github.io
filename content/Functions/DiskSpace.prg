/*
 * $DOC$
 * $NAME$
 * DiskSpace()
 *
 * $ONELINER$
 * Return the space available on a disk drive in bytes
 *
 * $SYNTAX$
 * DiskSpace( [nDrive] ) --> nBytes
 *
 * $ARGUMENTS$
 * `nDrive`: the number of the drive, 1 for A, 2 for B, 3 for C and so on up
 * to 26 for Z. Omitted, NIL or 0 means the disk of the current directory.
 *
 * $RETURNS$
 * The number of bytes the program can still write on the disk.
 *
 * $DESCRIPTION$
 * DiskSpace() gives the bytes available to the current user. Space that
 * the user may not use, such as space above a disk quota, is not counted.
 *
 * On Windows `nDrive` from 1 to 26 reads the root directory of that drive.
 * Linux has no drives. There every value from 0 to 26 gives the disk of the
 * current directory.
 *
 * $NOTES$
 * DiskSpace() never returns -1. A drive number below 0 or above 26, or a
 * drive that cannot be read, raises runtime error 2018. When the disk could
 * not be read, FError() holds the error code of the operating system.
 *
 * DiskFree() and DirSpace() take a drive letter or a directory instead of a
 * number and return -1 on error.
 *
 * `nDrive` that is not a number raises argument error 1102.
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
 * DiskFree(), DiskTotal(), DiskUsed(), DirSpace()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'DiskSpace() > 0                  ', DiskSpace() > 0, .T. )
   s_Check( 'DiskSpace( 0 ) > 0               ', DiskSpace( 0 ) > 0, .T. )
   s_Check( 'DiskSpace( NIL ) > 0             ', DiskSpace( NIL ) > 0, .T. )
   s_Check( 'DiskSpace() <= DiskTotal()       ', DiskSpace() <= DiskTotal(), .T. )

   s_Check( 'DiskSpace( 27 ): error           ', s_ErrorCode( {|| DiskSpace( 27 ) } ), 2018 )
   s_Check( 'DiskSpace( -1 ): error           ', s_ErrorCode( {|| DiskSpace( -1 ) } ), 2018 )
   s_Check( 'DiskSpace( "C" ): error          ', s_ErrorCode( {|| DiskSpace( "C" ) } ), 1102 )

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
