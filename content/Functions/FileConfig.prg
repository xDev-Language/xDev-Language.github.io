/*
 * $DOC$
 * $NAME$
 * FileConfig()
 *
 * $ONELINER$
 * Read a setting of a file handle of FileOpen()
 *
 * $SYNTAX$
 * FileConfig( pHandle, nSet, [xValue] ) --> xResult
 *
 * $ARGUMENTS$
 * `pHandle`: a file handle returned by FileOpen() or FileTemp().
 * `nSet`: the setting, one of the VF_ constants of fileio.ch.
 * `xValue`: a new value. Without it, or with NIL, FileConfig() only reads
 * the setting.
 *
 * $RETURNS$
 * The value of the setting, or NIL when the setting cannot be read or
 * changed.
 *
 * $DESCRIPTION$
 * A file of FileOpen() is a local file. Its settings are fixed, so
 * FileConfig() can read them but not change them:
 *
 * | nSet | Value | Result of a read |
 * |---|---|---|
 * | VF_TIMEOUT | 1 | -1 |
 * | VF_RDHANDLE | 5 | The operating system handle, as FileHandle() |
 * | VF_WRHANDLE | 6 | The same handle as VF_RDHANDLE |
 * | VF_IONAME | 7 | "FILE:" |
 *
 * A read sets FError() to 0.
 *
 * Only one change is accepted: VF_TIMEOUT with -1, the value it already
 * has. It returns -1. Every other `xValue`, and every other number in
 * `nSet`, returns NIL and sets FError() to 50.
 *
 * A closed `pHandle` returns NIL and sets FError() to 6.
 *
 * $NOTES$
 * `pHandle` that is missing or not a file handle (a numeric handle of
 * FOpen() too), or `nSet` that is not a number, raises argument error
 * 1102.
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
 * FileOpen(), FileHandle(), FileClose(), FileTemp(), FError()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cName := "xdev-doc-fileconfig.tmp"
   LOCAL pFile

   FileSave( cName, "abc" )
   pFile := FileOpen( cName, FO_READ )
   IF pFile == NIL
      QOut( "Open test file: ERROR", FError() )
      FErase( cName )
      RETURN
   ENDIF

   s_Check( 'VF_IONAME                        ', FileConfig( pFile, VF_IONAME ), "FILE:" )
   s_Check( 'FError() after a read            ', FError(), 0 )
   s_Check( 'VF_RDHANDLE is FileHandle()      ', FileConfig( pFile, VF_RDHANDLE ), FileHandle( pFile ) )
   s_Check( 'VF_WRHANDLE is FileHandle()      ', FileConfig( pFile, VF_WRHANDLE ), FileHandle( pFile ) )
   s_Check( 'VF_TIMEOUT                       ', FileConfig( pFile, VF_TIMEOUT ), -1 )
   s_Check( 'VF_TIMEOUT with NIL only reads   ', FileConfig( pFile, VF_TIMEOUT, NIL ), -1 )
   s_Check( 'VF_TIMEOUT set to -1             ', FileConfig( pFile, VF_TIMEOUT, -1 ), -1 )

   s_Check( 'VF_TIMEOUT set to 1000 gives NIL ', ValType( FileConfig( pFile, VF_TIMEOUT, 1000 ) ), "U" )
   s_Check( 'FError() after a change          ', FError(), 50 )
   s_Check( 'VF_IONAME cannot be changed      ', ValType( FileConfig( pFile, VF_IONAME, "NET:" ) ), "U" )
   s_Check( 'nSet 99 gives NIL                ', ValType( FileConfig( pFile, 99 ) ), "U" )
   s_Check( 'FError() after nSet 99           ', FError(), 50 )
   FileClose( pFile )

   s_Check( 'Closed handle gives NIL          ', ValType( FileConfig( pFile, VF_IONAME ) ), "U" )
   s_Check( 'FError() of a closed handle      ', FError(), 6 )
   s_Check( 'Numeric handle: error 1102       ', s_ErrorCode( {|| FileConfig( 1, VF_IONAME ) } ), 1102 )
   s_Check( 'Text in nSet: error 1102         ', s_ErrorCode( {|| FileConfig( pFile, "7" ) } ), 1102 )
   s_Check( 'Test file removed                ', FErase( cName ), 0 )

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
