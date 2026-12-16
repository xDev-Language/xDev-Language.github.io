/*
 * $DOC$
 * $NAME$
 * FileIsLocal()
 *
 * $ONELINER$
 * Check whether a file name uses the local file driver
 *
 * $SYNTAX$
 * FileIsLocal( cFileName ) --> lLocal
 *
 * $ARGUMENTS$
 * `cFileName`: the file name or path to check.
 *
 * $RETURNS$
 * Always .T..
 *
 * $DESCRIPTION$
 * The xDev runtime has only the local file driver, which works with the
 * file system of the operating system. Every name goes to that driver, so
 * FileIsLocal() returns .T. for any string.
 *
 * The name is not examined. It does not have to exist and can even be
 * empty. FileIsLocal() does not touch the file system and sets FError()
 * to 0.
 *
 * $NOTES$
 * `cFileName` that is missing or not a string raises argument error 1102.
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
 * FileExists(), FileOpen(), FileError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cName := "xdev-doc-fileislocal.tmp"

   FileSave( cName, "abc" )
   s_Check( 'Existing file                   ', FileIsLocal( cName ), .T. )
   FErase( cName )

   s_Check( 'Missing file                    ', FileIsLocal( cName ), .T. )
   s_Check( 'Empty name                      ', FileIsLocal( "" ), .T. )
   s_Check( 'Path with a directory           ', FileIsLocal( "dir/żółw.txt" ), .T. )

   FileOpen( cName )
   s_Check( 'FError() set by FileOpen()      ', FError() != 0, .T. )
   FileIsLocal( cName )
   s_Check( 'FError() cleared                ', FError(), 0 )

   s_Check( 'Missing name: error 1102        ', s_ErrorCode( {|| FileIsLocal() } ), 1102 )
   s_Check( 'Numeric name: error 1102        ', s_ErrorCode( {|| FileIsLocal( 1 ) } ), 1102 )
   s_Check( 'Test file removed               ', FileExists( cName ), .F. )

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
