/*
 * $DOC$
 * $NAME$
 * TBColumnNew()
 *
 * $ONELINER$
 * Create a new TBColumn object
 *
 * $SYNTAX$
 * TBColumnNew( [cHeading], [bBlock] ) --> oTBColumn
 *
 * $ARGUMENTS$
 * `cHeading`: the heading of the column. `Chr( 10 )` starts a new line.
 * The default is an empty text.
 * `bBlock`: the code block that returns the value of the column for the
 * current row of the data. It gets no arguments. The default is `NIL`.
 *
 * Each argument can be omitted or `NIL`.
 *
 * $RETURNS$
 * A new TBColumn object. Its class name is `TBCOLUMN`.
 *
 * $DESCRIPTION$
 * TBColumnNew() creates the object only. It does not run `bBlock`. The
 * browse runs the block when it reads a row, after the column was added
 * with addColumn() of a TBrowse object.
 *
 * The new object starts with these values:
 *
 * | Variable | Start value |
 * |---|---|
 * | `heading` | `cHeading`, or an empty text |
 * | `block` | `bBlock`, or NIL |
 * | `footing` | an empty text |
 * | `defColor` | `{ 1, 2, 1, 1 }` |
 * | `picture`, `width`, `colSep`, `headSep`, `footSep` | NIL |
 * | `colorBlock`, `preBlock`, `postBlock`, `cargo` | NIL |
 *
 * The browse shows the value of the block this way:
 *
 * - a number, a logical value, a date and a text are formatted with
 *   Transform() and `picture`.
 * - any other value, also NIL, gives an empty cell.
 *
 * A column without a block gives empty cells and no error.
 *
 * An empty heading takes no row. The browse gives as many heading rows as
 * the heading with the most lines needs. The TBColumn entry lists all
 * variables and methods of the object.
 *
 * $NOTES$
 * An argument that is given and has the wrong type raises argument error
 * 1102: `cHeading` must be a text, `bBlock` a code block.
 *
 * TBColumnNew() does not need a screen driver. The browse that shows the
 * column needs one.
 *
 * Call configure() of the browse after a change of a column that is
 * already in it.
 *
 * The example counts the calls of the block. TBColumnNew() and
 * addColumn() do not run it, forceStable() does.
 *
 * s_ErrorCode() catches the argument error so that the example continues.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * tbrowse.ch for the TBC constants
 *
 * $SEEALSO$
 * TBColumn, TBrowseNew(), TBrowse, FieldBlock(), Transform(), DBEdit()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aData   := { 120.5, -30, 75.25 }
   LOCAL nRow    := 1
   LOCAL nCalls  := 0
   LOCAL bBlock  := {|| nCalls++, aData[ nRow ] }
   LOCAL oColumn := TBColumnNew()
   LOCAL oBrowse

   // A new object without heading and block
   s_Check( 'TBColumnNew() gives an object        ', ValType( oColumn ), "O" )
   s_Check( 'of the class TBCOLUMN                ', oColumn:ClassName(), "TBCOLUMN" )
   s_Check( 'heading is empty                     ', oColumn:heading, "" )
   s_Check( 'block is NIL                         ', oColumn:block, NIL )
   s_Check( 'footing is empty                     ', oColumn:footing, "" )
   s_Check( 'picture is NIL                       ', oColumn:picture, NIL )
   s_Check( 'width is NIL                         ', oColumn:width, NIL )
   s_Check( 'colSep is NIL                        ', oColumn:colSep, NIL )
   s_Check( 'defColor is { 1, 2, 1, 1 }           ', s_Join( oColumn:defColor ), "1 2 1 1" )

   // The arguments
   oColumn := TBColumnNew( "Amount", bBlock )
   s_Check( 'heading is "Amount"                  ', oColumn:heading, "Amount" )
   s_Check( 'block is a code block                ', ValType( oColumn:block ), "B" )
   s_Check( 'NIL heading gives an empty text      ', TBColumnNew( NIL, bBlock ):heading, "" )
   s_Check( 'the block did not run yet            ', nCalls, 0 )

   // The browse runs the block
   oBrowse := TBrowseNew( 2, 4, 6, 20 )
   oBrowse:goTopBlock    := {|| nRow := 1 }
   oBrowse:goBottomBlock := {|| nRow := Len( aData ) }
   oBrowse:skipBlock     := {| n, nOld | nOld := nRow, nRow := Max( 1, Min( Len( aData ), nRow + n ) ), nRow - nOld }
   oColumn:picture := "9,999.99"
   oBrowse:addColumn( oColumn )
   s_Check( 'addColumn() does not run it          ', nCalls, 0 )
   Scroll()
   oBrowse:forceStable()
   s_Check( 'forceStable() runs it                ', nCalls > 0, .T. )

   s_Check( 'Argument error 1102: numeric heading ', s_ErrorCode( {|| TBColumnNew( 1 ) } ), 1102 )
   s_Check( 'Argument error 1102: text block      ', s_ErrorCode( {|| TBColumnNew( "A", "B" ) } ), 1102 )

RETURN

// The numbers of an array as a text with spaces
STATIC FUNCTION s_Join( aValues )

   LOCAL cText := ""
   LOCAL nValue

   FOR EACH nValue IN aValues
      cText += IIF( Empty( cText ), "", " " ) + LTrim( Str( nValue ) )
   NEXT

RETURN cText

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
