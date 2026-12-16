/*
 * $DOC$
 * $NAME$
 * DiskUsed()
 *
 * $ONELINER$
 * Return the used storage space of a disk drive in bytes
 *
 * $SYNTAX$
 * DiskUsed( [cDrive] ) --> nUsedDiskSpace
 *
 * $ARGUMENTS$
 * `cDrive`: the letter of a drive, such as `"C"` or `"C:"`, or any folder on
 * the disk. Without it the current folder.
 *
 * $RETURNS$
 * The number of used bytes. -1 when the disk cannot be read.
 *
 * $DESCRIPTION$
 * DiskUsed() tells how much of the disk is taken.
 * `DiskUsed() * 100 / DiskTotal()` is the percentage.
 *
 * $NOTES$
 * Linux has no drives. A letter gives the disk of the main folder `/`.
 *
 * `cDrive` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * DiskUsed() > 0            OK
 * DiskUsed() <= DiskTotal() OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DiskFree(), DiskSpace(), DiskTotal()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DiskUsed() > 0            ', DiskUsed() > 0, .T. )
   Check( 'DiskUsed() <= DiskTotal() ', DiskUsed() <= DiskTotal(), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
