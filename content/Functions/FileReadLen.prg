/*
 * $DOC$
 * $NAME$
 * FileReadLen()
 *
 * $ONELINER$
 * Read up to a number of bytes into a new string
 *
 * $SYNTAX$
 * FileReadLen( pHandle, nToRead, [nTimeOut := -1] ) --> cBuffer
 *
 * $ARGUMENTS$
 * `pHandle`: a file resource open for reading, as returned by FileOpen()
 * or FileTemp().
 *
 * `nToRead`: the number of bytes to read. Zero or a negative value reads
 * nothing.
 *
 * `nTimeOut`: leave it at -1. Omitted or NIL means -1. Any other value
 * reads nothing and sets FError() to 50.
 *
 * $RETURNS$
 * A new string with the bytes read. "" when nothing was read, at the end
 * of the file and after an error.
 *
 * $DESCRIPTION$
 * FileReadLen() reads up to `nToRead` bytes at the current position of
 * `pHandle`, in one read operation, and advances the position by the
 * number of bytes read. The result holds exactly the bytes read. Bytes such
 * as Chr(0) are kept. Near the end of the file the result is shorter than
 * `nToRead`.
 *
 * `nToRead` counts bytes, not characters. A count that ends inside a
 * multibyte UTF-8 character returns only part of that character, and the
 * next read starts with its remaining bytes.
 *
 * FError() is set after each call. It is 0 after success and at the end of
 * the file, so "" with FError() 0 means that no bytes were left. After a
 * failure it holds the error code, 6 for a resource that was closed with
 * FileClose() and 50 for a timeout other than -1.
 *
 * $NOTES$
 * Unlike FileRead(), FileReadLen() needs no preallocated buffer. A buffer
 * of `nToRead` bytes is reserved before reading, so ask only for what is
 * needed.
 *
 * `pHandle` that is not a file resource, `nToRead` that is missing or not
 * a number, and `nTimeOut` that is not a number raise argument error 1102.
 * The example checks these errors with s_ErrorCode(), which catches the
 * error so that the example continues.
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
 * FileReadAt(), FileOpen(), FileRead(), FileSeek(), FileClose(), FileError(), FReadStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_filereadlen.bin"
   LOCAL pFile

   /* 13 bytes: "ab", Chr( 0 ), "cd" and four 2-byte letters */
   s_Check( 'FileSave( cFile, cData )              ', FileSave( cFile, "ab" + Chr( 0 ) + "cd" + "żółć" ), .T. )

   pFile := FileOpen( cFile )
   s_Check( 'FileOpen( cFile ) gives a resource    ', pFile == NIL, .F. )
   IF pFile == NIL
      FErase( cFile )
      RETURN
   ENDIF

   s_Check( 'FileReadLen( pFile, 2 )               ', FileReadLen( pFile, 2 ), "ab" )
   s_Check( 'FError() after success                 ', FError(), 0 )
   s_Check( 'FileReadLen( pFile, 3 ) keeps Chr( 0 )', FileReadLen( pFile, 3 ), Chr( 0 ) + "cd" )
   s_Check( 'FileReadLen( pFile, 4 ) counts bytes  ', FileReadLen( pFile, 4 ), "żó" )
   s_Check( 'FileReadLen( pFile, 100 ) rest        ', FileReadLen( pFile, 100 ), "łć" )
   s_Check( 'FileReadLen( pFile, 100 ) at EOF      ', FileReadLen( pFile, 100 ), "" )
   s_Check( 'FError() at EOF                       ', FError(), 0 )
   s_Check( 'FileSeek( pFile, 0 )                  ', FileSeek( pFile, 0 ), 0 )
   s_Check( 'FileReadLen( pFile, 0 )               ', FileReadLen( pFile, 0 ), "" )
   s_Check( 'FileReadLen( pFile, -1 )              ', FileReadLen( pFile, -1 ), "" )
   s_Check( 'FileReadLen( pFile, 2, -1 )           ', FileReadLen( pFile, 2, -1 ), "ab" )
   s_Check( 'FileReadLen( pFile, 2, NIL )          ', FileReadLen( pFile, 2, NIL ), Chr( 0 ) + "c" )
   s_Check( 'FileReadLen( pFile, 2, 1000 )         ', FileReadLen( pFile, 2, 1000 ), "" )
   s_Check( 'FError() after timeout                 ', FError(), 50 )
   s_Check( 'Position unchanged after timeout      ', FileReadLen( pFile, 1 ), "d" )

   s_Check( 'Not a file resource: error            ', s_ErrorCode( {|| FileReadLen( 1, 2 ) } ), 1102 )
   s_Check( 'Missing nToRead: error                ', s_ErrorCode( {|| FileReadLen( pFile ) } ), 1102 )
   s_Check( 'Non-numeric nToRead: error            ', s_ErrorCode( {|| FileReadLen( pFile, "2" ) } ), 1102 )
   s_Check( 'Non-numeric nTimeOut: error           ', s_ErrorCode( {|| FileReadLen( pFile, 2, "1" ) } ), 1102 )

   s_Check( 'FileClose( pFile )                    ', FileClose( pFile ), .T. )
   s_Check( 'FileReadLen() after FileClose()       ', FileReadLen( pFile, 2 ), "" )
   s_Check( 'FError() after FileClose()            ', FError(), 6 )

   FErase( cFile )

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
