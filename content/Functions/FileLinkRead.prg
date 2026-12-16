/*
 * $DOC$
 * $NAME$
 * FileLinkRead()
 *
 * $ONELINER$
 * Read the target stored in a symbolic link
 *
 * $SYNTAX$
 * FileLinkRead( cFileName ) --> cTarget
 *
 * $ARGUMENTS$
 * `cFileName`: the name of the symbolic link, with a path when needed.
 *
 * $RETURNS$
 * The path stored in the link, or an empty string when `cFileName` is not
 * a link or cannot be read.
 *
 * $DESCRIPTION$
 * FileLinkRead() returns the path held by the link itself. The link is not
 * followed and the target is not checked, so a link to a missing file still
 * gives its stored path. A relative path is returned relative, exactly as
 * it was stored. The result is UTF-8 text.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when `cFileName` does not exist.
 * A regular file is not a link and gives an error too: 13 on Linux and the
 * Windows error code 4390 on Windows.
 *
 * On Windows FileLinkRead() also reads a junction. It returns the display
 * form of the path when the link has one, and the internal form of the
 * path otherwise. Other kinds of reparse points give an empty string and
 * FError() 4392.
 *
 * $NOTES$
 * `cFileName` that is missing or not a string raises an argument error.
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
 * FileLinkSym(), FileLink(), FileNameExists(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_linkread_src.txt"
   LOCAL cLink := "xdev_doc_linkread_file.lnk"
   LOCAL cMissing := "xdev_doc_linkread_missing.txt"
   LOCAL cDangling := "xdev_doc_linkread_dangling.lnk"

   MemoWrit( cSource, "xDev", .F. )

   IF FileLinkSym( cSource, cLink ) == 0
      s_Check( 'FileLinkRead( cLink )                  ', FileLinkRead( cLink ), cSource )
      s_Check( 'FError() after success                 ', FError(), 0 )
   ENDIF

   IF FileLinkSym( cMissing, cDangling ) == 0
      s_Check( 'FileLinkRead( cDangling )              ', FileLinkRead( cDangling ), cMissing )
   ENDIF

   s_Check( 'FileLinkRead( cSource ): not a link    ', FileLinkRead( cSource ), "" )
   s_Check( 'FError() after that call               ', FError() <> 0, .T. )
   s_Check( 'FileLinkRead( cMissing )               ', FileLinkRead( cMissing ), "" )
   s_Check( 'FError() for a missing name            ', FError(), 2 )
   s_Check( 'FileLinkRead( 1 ): error               ', s_ErrorCode( {|| FileLinkRead( 1 ) } ), 1102 )
   s_Check( 'FileLinkRead(): error                  ', s_ErrorCode( {|| FileLinkRead() } ), 1102 )

   FErase( cLink )
   FErase( cDangling )
   FErase( cSource )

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
