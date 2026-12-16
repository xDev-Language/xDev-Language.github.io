/*
 * $DOC$
 * $NAME$
 * Set()
 *
 * $ONELINER$
 * Read or change a setting of the runtime
 *
 * $SYNTAX$
 * Set( nSetting, [xNew], [lOpenMode] ) --> xOld
 *
 * $ARGUMENTS$
 * `nSetting`: the number of the setting, one of the _SET_ constants of
 * set.ch.
 * `xNew`: the new value. Its type depends on the setting, see the table.
 * Without it, or with NIL, the setting does not change.
 * `lOpenMode`: only for _SET_ALTFILE, _SET_EXTRAFILE and _SET_PRINTFILE.
 * .T. keeps the text of an existing file and writes after it. .F. or
 * omitted makes the file empty. The other settings ignore it.
 *
 * $RETURNS$
 * The value of the setting before the call.
 *
 * $DESCRIPTION$
 * Set() reads a setting and, with `xNew`, changes it. The result is always
 * the old value, so a program can save it and put it back later.
 *
 * A logical setting takes .T. or .F. and also the strings "ON" and "OFF",
 * in uppercase or lowercase. It always returns a logical value.
 *
 * The settings of set.ch:
 *
 * | Constant | Type | Default | What the runtime does |
 * |---|---|---|---|
 * | _SET_EXACT | logical | .F. | On: = and the other comparisons of strings use the whole strings, blanks at the end do not count. Off: a longer left string equals a right string it starts with |
 * | _SET_FIXED | logical | .F. | On: ? and QOut() write numbers with the decimals of _SET_DECIMALS. Transform() without a picture uses them for integers too |
 * | _SET_DECIMALS | number | 2 | The decimals of _SET_FIXED and of Transform() without a picture. A value above 255 is stored as 255 |
 * | _SET_DATEFORMAT | string | "MM/DD/YY" | The date format of DToC(), CToD() and the other date functions. At most 12 characters. The number of Y letters sets SetCentury() |
 * | _SET_EPOCH | number | 1900 | The first year of the century that CToD() gives a year of two digits. From 0 to 9900 |
 * | _SET_PATH | string | "" | Directories, separated by commas or semicolons, where File() and the database functions look for a name without a directory |
 * | _SET_DEFAULT | string | "" | The directory of a name without a directory in File(), ADir(), COPY FILE, TYPE, the files of _SET_ALTFILE, _SET_EXTRAFILE and _SET_PRINTFILE and the database files. DefPath() returns it |
 * | _SET_EXCLUSIVE | logical | .T. | DbUseArea() without `lShared` opens the table exclusively |
 * | _SET_SOFTSEEK | logical | .F. | DbSeek() without `lSoftSeek` takes this value |
 * | _SET_UNIQUE | logical | .F. | A new index without its own unique argument takes this value |
 * | _SET_DELETED | logical | .F. | The database functions skip deleted records |
 * | _SET_CANCEL | logical | .T. | Alt+C ends the program. The same setting as SetCancel() |
 * | _SET_DEBUG | | | Not supported, error 1102 |
 * | _SET_TYPEAHEAD | number | 50 | Stored only, the runtime does not use it. From 0 to 4096 |
 * | _SET_COLOR | string | | The colors of the screen, as SetColor() |
 * | _SET_CURSOR | number | | The shape of the cursor, as SetCursor() |
 * | _SET_CONSOLE | logical | .T. | ? and ?? write to the screen |
 * | _SET_ALTERNATE | logical | .F. | ? and ?? also write to the file of _SET_ALTFILE |
 * | _SET_ALTFILE | string | "" | The file of _SET_ALTERNATE, see below |
 * | _SET_DEVICE | string | "SCREEN" | "PRINTER": @ SAY writes to the printer. Takes "SCREEN" or "PRINTER" in any case and returns them in uppercase |
 * | _SET_EXTRA | logical | .F. | ? and ?? also write to the file of _SET_EXTRAFILE |
 * | _SET_EXTRAFILE | string | "" | A second file like the one of _SET_ALTFILE |
 * | _SET_PRINTER | logical | .F. | ? and ?? also write to the printer |
 * | _SET_PRINTFILE | string | "" | The file or device of the printer, see below |
 * | _SET_MARGIN | number | 0 | The blanks at the left of a printed line. At most 4096, a negative value is stored as 0 |
 * | _SET_BELL | logical | .F. | Stored only, the runtime does not use it |
 * | _SET_CONFIRM | logical | .F. | On: in READ a full Get waits for Enter |
 * | _SET_ESCAPE | logical | .T. | On: Esc ends READ |
 * | _SET_INSERT | logical | .F. | READ edits in insert mode. The Ins key switches it |
 * | _SET_EXIT | logical | .F. | On: Up on the first Get and Down on the last Get end READ |
 * | _SET_INTENSITY | logical | .T. | On: MENU TO shows the chosen item in the enhanced color |
 * | _SET_SCOREBOARD | logical | .T. | Stored only, the runtime does not use it |
 * | _SET_DELIMITERS | logical | .F. | Stored only, the runtime does not use it |
 * | _SET_DELIMCHARS | string | "::" | Stored only, the runtime does not use it. At most 15 characters |
 * | _SET_WRAP | logical | .F. | On: MENU TO goes from the last item to the first and back |
 * | _SET_MESSAGE | number | 0 | The row of the messages of MENU TO, 0 shows none. From 0 to 4096 |
 * | _SET_MCENTER | logical | .F. | On: MENU TO centers the message in its row |
 * | _SET_SCROLLBREAK to _SET_AUTOSHARE | | | Not supported, error 1102 |
 *
 * set.ch defines the constants from _SET_SCROLLBREAK (38) to
 * _SET_AUTOSHARE (47) and _SET_DEBUG (13), but Set() has none of these
 * settings. Each of them raises error 1102, also when it is only read.
 *
 * The files of _SET_ALTFILE, _SET_EXTRAFILE and _SET_PRINTFILE work in the
 * same way. A new name closes the old file and opens the new one. A name
 * without an extension gets ".txt", or ".prn" for the printer, and a name
 * without a directory goes to the directory of _SET_DEFAULT. An empty
 * string only closes the file. The result is the name as it was given to
 * Set(), "" when no file was open. On Windows PRN and LPT or COM with one
 * digit, such as LPT1, are devices, on Linux every name that starts with
 * "/dev/". A device
 * gets no extension and no directory and keeps no text. Without a file of
 * _SET_PRINTFILE the printer writes to LPT1 on Windows and to /dev/lp0 on
 * Linux.
 *
 * The SET commands of std.ch call Set(). SET EXACT ON is
 * Set( _SET_EXACT, "ON" ), SET DECIMALS TO 4 is Set( _SET_DECIMALS, 4 ) and
 * SET ALTERNATE TO cFile ADDITIVE is Set( _SET_ALTFILE, cFile, .T. ). The
 * century of dates has no setting here, SetCentury() changes it.
 *
 * $NOTES$
 * `nSetting` that is not a number, or a number without a setting, raises
 * argument error 1102.
 *
 * `xNew` of a wrong type, a string other than "ON" or "OFF" for a logical
 * setting, or a number or string out of its range raises error 1102. The
 * setting then keeps its value.
 *
 * _SET_COLOR and _SET_CURSOR need a screen driver. Without one they raise
 * error 1901.
 *
 * A file of _SET_ALTFILE, _SET_EXTRAFILE or _SET_PRINTFILE that cannot be
 * created raises error 2013. The old file is closed at that moment, so no
 * file is open after the error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * set.ch
 *
 * $SEEALSO$
 * SetCentury(), SetCancel(), SetColor(), SetCursor(), DefPath(), Transform(), QOut(), CToD(), DToC()
 *
 * $DOCEND$
 */

#include "set.ch"

PROCEDURE Main()

   LOCAL lExact := Set( _SET_EXACT )
   LOCAL nDecimals := Set( _SET_DECIMALS )
   LOCAL nMargin := Set( _SET_MARGIN )
   LOCAL cDevice := Set( _SET_DEVICE )
   LOCAL cDefault := Set( _SET_DEFAULT )
   LOCAL lConsole := Set( _SET_CONSOLE )
   LOCAL lAlternate := Set( _SET_ALTERNATE )
   LOCAL cAltFile := Set( _SET_ALTFILE )
   LOCAL cLong := "abc"
   LOCAL cShort := "ab"
   LOCAL lOld

   // Set() returns the old value
   lOld := Set( _SET_EXACT, .T. )
   s_Check( 'Set( _SET_EXACT, .T. ) gives the old  ', lOld, lExact )
   s_Check( 'Set( _SET_EXACT ) reads the new value ', Set( _SET_EXACT ), .T. )
   s_Check( '"abc" = "ab" with EXACT on            ', cLong = cShort, .F. )
   Set( _SET_EXACT, "off" )
   s_Check( '"off" switches EXACT off              ', Set( _SET_EXACT ), .F. )
   s_Check( '"abc" = "ab" with EXACT off           ', cLong = cShort, .T. )
   s_Check( 'Set( _SET_EXACT, NIL ) only reads     ', Set( _SET_EXACT, NIL ), .F. )

   // Numbers out of the stored range
   Set( _SET_DECIMALS, 300 )
   s_Check( 'DECIMALS above 255 is 255             ', Set( _SET_DECIMALS ), 255 )
   Set( _SET_MARGIN, -5 )
   s_Check( 'A negative MARGIN is 0                ', Set( _SET_MARGIN ), 0 )

   // Strings
   Set( _SET_DEVICE, "printer" )
   s_Check( 'DEVICE is returned in uppercase       ', Set( _SET_DEVICE ), "PRINTER" )
   Set( _SET_DEFAULT, "data" )
   s_Check( 'DefPath() follows DEFAULT             ', DefPath(), "data" + OsPathSeparator() )
   Set( _SET_DEFAULT, cDefault )

   // The file of ALTERNATE, .T. as the third argument keeps its text
   Set( _SET_ALTFILE, "xdev-doc-set" )
   Set( _SET_ALTERNATE, .T. )
   Set( _SET_CONSOLE, .F. )
   QOut( "first" )
   Set( _SET_ALTFILE, "xdev-doc-set", .T. )
   QOut( "second" )
   Set( _SET_CONSOLE, lConsole )
   Set( _SET_ALTERNATE, lAlternate )
   s_Check( 'ALTFILE gives the name it got         ', Set( _SET_ALTFILE, "" ), "xdev-doc-set" )
   s_Check( 'The file got ".txt" and both lines    ', FileLoad( "xdev-doc-set.txt" ), Eol() + "first" + Eol() + "second" )
   s_Check( 'Test file removed                     ', FErase( "xdev-doc-set.txt" ), 0 )

   // Errors
   s_Check( 'Set(): expected error                 ', s_ErrorCode( {|| Set() } ), 1102 )
   s_Check( 'Set( "EXACT" ): expected error        ', s_ErrorCode( {|| Set( "EXACT" ) } ), 1102 )
   s_Check( 'Set( _SET_DEBUG ): expected error     ', s_ErrorCode( {|| Set( _SET_DEBUG ) } ), 1102 )
   s_Check( 'Set( _SET_EXACT, 1 ): expected error  ', s_ErrorCode( {|| Set( _SET_EXACT, 1 ) } ), 1102 )
   s_Check( 'Set( _SET_EPOCH, 9901 ): error        ', s_ErrorCode( {|| Set( _SET_EPOCH, 9901 ) } ), 1102 )
   s_Check( 'Set( _SET_DEVICE, "FILE" ): error     ', s_ErrorCode( {|| Set( _SET_DEVICE, "FILE" ) } ), 1102 )
   s_Check( 'EXACT kept after the error            ', Set( _SET_EXACT ), .F. )

   // Put every setting back
   Set( _SET_EXACT, lExact )
   Set( _SET_DECIMALS, nDecimals )
   Set( _SET_MARGIN, nMargin )
   Set( _SET_DEVICE, cDevice )
   Set( _SET_ALTFILE, cAltFile, .T. )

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
