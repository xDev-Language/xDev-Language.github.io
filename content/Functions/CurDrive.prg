/*
 * $DOC$
 * $NAME$
 * CurDrive()
 *
 * $ONELINER$
 * Return the current drive and optionally change it
 *
 * $SYNTAX$
 * CurDrive( [cNewDrive] ) --> cOldDrive
 *
 * $ARGUMENTS$
 * `cNewDrive`: (Windows only) the drive to make current. Only the first
 * character counts, so "D" and "D:" are the same. Lower case letters are
 * accepted. When it is omitted, NIL or an empty string, the drive is not
 * changed.
 *
 * $RETURNS$
 * The drive that was current when CurDrive() was called: one upper case
 * letter, without a colon. On Linux the result is always an empty string.
 *
 * $DESCRIPTION$
 * Without an argument, CurDrive() returns the current drive, the same as
 * DiskName(). On Windows it is a letter like "C".
 *
 * With `cNewDrive`, CurDrive() first takes the current drive, then tries to
 * make `cNewDrive` current. The result is always the old drive, also when
 * the change fails. Use FError() to see whether the change worked.
 *
 * Linux has no drives. CurDrive() returns "" and never changes anything.
 *
 * $NOTES$
 * FError() is set only when `cNewDrive` is a non-empty string. It is 0 when
 * the drive was changed. When the character is not a letter from A to Z,
 * FError() is 15. When Windows refuses the change, FError() is the error
 * code of the operating system. On Linux every change sets FError() to 15.
 *
 * Without `cNewDrive`, or with an empty string, FError() keeps its value.
 *
 * `cNewDrive` that is not a string and not NIL raises an argument error
 * (1102).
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
 * DiskName(), DiskChange(), Cwd(), CurDir(), OsDriveSeparator(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL lWindows := OS() == "Windows"
   LOCAL cDrive := CurDrive()

   s_Check( 'ValType( CurDrive() )             ', ValType( CurDrive() ), "C" )
   s_Check( 'CurDrive() == DiskName()          ', CurDrive() == DiskName(), .T. )
   s_Check( 'CurDrive( NIL ) == CurDrive()     ', CurDrive( NIL ) == CurDrive(), .T. )

   IF lWindows
      s_Check( 'Len( CurDrive() ) on Windows      ', Len( cDrive ), 1 )
      s_Check( 'CurDrive() is a letter A to Z     ', cDrive >= "A" .AND. cDrive <= "Z", .T. )
      s_Check( 'Left( Cwd(), 1 ) == CurDrive()    ', Left( Cwd(), 1 ) == cDrive, .T. )

      /* change to the drive that is already current */
      s_Check( 'CurDrive( cDrive ) == cDrive      ', CurDrive( cDrive ), cDrive )
      s_Check( 'FError() after a good change      ', FError(), 0 )
      s_Check( 'CurDrive( Lower( cDrive ) + ":" ) ', CurDrive( Lower( cDrive ) + ":" ), cDrive )
      s_Check( 'FError() after "c:" form          ', FError(), 0 )
   ELSE
      s_Check( 'CurDrive() on Linux               ', cDrive, "" )
      s_Check( 'CurDrive( "C" ) on Linux          ', CurDrive( "C" ), "" )
      s_Check( 'FError() after CurDrive( "C" )    ', FError(), 15 )
   ENDIF

   /* "1" is not a drive letter, nothing is changed */
   s_Check( 'CurDrive( "1" ) returns old drive ', CurDrive( "1" ), cDrive )
   s_Check( 'FError() after CurDrive( "1" )    ', FError(), 15 )
   s_Check( 'drive not changed by "1"          ', CurDrive(), cDrive )

   /* an empty string changes nothing, also not FError() */
   s_Check( 'CurDrive( "" ) == cDrive          ', CurDrive( "" ), cDrive )
   s_Check( 'FError() kept after CurDrive( "" )', FError(), 15 )

   s_Check( 'CurDrive( 1 ): error 1102         ', s_ErrorCode( {|| CurDrive( 1 ) } ), 1102 )

   /* the drive was never changed to another one, restore it anyway */
   IF lWindows
      CurDrive( cDrive )
   ENDIF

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
