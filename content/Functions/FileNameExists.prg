/*
 * $DOC$
 * $NAME$
 * FileNameExists()
 *
 * $ONELINER$
 * Check whether a file, directory or other entry exists
 *
 * $SYNTAX$
 * FileNameExists( cName ) --> lExists
 *
 * $ARGUMENTS$
 * `cName`: the name to check, with a path when needed.
 *
 * $RETURNS$
 * `.T.` when an entry with the name `cName` exists, `.F.` otherwise.
 *
 * $DESCRIPTION$
 * FileNameExists() checks one name of any kind. A regular file and a
 * directory both give `.T.`. Use FileExists() to accept only a regular
 * file and DirExists() to accept only a directory. Wildcards are not
 * expanded.
 *
 * FError() is set after each call. It is 0 when the name exists. When it
 * does not, FError() holds the error code, for example 2 for a missing
 * file in an existing directory.
 *
 * A symbolic link is checked differently on the two systems. On Linux the
 * link is followed, so a link to a missing target gives `.F.`. On Windows
 * the link itself is checked, so such a link gives `.T.`.
 *
 * $NOTES$
 * `cName` that is missing or not a string raises an argument error.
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
 * FileExists(), DirExists(), FileLinkSym(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_nameexists.txt"
   LOCAL cDir := "xdev_doc_nameexists_dir"

   MemoWrit( cFile, "xDev", .F. )
   DirMake( cDir )

   s_Check( 'FileNameExists( cFile )               ', FileNameExists( cFile ), .T. )
   s_Check( 'FError() after success                ', FError(), 0 )
   s_Check( 'FileNameExists( cDir )                ', FileNameExists( cDir ), .T. )
   s_Check( 'FileExists( cDir )                    ', FileExists( cDir ), .F. )
   s_Check( 'FileNameExists( "." )                 ', FileNameExists( "." ), .T. )
   s_Check( 'FileNameExists( "" )                  ', FileNameExists( "" ), .F. )

   FErase( cFile )
   DirRemove( cDir )

   s_Check( 'FileNameExists() of an erased file    ', FileNameExists( cFile ), .F. )
   s_Check( 'FError() for a missing file           ', FError(), 2 )
   s_Check( 'FileNameExists( cDir ) after removal  ', FileNameExists( cDir ), .F. )
   s_Check( 'FileNameExists( 1 ): error            ', s_ErrorCode( {|| FileNameExists( 1 ) } ), 1102 )
   s_Check( 'FileNameExists(): error               ', s_ErrorCode( {|| FileNameExists() } ), 1102 )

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
