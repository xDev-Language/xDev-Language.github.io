/*
 * $DOC$
 * $NAME$
 * DiskTotal()
 *
 * $ONELINER$
 * Return the total storage space of a disk drive in bytes
 *
 * $SYNTAX$
 * DiskTotal( [cDrive] ) --> nTotalBytes
 *
 * $ARGUMENTS$
 * `cDrive`: the letter of a drive, such as `"C"` or `"C:"`, or any folder on
 * the disk. Without it the current folder.
 *
 * $RETURNS$
 * The size of the disk in bytes. -1 when the disk cannot be read.
 *
 * $DESCRIPTION$
 * DiskTotal() gives the size of the whole disk. DiskFree() and DiskUsed()
 * show how it is filled.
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
 * DiskTotal() > 0           OK
 * DiskTotal() >= DiskUsed() OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DiskFree(), DiskSpace(), DiskUsed()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'DiskTotal() > 0           ', DiskTotal() > 0, .T. )
   Check( 'DiskTotal() >= DiskUsed() ', DiskTotal() >= DiskUsed(), .T. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
