/*
 * $DOC$
 * $NAME$
 * FileCopyEx()
 *
 * $ONELINER$
 * Copy a file in blocks, with progress reporting and the original time
 *
 * $SYNTAX$
 * FileCopyEx( cSource, cTarget, [nBufSize], [lKeepTime], [bProgress] ) --> nResult
 *
 * $ARGUMENTS$
 * `cSource`: the name of the file to copy, with a path when needed.
 *
 * `cTarget`: the name of the copy, with a path when needed.
 *
 * `nBufSize`: the size of one block in bytes. It must be greater than 0.
 * Omitted or NIL means 65536.
 *
 * `lKeepTime`: `.T.` gives the copy the time of the last change of
 * `cSource`. Omitted or NIL means `.T.`.
 *
 * `bProgress`: an optional code block evaluated during the copy. It gets
 * two numbers, the bytes copied so far and the size of `cSource`.
 *
 * $RETURNS$
 * 0 when the file was copied, -1 when it was not.
 *
 * $DESCRIPTION$
 * FileCopyEx() reads `cSource` and writes it to `cTarget` one block at a
 * time. An existing `cTarget` is replaced. Its old contents are lost.
 * `cSource` stays. While the copy runs, other programs cannot write to
 * `cSource`.
 *
 * `bProgress` is evaluated before each block is read, and once more after
 * the last block. The first call gets 0 copied bytes and the last call gets
 * all bytes. For an empty file it is evaluated once with 0 and 0. When the
 * block returns `.F.`, the copy stops, FileCopyEx() returns -1 and FError()
 * is 1223. Any other return value lets the copy go on.
 *
 * With `lKeepTime` the time is set after all data has been written, with
 * millisecond precision.
 *
 * FError() is set after each call. It is 0 after success. After a failure
 * it holds the error code, for example 2 when `cSource` does not exist.
 *
 * On Windows the copy gets the attributes of `cSource`, for example the
 * read-only attribute. On Linux the copy gets the permission bits of
 * `cSource`, and a copy of a file onto itself fails with FError() 13.
 *
 * $NOTES$
 * A copy that fails or is stopped after `cTarget` was opened leaves
 * `cTarget` in place, with the bytes written so far.
 *
 * `cSource` or `cTarget` that is missing or not a string raises an
 * argument error. `nBufSize` that is not a number greater than 0,
 * `lKeepTime` that is not logical and `bProgress` that is not a code block
 * raise an argument error too, unless they are NIL.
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
 * FileCopy(), FileMove(), FileDate(), FileTime(), FileAttr(), FError()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cSource := "xdev_doc_copyex_src.txt"
   LOCAL cTarget := "xdev_doc_copyex_dst.txt"
   LOCAL cMissing := "xdev_doc_copyex_missing.txt"
   LOCAL nTimeMs := 1000000000000
   LOCAL nTarget := 0
   LOCAL aCalls := {}
   LOCAL bProgress := {| nDone, nTotal | AAdd( aCalls, LTrim( Str( nDone ) ) + "/" + LTrim( Str( nTotal ) ) ) }

   MemoWrit( cSource, "0123456789", .F. )
   MemoWrit( cTarget, "old and longer data", .F. )
   FileTimeSet( cSource, nTimeMs )

   s_Check( 'FileCopyEx( cSource, cTarget )          ', FileCopyEx( cSource, cTarget ), 0 )
   s_Check( 'FError() after success                  ', FError(), 0 )
   s_Check( 'MemoRead( cTarget )                     ', MemoRead( cTarget ), "0123456789" )
   s_Check( 'FileTimeGet( cTarget, @nTarget )        ', FileTimeGet( cTarget, @nTarget ), .T. )
   s_Check( 'Time of cSource kept                    ', nTarget, nTimeMs )

   FErase( cTarget )

   s_Check( 'FileCopyEx() with lKeepTime .F.         ', FileCopyEx( cSource, cTarget, NIL, .F. ), 0 )
   FileTimeGet( cTarget, @nTarget )
   s_Check( 'Time of cSource not kept                ', nTarget <> nTimeMs, .T. )

   s_Check( 'FileCopyEx() with 4 byte blocks         ', FileCopyEx( cSource, cTarget, 4, NIL, bProgress ), 0 )
   s_Check( 'Progress calls                          ', s_Join( aCalls ), "0/10 4/10 8/10 10/10" )
   s_Check( 'MemoRead( cTarget )                     ', MemoRead( cTarget ), "0123456789" )

   s_Check( 'FileCopyEx() stopped by bProgress       ', FileCopyEx( cSource, cTarget, NIL, NIL, {|| .F. } ), -1 )
   s_Check( 'FError() after the stop                 ', FError(), 1223 )
   s_Check( 'cTarget left empty                      ', MemoRead( cTarget ), "" )

   s_Check( 'FileCopyEx( cMissing, cTarget )         ', FileCopyEx( cMissing, cTarget ), -1 )
   s_Check( 'FError() for a missing file             ', FError(), 2 )

   s_Check( 'FileCopyEx( 1, cTarget ): error         ', s_ErrorCode( {|| FileCopyEx( 1, cTarget ) } ), 1102 )
   s_Check( 'FileCopyEx( cSource ): error            ', s_ErrorCode( {|| FileCopyEx( cSource ) } ), 1102 )
   s_Check( 'nBufSize 0: error                       ', s_ErrorCode( {|| FileCopyEx( cSource, cTarget, 0 ) } ), 1102 )
   s_Check( 'nBufSize "4": error                     ', s_ErrorCode( {|| FileCopyEx( cSource, cTarget, "4" ) } ), 1102 )
   s_Check( 'lKeepTime 1: error                      ', s_ErrorCode( {|| FileCopyEx( cSource, cTarget, NIL, 1 ) } ), 1102 )
   s_Check( 'bProgress "x": error                    ', s_ErrorCode( {|| FileCopyEx( cSource, cTarget, NIL, NIL, "x" ) } ), 1102 )

   FErase( cSource )
   FErase( cTarget )

RETURN

STATIC FUNCTION s_Join( aList )

   LOCAL cResult := ""
   LOCAL n

   FOR n := 1 TO Len( aList )
      cResult += IIF( n > 1, " ", "" ) + aList[ n ]
   NEXT

RETURN cResult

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
