/*
 * $DOC$
 * $NAME$
 * FileEof()
 *
 * $ONELINER$
 * Check whether the position of an open file is at or past its end
 *
 * $SYNTAX$
 * FileEof( pHandle ) --> lEof
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp().
 *
 * $RETURNS$
 * .T. when the current file position is equal to or larger than the file
 * size in bytes, otherwise .F..
 *
 * $DESCRIPTION$
 * FileEof() compares the current position with the current size of the
 * file. It does not read from the file and does not move the position.
 * An empty file is at its end at position 0. A position moved with
 * FileSeek() past the end also counts as the end.
 *
 * FileEof() sets FError() to 0 after a successful check.
 *
 * $NOTES$
 * A closed handle returns .F. and sets FError() to 6. Any other failure
 * also returns .F., so check FError() when .F. is not expected.
 *
 * `pHandle` that is missing or not a file handle raises argument error
 * 1102. For a numeric handle of FOpen() use FileHandleEof().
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
 * FileHandleEof(), FileOpen(), FileSeek(), FileRead(), FileSize(), FileClose(), FileError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-fileeof.tmp"
   LOCAL pFile

   FileSave( cName, "abc" )
   pFile := FileOpen( cName, FO_READ )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   s_Check( 'Start of the file               ', FileEof( pFile ), .F. )
   s_Check( 'FError() after success          ', FError(), 0 )
   FileSeek( pFile, 1 )
   s_Check( 'Inside the file                 ', FileEof( pFile ), .F. )
   FileSeek( pFile, 3 )
   s_Check( 'At the end                      ', FileEof( pFile ), .T. )
   FileSeek( pFile, 10 )
   s_Check( 'Past the end                    ', FileEof( pFile ), .T. )
   s_Check( 'Position stays at 10            ', FileSeek( pFile, 0, FS_RELATIVE ), 10 )
   FileClose( pFile )

   s_Check( 'Closed handle: expected .F.     ', FileEof( pFile ), .F. )
   s_Check( 'Closed handle FError()          ', FError(), 6 )

   FileSave( cName, "" )
   pFile := FileOpen( cName, FO_READ )
   IF pFile != NIL
      s_Check( 'Empty file at position 0        ', FileEof( pFile ), .T. )
      FileClose( pFile )
   ENDIF

   s_Check( 'Missing handle: error 1102      ', s_ErrorCode( {|| FileEof() } ), 1102 )
   s_Check( 'Numeric handle: error 1102      ', s_ErrorCode( {|| FileEof( 1 ) } ), 1102 )
   s_Check( 'Test file removed               ', FErase( cName ), 0 )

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
