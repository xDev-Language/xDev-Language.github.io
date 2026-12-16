/*
 * $DOC$
 * $NAME$
 * GtFileDialog()
 *
 * $ONELINER$
 * Let the user choose files or a folder in the file dialog of the system
 *
 * $SYNTAX$
 * GtFileDialog( aOptions, [@aResult] ) --> lOk
 *
 * $ARGUMENTS$
 * `aOptions`: the array `{ [cType], [cTitle], [cLocation], [aFilters],
 * [lMany] }`. Every item can be omitted or `NIL`. An empty array opens
 * the dialog to open one file.
 *
 * - `cType`: `"OPEN"` to choose existing files, `"SAVE"` to choose a name
 *   to save to, `"FOLDER"` to choose a folder. Upper or lower case does
 *   not matter. An empty or missing type means `"OPEN"`.
 * - `cTitle`: the title of the dialog.
 * - `cLocation`: the folder the dialog starts in, or a file name it
 *   proposes.
 * - `aFilters`: an array of filters, each one `{ cName, cExtensions }`,
 *   such as `{ "Sources", "prg" }`. Write the extensions without `*.` and
 *   separate several of them with semicolons. `"*"` means all files. The
 *   first filter is the active one. `"FOLDER"` ignores the filters.
 * - `lMany`: `.T.` lets the user choose more than one file. `"SAVE"`
 *   ignores it.
 *
 * `aResult`: a variable passed by reference. It gets the array
 * `{ lOk, aFiles, nFilter, cError }`.
 *
 * - `lOk`: the same value as the result of the function.
 * - `aFiles`: the full paths of the chosen files or folder, an empty
 *   array when nothing was chosen.
 * - `nFilter`: the number of the filter active when the dialog closed,
 *   0 when the driver does not report it.
 * - `cError`: a message when the dialog could not be shown, an empty
 *   string otherwise.
 *
 * $RETURNS$
 * `.T.` when the user chose at least one file or folder, `.F.` when the
 * user cancelled the dialog, when it failed or when the driver has no
 * file dialog.
 *
 * $DESCRIPTION$
 * GtFileDialog() shows the file dialog over the window and waits until
 * the user closes it. Cancel is not an error: the result is `.F.`,
 * `aFiles` is empty and `cError` is an empty string.
 *
 * - GTWVT and GTGLFW on Windows show the file dialog of the system. Only
 *   paths of the file system can be chosen. When `cLocation` is an
 *   existing folder the dialog starts in it, any other text is the
 *   proposed file name. `nFilter` gives the active filter, also after
 *   Cancel. GTWVT opens the window first when it is not open yet.
 * - GTSDL3 shows the file dialog of the system and keeps the window
 *   painted while it waits. `cLocation` is passed to the dialog as it is.
 *   `nFilter` is 0 when the system does not report the filter.
 * - GTXWC and GTGLFW on Linux start the file dialog program of the
 *   desktop. `cLocation` is the proposed folder or file name. `nFilter`
 *   is always 0. When the program is missing, `cError` says so. GTXWC
 *   asks before it overwrites a file chosen with `"SAVE"`, checks that
 *   each chosen file or folder exists and refuses a second dialog while
 *   one is open. On other systems GTGLFW returns `.F.` with an error
 *   message.
 * - GTANSI has no window. It shows nothing, returns `.F.` and puts `NIL`
 *   into `aResult`.
 *
 * $NOTES$
 * The drivers check the options in different ways. GTGLFW and GTXWC
 * report in `cError`, without a dialog, an unknown `cType` or more than
 * five items in `aOptions`. GTWVT and GTSDL3 open the dialog to open a
 * file for an unknown `cType`. GTXWC also reports a title or location
 * that is not a string, more than 64 filters, a filter that is not two
 * non-empty strings, a filter name with `|`, an extension with other
 * characters than letters, digits, `-`, `_` and `.`, and `lMany` that is
 * not a logical value.
 *
 * GtFileDialog() needs a screen driver. Without one it raises error 1901.
 * `aOptions` that is missing or not an array raises argument error 1102,
 * also without a screen driver.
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
 * GtMsgBox(), GtOpenUrl(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aFilters := { { "Sources", "prg" }, { "All files", "*" } }
   LOCAL aResult := NIL
   LOCAL lOk

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtFileDialog() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtFileDialog( NIL ) } ), 1102 )
   s_Check( 'Text: error 1102                ', s_ErrorCode( {|| GtFileDialog( "OPEN" ) } ), 1102 )

   // The next call opens the file dialog: the user must choose a file or click Cancel to go on
   lOk := GtFileDialog( { "OPEN", "Choose a source file", NIL, aFilters, .F. }, @aResult )

   s_Check( 'Result is logical               ', ValType( lOk ), "L" )
   s_Check( 'aResult is an array             ', ValType( aResult ), "A" )

   IF ValType( aResult ) == "A"
      s_Check( 'aResult has 4 items             ', Len( aResult ), 4 )
      s_Check( 'lOk is aResult[ 1 ]             ', aResult[ 1 ], lOk )
      s_Check( 'One file at most                ', Len( aResult[ 2 ] ) <= 1, .T. )
      QOut( "Filter:", aResult[ 3 ], "Error:", aResult[ 4 ] )
      AEval( aResult[ 2 ], {| cFile | QOut( "File:", cFile ) } )
   ENDIF

   // wait for a key before the window closes
   Inkey( 0 )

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
