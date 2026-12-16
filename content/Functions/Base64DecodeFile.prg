/*
 * $DOC$
 * $NAME$
 * Base64DecodeFile()
 *
 * $ONELINER$
 * Decode a Base64 text file and write the bytes to another file
 *
 * $SYNTAX$
 * Base64DecodeFile( cInFile, cOutFile ) --> NIL
 *
 * $ARGUMENTS$
 * `cInFile`: the file with the Base64 text.
 *
 * `cOutFile`: the file that gets the decoded bytes. It is created, or
 * replaced when it exists.
 *
 * Both names are used as given. A name without a directory refers to the
 * current directory. SET DEFAULT and SET PATH are not used.
 *
 * $RETURNS$
 * NIL. Call FError() right after the function: 0 means success.
 *
 * $DESCRIPTION$
 * Base64DecodeFile() reads the whole of `cInFile` into memory, decodes it
 * as Base64Decode() does and writes the bytes to `cOutFile`.
 *
 * Both the standard alphabet with "+" and "/" and the URL alphabet with "-"
 * and "_" are accepted, even mixed. Line breaks and every other character
 * outside the alphabet are skipped, so a text split into lines of any length
 * is decoded as one block. Decoding stops at the first "=", the rest of the
 * file is ignored. Bits of an incomplete last group that do not make a whole
 * byte are dropped.
 *
 * Base64EncodeFile() performs the reverse conversion.
 *
 * $NOTES$
 * The text is not validated. Characters that do not belong to Base64 never
 * cause an error, they are skipped, and FError() stays 0. Any file, even an
 * empty one, gives a `cOutFile`, possibly empty.
 *
 * When `cInFile` cannot be read, nothing is written, `cOutFile` stays as
 * it was and FError() returns the error of the system. When `cOutFile`
 * cannot be created, FError() returns the error of the system as well. No
 * runtime error is raised in these cases.
 *
 * The whole file and the decoded bytes are held in memory at the same time.
 *
 * `cInFile` or `cOutFile` that is missing or not a string raises argument
 * error 1102. The example calls the function with such values on purpose.
 * s_ErrorCode() catches the error so that the example continues. A missing
 * or different error is reported as ERROR. Checks titled Expected exercise
 * failure paths on purpose.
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
 * Base64EncodeFile(), Base64Decode(), Base64Encode(), UUDecodeFile(), FError(), FileLoad(), FileSave(), FErase()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cData := "A" + Chr( 0 ) + BChr( 255 ) + BChr( 128 ) + Replicate( "xDev", 30 )
   LOCAL cSource := "xdev-doc-b64decodefile-source.txt"
   LOCAL cTarget := "xdev-doc-b64decodefile-target.bin"
   LOCAL cMissing := "xdev-doc-b64decodefile-missing.txt"
   LOCAL cCRLF := Chr( 13 ) + Chr( 10 )

   s_Fixture( cSource, "Zm9v" + cCRLF + "YmFy" + cCRLF )
   s_Fixture( cTarget, Replicate( "old data ", 100 ) )
   s_Check( 'Return value', Base64DecodeFile( cSource, cTarget ), NIL )
   s_Check( 'Success', FError(), 0 )
   s_Check( 'Line breaks skipped', FileLoad( cTarget ), "foobar" )

   s_Check( 'Binary round trip', s_Decode( Base64Encode( cData ), cSource, cTarget ), cData )
   s_Check( 'Standard alphabet', s_Decode( "+/8=", cSource, cTarget ), BChr( 251 ) + BChr( 255 ) )
   s_Check( 'URL alphabet', s_Decode( "-_8=", cSource, cTarget ), BChr( 251 ) + BChr( 255 ) )
   s_Check( 'Stops at the first =', s_Decode( "Zg==Zm9v", cSource, cTarget ), "f" )
   s_Check( 'Incomplete group dropped', s_Decode( "Zm9vY", cSource, cTarget ), "foo" )
   s_Check( 'Empty file', s_Decode( "", cSource, cTarget ), "" )

   // Characters outside the alphabet are skipped without an error
   s_Fixture( cSource, "Zm9v*Ym Fy!" )
   Base64DecodeFile( cSource, cTarget )
   s_Check( 'No error for other characters', FError(), 0 )
   s_Check( 'Other characters skipped', FileLoad( cTarget ), "foobar" )

   // A missing source leaves the target as it was
   FErase( cMissing )
   s_Check( 'Missing source return', Base64DecodeFile( cMissing, cTarget ), NIL )
   s_Check( 'Expected I/O error', FError() != 0, .T. )
   s_Check( 'Target unchanged', FileLoad( cTarget ), "foobar" )

   Base64DecodeFile( cSource, "xdev-doc-b64decodefile-no-such-dir/target.bin" )
   s_Check( 'Expected error: target directory missing', FError() != 0, .T. )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| Base64DecodeFile( 1, cTarget ) } ), 1102 )
   s_Check( 'Expected argument error: target', s_ErrorCode( {|| Base64DecodeFile( cSource, 2 ) } ), 1102 )
   s_Check( 'Expected argument error: missing target', s_ErrorCode( {|| Base64DecodeFile( cSource ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Base64DecodeFile() } ), 1102 )

   FErase( cSource )
   FErase( cTarget )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + ": " + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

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

STATIC PROCEDURE s_Fixture( cFile, cData )

   IF ! FileSave( cFile, cData )
      QOut( "Create " + cFile + ": ERROR" )
   ENDIF

RETURN

// Write cText to cSource, decode it to cTarget and return the bytes of cTarget
STATIC FUNCTION s_Decode( cText, cSource, cTarget )

   s_Fixture( cSource, cText )
   Base64DecodeFile( cSource, cTarget )

RETURN FileLoad( cTarget )
