/*
 * $DOC$
 * $NAME$
 * Base64EncodeFile()
 *
 * $ONELINER$
 * Encode the bytes of a file in Base64 and write them to another file
 *
 * $SYNTAX$
 * Base64EncodeFile( cInFile, cOutFile ) --> NIL
 *
 * $ARGUMENTS$
 * `cInFile`: the file to encode. It may contain any bytes.
 *
 * `cOutFile`: the file that gets the Base64 text. It is created, or
 * replaced when it exists.
 *
 * Both names are used as given. A name without a directory refers to the
 * current directory. SET DEFAULT and SET PATH are not used.
 *
 * $RETURNS$
 * NIL. Call FError() right after the function: 0 means success.
 *
 * $DESCRIPTION$
 * Base64EncodeFile() reads the whole of `cInFile` into memory, encodes it
 * as Base64Encode() does and writes the text to `cOutFile`. The result is
 * the standard Base64 alphabet with "=" padding, four characters for every
 * started group of three bytes.
 *
 * The text is written in one line. No line breaks are inserted and no line
 * break is added at the end, however large the file is. An empty
 * `cInFile` gives an empty `cOutFile`.
 *
 * Base64DecodeFile() performs the reverse conversion.
 *
 * $NOTES$
 * When `cInFile` cannot be read, nothing is written, `cOutFile` stays as
 * it was and FError() returns the error of the system. When `cOutFile`
 * cannot be created, FError() returns the error of the system as well. No
 * runtime error is raised in these cases.
 *
 * The whole file and its encoded text are held in memory at the same time.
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
 * Base64DecodeFile(), Base64Encode(), Base64Decode(), UUEncodeFile(), FError(), FileLoad(), FileSave(), FErase()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cData := "A" + Chr( 0 ) + BChr( 255 ) + BChr( 128 ) + Replicate( "xDev", 30 )
   LOCAL cSource := "xdev-doc-b64encodefile-source.bin"
   LOCAL cText := "xdev-doc-b64encodefile-text.txt"
   LOCAL cEmpty := "xdev-doc-b64encodefile-empty.bin"
   LOCAL cTarget := "xdev-doc-b64encodefile-target.txt"
   LOCAL cMissing := "xdev-doc-b64encodefile-missing.bin"
   LOCAL cEncoded

   s_Fixture( cSource, cData )
   s_Fixture( cText, "xDev" )
   s_Fixture( cEmpty, "" )
   s_Fixture( cTarget, Replicate( "old text ", 100 ) )

   // 124 bytes give 168 characters, the old text of the target is replaced
   s_Check( 'Return value', Base64EncodeFile( cSource, cTarget ), NIL )
   s_Check( 'Success', FError(), 0 )
   cEncoded := FileLoad( cTarget )
   s_Check( 'Length of the text', BLen( cEncoded ), 168 )
   s_Check( 'Same as Base64Encode()', cEncoded, Base64Encode( cData ) )
   s_Check( 'One line', At( Chr( 10 ), cEncoded ) + At( Chr( 13 ), cEncoded ), 0 )
   s_Check( 'Binary round trip', Base64Decode( cEncoded ), cData )

   s_Check( 'Empty file return', Base64EncodeFile( cEmpty, cTarget ), NIL )
   s_Check( 'Empty file gives empty text', FileLoad( cTarget ), "" )

   Base64EncodeFile( cText, cTarget )
   s_Check( 'Known text', FileLoad( cTarget ), "eERldg==" )

   // A missing source leaves the target as it was
   FErase( cMissing )
   s_Check( 'Missing source return', Base64EncodeFile( cMissing, cTarget ), NIL )
   s_Check( 'Expected I/O error', FError() != 0, .T. )
   s_Check( 'Target unchanged', FileLoad( cTarget ), "eERldg==" )

   Base64EncodeFile( cText, "xdev-doc-b64encodefile-no-such-dir/target.txt" )
   s_Check( 'Expected error: target directory missing', FError() != 0, .T. )

   s_Check( 'Expected argument error: number', s_ErrorCode( {|| Base64EncodeFile( 1, cTarget ) } ), 1102 )
   s_Check( 'Expected argument error: target', s_ErrorCode( {|| Base64EncodeFile( cText, 2 ) } ), 1102 )
   s_Check( 'Expected argument error: missing target', s_ErrorCode( {|| Base64EncodeFile( cText ) } ), 1102 )
   s_Check( 'Expected argument error: missing', s_ErrorCode( {|| Base64EncodeFile() } ), 1102 )

   FErase( cSource )
   FErase( cText )
   FErase( cEmpty )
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
