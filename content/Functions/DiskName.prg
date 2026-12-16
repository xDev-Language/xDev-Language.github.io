/*
 * $DOC$
 * $NAME$
 * DiskName()
 *
 * $ONELINER$
 * Return the current drive
 *
 * $SYNTAX$
 * DiskName( ) --> cDrive
 *
 * $ARGUMENTS$
 * None. Arguments are ignored.
 *
 * $RETURNS$
 * The current drive as one upper case letter without a colon, for example
 * "C". On Linux the result is always an empty string.
 *
 * $DESCRIPTION$
 * DiskName() returns the same value as CurDrive() called without an
 * argument. Unlike CurDrive(), it cannot change the drive, also not when an
 * argument is passed.
 *
 * On Windows the letter is the first character of Cwd(). Add
 * OsDriveSeparator() to get a drive name such as "C:".
 *
 * Linux has no drives, so DiskName() returns "".
 *
 * $NOTES$
 * DiskName() does not change FError().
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
 * CurDrive(), DiskChange(), Cwd(), CurDir(), DiskSpace(), OsDriveSeparator()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"
   LOCAL cDrive := DiskName()
   LOCAL nError

   s_Check( 'ValType( DiskName() )             ', ValType( DiskName() ), "C" )
   s_Check( 'DiskName() == CurDrive()          ', DiskName() == CurDrive(), .T. )

   IF lWindows
      s_Check( 'Len( DiskName() ) on Windows      ', Len( cDrive ), 1 )
      s_Check( 'DiskName() is a letter A to Z     ', cDrive >= "A" .AND. cDrive <= "Z", .T. )
      s_Check( 'Left( Cwd(), 1 ) == DiskName()    ', Left( Cwd(), 1 ) == cDrive, .T. )
      s_Check( 'DiskName() + OsDriveSeparator()   ', Left( Cwd(), 2 ) == cDrive + OsDriveSeparator(), .T. )
   ELSE
      s_Check( 'DiskName() on Linux               ', cDrive, "" )
   ENDIF

   /* FError() is not touched */
   CurDrive( "1" )
   nError := FError()
   DiskName()
   s_Check( 'FError() kept after DiskName()    ', FError() == nError .AND. nError != 0, .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
