/*
 * $DOC$
 * $NAME$
 * FReadStr()
 *
 * $ONELINER$
 * Read bytes from a file handle into a new string, up to Chr(0)
 *
 * $SYNTAX$
 * FReadStr( nHandle, nBytes ) --> cString
 *
 * $ARGUMENTS$
 * `nHandle`: a numeric handle open for reading, as returned by FOpen() or
 * FCreate().
 *
 * `nBytes`: the number of bytes to read. The integer part of the number is
 * used. Zero, a negative value or a missing argument reads nothing.
 *
 * $RETURNS$
 * The bytes read, up to but not including the first Chr(0). "" at the end
 * of the file and after an error.
 *
 * $DESCRIPTION$
 * FReadStr() reads up to `nBytes` bytes at the current position of the
 * file, in one read operation, and advances the position by the number of
 * bytes read. The result ends before the first Chr(0) among those bytes.
 * The position still moves past all bytes read, including the Chr(0) and
 * the bytes after it.
 *
 * `nBytes` counts bytes, not characters. A count that ends inside a
 * multibyte UTF-8 character returns only part of that character.
 *
 * FError() is set after each call. It is 0 when the read succeeded, also at
 * the end of the file, so "" with FError() 0 means that no bytes were left
 * or that the first byte read was Chr(0). After a failed read FError()
 * holds the error code and the result is "".
 *
 * $NOTES$
 * The arguments are not checked and no argument error is raised. A missing
 * or non-numeric `nHandle` is used as handle 0. A buffer of `nBytes` bytes
 * is reserved before reading, so ask only for what is needed.
 *
 * To read binary data that may contain Chr(0), use FRead() or FileReadLen().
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
 * FRead(), FOpen(), FSeek(), FClose(), FError(), FileReadLen()
 *
 * $DOCEND$
 */

#include "fileio.ch"

PROCEDURE Main()

   LOCAL cFile := "xdev_doc_freadstr.bin"
   LOCAL nHandle

   /* 13 bytes: "ab", Chr( 0 ), "cd" and four 2-byte letters */
   s_Check( 'FileSave( cFile, cData )             ', FileSave( cFile, "ab" + Chr( 0 ) + "cd" + "żółć" ), .T. )

   nHandle := FOpen( cFile )
   s_Check( 'FOpen( cFile ) gives a handle        ', nHandle >= 0, .T. )
   IF nHandle < 0
      FErase( cFile )
      RETURN
   ENDIF

   s_Check( 'FReadStr( nHandle, 2 )               ', FReadStr( nHandle, 2 ), "ab" )
   s_Check( 'Position after 2 bytes               ', FSeek( nHandle, 0, FS_RELATIVE ), 2 )
   s_Check( 'FReadStr( nHandle, 3 ) at Chr( 0 )   ', FReadStr( nHandle, 3 ), "" )
   s_Check( 'FError() after Chr( 0 )              ', FError(), 0 )
   s_Check( 'Position moved past Chr( 0 )         ', FSeek( nHandle, 0, FS_RELATIVE ), 5 )
   s_Check( 'FReadStr( nHandle, 4 ) counts bytes  ', FReadStr( nHandle, 4 ), "żó" )
   s_Check( 'FReadStr( nHandle, 100 ) rest        ', FReadStr( nHandle, 100 ), "łć" )
   s_Check( 'FReadStr( nHandle, 100 ) at EOF      ', FReadStr( nHandle, 100 ), "" )
   s_Check( 'FError() at EOF                      ', FError(), 0 )
   s_Check( 'FSeek( nHandle, 0 )                  ', FSeek( nHandle, 0 ), 0 )
   s_Check( 'FReadStr( nHandle, 100 ) whole file  ', FReadStr( nHandle, 100 ), "ab" )
   s_Check( 'Position after whole file            ', FSeek( nHandle, 0, FS_RELATIVE ), 13 )
   s_Check( 'FSeek( nHandle, 3 )                  ', FSeek( nHandle, 3 ), 3 )
   s_Check( 'FReadStr( nHandle, 2 ) after Chr( 0 )', FReadStr( nHandle, 2 ), "cd" )
   s_Check( 'FReadStr( nHandle, 0 )               ', FReadStr( nHandle, 0 ), "" )
   s_Check( 'FReadStr( nHandle, -1 )              ', FReadStr( nHandle, -1 ), "" )
   s_Check( 'FReadStr( nHandle ) without nBytes   ', FReadStr( nHandle ), "" )
   s_Check( 'Position unchanged                   ', FSeek( nHandle, 0, FS_RELATIVE ), 5 )
   s_Check( 'FClose( nHandle )                    ', FClose( nHandle ), .T. )

   nHandle := FOpen( cFile, FO_WRITE )
   s_Check( 'FOpen( cFile, FO_WRITE )             ', nHandle >= 0, .T. )
   IF nHandle >= 0
      s_Check( 'FReadStr() on write-only handle     ', FReadStr( nHandle, 4 ), "" )
      s_Check( 'FError() after failed read          ', FError() <> 0, .T. )
      FClose( nHandle )
   ENDIF

   FErase( cFile )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
