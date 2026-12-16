/*
 * $DOC$
 * $NAME$
 * DiskFree()
 *
 * $ONELINER$
 * Return the free storage space of a disk drive in bytes
 *
 * $SYNTAX$
 * DiskFree( [cDrive] ) --> nFreeDiskSpace
 *
 * $ARGUMENTS$
 * `cDrive`: the letter of a drive, such as `"C"` or `"C:"`, or any folder on
 * the disk. Without it the current folder.
 *
 * $RETURNS$
 * The number of free bytes. -1 when the disk cannot be read.
 *
 * $DESCRIPTION$
 * DiskFree() tells how much the program can still write. Check it before a
 * backup or a large copy.
 *
 * $NOTES$
 * Divide the result by 1073741824 to get gigabytes.
 *
 * Linux has no drives. A letter gives the disk of the main folder `/`.
 *
 * `cDrive` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DiskFree() > 0                  OK
 * DiskFree() <= DiskTotal()       OK
 * DiskFree( "no-such-directory" ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DiskSpace(), DiskTotal(), DiskUsed()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DiskFree() > 0                  ', DiskFree() > 0, .T. )
   Check( 'DiskFree() <= DiskTotal()       ', DiskFree() <= DiskTotal(), .T. )
   Check( 'DiskFree( "no-such-directory" ) ', DiskFree( "no-such-directory" ), -1 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
