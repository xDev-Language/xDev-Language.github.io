/*
 * $DOC$
 * $NAME$
 * TBColumn
 *
 * $ONELINER$
 * Column of a TBrowse object
 *
 * $SYNTAX$
 * TBColumnNew( [cHeading], [bBlock] ) --> oTBColumn
 *
 * $ARGUMENTS$
 * `cHeading`: the heading of the column. The default is an empty text.
 * `bBlock`: the code block that returns the value of the column for the current row.
 *
 * $RETURNS$
 * A new TBColumn object.
 *
 * $DESCRIPTION$
 * A TBColumn object describes one column of a browse: its value, heading, footing,
 * separators, colors and width. Add it to a browse with addColumn().
 *
 * A color is a number of a color pair in `colorSpec` of the TBrowse object, counted from
 * 1.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `block` | Code block that returns the value for the current row of the data. |
 * | `cargo` | Any value of the program. |
 * | `colorBlock` | Code block that chooses the colors of a cell. It receives the value and returns an array with the numbers of the normal and the highlighted color. |
 * | `colSep` | Column separator, or NIL for the one of the browse. |
 * | `defColor` | Array with four color numbers: cell, highlighted cell, heading, footing. The default is `{ 1, 2, 1, 1 }`. |
 * | `footing` | Footing of the column. `Chr( 10 )` starts a new line. |
 * | `footSep` | Footing separator, or NIL for the one of the browse. |
 * | `heading` | Heading of the column. `Chr( 10 )` starts a new line. |
 * | `headSep` | Heading separator, or NIL for the one of the browse. |
 * | `picture` | Picture that formats the value. |
 * | `postBlock` | Code block that checks an edited value. The program uses it, the browse does not. |
 * | `preBlock` | Code block that allows the editing. The program uses it, the browse does not. |
 * | `width` | Width of the column. NIL, the default, computes it from the heading, the footing and the value. |
 *
 * $METHODS$
 * | Method | Description |
 * |---|---|
 * | `setstyle( nStyle, [lNewSetting] ) --> self` | Stores a logical setting under a number. The browse does not use these settings. TBC_READWRITE, TBC_MOVE and TBC_SIZE are predefined, own numbers start with TBC_CUSTOM. |
 *
 * $NOTES$
 * Call configure() of the browse after changing a column that is already in it.
 *
 * A column belongs to one browse. Remove it with delColumn() before adding it to another
 * one.
 *
 * $EXAMPLES$
 *
 * $CATEGORY$
 * Classes
 *
 * $HEADER$
 * tbrowse.ch for the TBC constants
 *
 * $SEEALSO$
 * TBColumnNew(), TBrowseNew(), TBrowse, Get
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
   LOCAL oBrowse := TBrowseNew( 2, 4, 6, 20 )
   LOCAL oColumn := TBColumnNew( "Amount", {|| aData[ nRow ] } )

   oColumn:picture    := "9,999.99"
   oColumn:width      := 10
   oColumn:colorBlock := {| nValue | IIF( nValue < 0, { 3, 2 }, { 1, 2 } ) }

   oBrowse:colorSpec     := "W/N,N/W,R+/N"
   oBrowse:goTopBlock    := {|| nRow := 1 }
   oBrowse:goBottomBlock := {|| nRow := Len( aData ) }
   oBrowse:skipBlock     := {| n, nOld | nOld := nRow, nRow := Max( 1, Min( Len( aData ), nRow + n ) ), nRow - nOld }
   oBrowse:addColumn( oColumn )

   Scroll()
   oBrowse:forceStable()
   Inkey( 0 )

   RETURN
