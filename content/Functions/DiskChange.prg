/*
 * $DOC$
 * $NAME$
 * DiskChange()
 *
 * $ONELINER$
 * Make another drive the current drive
 *
 * $SYNTAX$
 * DiskChange( cDrive ) --> lChanged
 *
 * $ARGUMENTS$
 * `cDrive`: (Windows only) the drive to make current. Only the first
 * character counts, so "D" and "D:" are the same. Lower case letters are
 * accepted.
 *
 * $RETURNS$
 * .T. when the drive is now the current drive, otherwise .F. On Linux the
 * result is always .F.
 *
 * $DESCRIPTION$
 * On Windows DiskChange() makes the drive `cDrive` current. Every drive
 * keeps its own current directory, so after the change CurDir() and Cwd()
 * show the current directory of the new drive.
 *
 * DiskChange() works like CurDrive( cDrive ). CurDrive() returns the old
 * drive, DiskChange() returns whether the change worked.
 *
 * Linux has no drives. DiskChange() changes nothing and returns .F.
 *
 * $NOTES$
 * FError() is set by every call. It is 0 when the drive was changed. When
 * the first character is not a letter from A to Z, FError() is 15. When
 * Windows refuses the change, for example for a drive that does not exist,
 * FError() is the error code of the operating system. On Linux FError() is
 * always 15.
 *
 * An empty string is not a drive letter. DiskChange( "" ) returns .F. and
 * sets FError() to 15, while CurDrive( "" ) changes nothing at all.
 *
 * `cDrive` that is missing or not a string raises argument error 1102.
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
 * CurDrive(), DiskName(), CurDir(), Cwd(), DirChange(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"
   LOCAL cDrive := DiskName()
   LOCAL cDir := Cwd()

   IF lWindows
      // Change to the drive that is already current
      s_Check( 'DiskChange( cDrive )                ', DiskChange( cDrive ), .T. )
      s_Check( 'FError() after a good change        ', FError(), 0 )
      s_Check( 'DiskName() is the same drive        ', DiskName(), cDrive )
      s_Check( 'DiskChange( Lower( cDrive ) + ":" ) ', DiskChange( Lower( cDrive ) + ":" ), .T. )
      s_Check( 'Cwd() did not change                ', Cwd(), cDir )
   ELSE
      s_Check( 'DiskChange( "C" ) on Linux          ', DiskChange( "C" ), .F. )
      s_Check( 'FError() on Linux                   ', FError(), 15 )
   ENDIF

   // "1" and "" are not drive letters, nothing is changed
   s_Check( 'DiskChange( "1" )                   ', DiskChange( "1" ), .F. )
   s_Check( 'FError() after "1"                  ', FError(), 15 )
   s_Check( 'DiskChange( "" )                    ', DiskChange( "" ), .F. )
   s_Check( 'FError() after ""                   ', FError(), 15 )
   s_Check( 'The drive is the same               ', DiskName(), cDrive )

   s_Check( 'DiskChange( 3 ): error 1102         ', s_ErrorCode( {|| DiskChange( 3 ) } ), 1102 )
   s_Check( 'DiskChange(): error 1102            ', s_ErrorCode( {|| DiskChange() } ), 1102 )

   // Put the drive and the directory back
   IF lWindows
      DiskChange( cDrive )
   ENDIF
   DirChange( cDir )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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
