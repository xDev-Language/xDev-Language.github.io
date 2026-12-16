/*
 * $DOC$
 * $NAME$
 * TBrowseNew()
 *
 * $ONELINER$
 * Create a new TBrowse object
 *
 * $SYNTAX$
 * TBrowseNew( [nTop], [nLeft], [nBottom], [nRight] ) --> oTBrowse
 *
 * $ARGUMENTS$
 * `nTop`, `nLeft`: the top row and the left column of the browse. The
 * default is 0.
 * `nBottom`, `nRight`: the bottom row and the right column of the browse.
 * The defaults are MaxRow() and MaxCol() at the moment of the call.
 *
 * Each argument can be omitted or `NIL`. A number with decimals is cut to
 * a whole number.
 *
 * $RETURNS$
 * A new TBrowse object without columns. Its class name is `TBROWSE`.
 *
 * $DESCRIPTION$
 * TBrowseNew() creates the object only. It draws nothing and reads no
 * data. The program then sets the three code blocks that move in the data,
 * `goTopBlock`, `goBottomBlock` and `skipBlock`, and adds TBColumn objects
 * with addColumn(). forceStable() or stabilize() draw the browse.
 *
 * The new object starts with these values:
 *
 * | Variable | Start value |
 * |---|---|
 * | `nTop`, `nLeft`, `nBottom`, `nRight` | the arguments or their defaults |
 * | `colorSpec` | SetColor() at the moment of the call |
 * | `border`, `headSep`, `footSep`, `message` | an empty text |
 * | `colSep` | a space |
 * | `colCount`, `freeze` | 0 |
 * | `rowPos`, `colPos` | 1 |
 * | `autoLite` | .T. |
 * | `goTopBlock`, `goBottomBlock`, `skipBlock`, `cargo` | NIL |
 *
 * `rowCount` is the number of data rows that fit in the area. It is the
 * height of the area minus the rows of the border, the headings, the
 * footings and the separators. Without columns and without a border it is
 * `nBottom - nTop + 1`.
 *
 * The object knows the movement keys from the start. The TBrowse entry
 * lists them, with all variables and methods of the object.
 *
 * $NOTES$
 * An argument that is given and is neither a number nor `NIL` raises
 * argument error 1102. This check comes first. Then TBrowseNew() needs a
 * screen driver. Without one it raises error 1901.
 *
 * TBrowseNew() does not check the area. A bottom row above the top row
 * gives `rowCount` 0.
 *
 * The browse keeps the area it got. A later change of the screen size
 * does not change `nBottom` and `nRight`.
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
 * tbrowse.ch for the TBR constants
 *
 * $SEEALSO$
 * TBrowse, TBColumnNew(), TBColumn, DBEdit(), AChoice(), SetColor(), MaxRow(), MaxCol()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aData   := { "Anna", "Jan", "Ewa" }
   LOCAL nRow    := 1
   LOCAL oBrowse := TBrowseNew()

   // A new object with the default area
   s_Check( 'TBrowseNew() gives an object         ', ValType( oBrowse ), "O" )
   s_Check( 'of the class TBROWSE                 ', oBrowse:ClassName(), "TBROWSE" )
   s_Check( 'nTop is 0                            ', oBrowse:nTop, 0 )
   s_Check( 'nLeft is 0                           ', oBrowse:nLeft, 0 )
   s_Check( 'nBottom is MaxRow()                  ', oBrowse:nBottom, MaxRow() )
   s_Check( 'nRight is MaxCol()                   ', oBrowse:nRight, MaxCol() )

   // The start values
   s_Check( 'no columns                           ', oBrowse:colCount, 0 )
   s_Check( 'colorSpec is SetColor()              ', oBrowse:colorSpec, SetColor() )
   s_Check( 'colSep is a space                    ', oBrowse:colSep, " " )
   s_Check( 'headSep is empty                     ', oBrowse:headSep, "" )
   s_Check( 'footSep is empty                     ', oBrowse:footSep, "" )
   s_Check( 'border is empty                      ', oBrowse:border, "" )
   s_Check( 'freeze is 0                          ', oBrowse:freeze, 0 )
   s_Check( 'rowPos is 1                          ', oBrowse:rowPos, 1 )
   s_Check( 'colPos is 1                          ', oBrowse:colPos, 1 )
   s_Check( 'autoLite is .T.                      ', oBrowse:autoLite, .T. )
   s_Check( 'skipBlock is NIL                     ', oBrowse:skipBlock, NIL )
   s_Check( 'goTopBlock is NIL                    ', oBrowse:goTopBlock, NIL )

   // The arguments
   oBrowse := TBrowseNew( 2, 4, 8, 30 )
   s_Check( 'TBrowseNew( 2, 4, 8, 30 ): nTop 2    ', oBrowse:nTop, 2 )
   s_Check( 'nLeft is 4                           ', oBrowse:nLeft, 4 )
   s_Check( 'nBottom is 8                         ', oBrowse:nBottom, 8 )
   s_Check( 'nRight is 30                         ', oBrowse:nRight, 30 )
   s_Check( 'rowCount without columns is 7        ', oBrowse:rowCount, 7 )
   s_Check( 'NIL keeps the default: nRight        ', TBrowseNew( 2, 4, 8, NIL ):nRight, MaxCol() )
   s_Check( 'Decimals are cut: nTop is 2          ', TBrowseNew( 2.9, 4.5 ):nTop, 2 )
   s_Check( 'Bottom above top: rowCount is 0      ', TBrowseNew( 8, 4, 2, 30 ):rowCount, 0 )

   // A heading and a heading separator take two rows
   oBrowse:headSep       := "─"
   oBrowse:goTopBlock    := {|| nRow := 1 }
   oBrowse:goBottomBlock := {|| nRow := Len( aData ) }
   oBrowse:skipBlock     := {| n, nOld | nOld := nRow, nRow := Max( 1, Min( Len( aData ), nRow + n ) ), nRow - nOld }
   oBrowse:addColumn( TBColumnNew( "Name", {|| PadR( aData[ nRow ], 10 ) } ) )
   s_Check( 'one column                           ', oBrowse:colCount, 1 )
   s_Check( 'rowCount with heading and sep is 5   ', oBrowse:rowCount, 5 )

   s_Check( 'Argument error 1102: string top      ', s_ErrorCode( {|| TBrowseNew( "2" ) } ), 1102 )
   s_Check( 'Argument error 1102: logical right   ', s_ErrorCode( {|| TBrowseNew( 2, 4, 8, .T. ) } ), 1102 )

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
