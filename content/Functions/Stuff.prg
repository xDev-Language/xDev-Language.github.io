/*
 * $DOC$
 * $NAME$
 * Stuff()
 *
 * $ONELINER$
 * Delete and insert characters in a string
 *
 * $SYNTAX$
 * Stuff( cString, nStart, nDelete, cInsert ) --> cNewString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nStart`: the character position where the change starts, counted
 * from 1.
 * `nDelete`: the number of characters to delete from `nStart`.
 * `cInsert`: the text to insert at `nStart`.
 *
 * $RETURNS$
 * A new string. `cString` itself does not change.
 *
 * $DESCRIPTION$
 * Stuff() deletes `nDelete` characters at `nStart` and puts `cInsert` in
 * their place. With `nDelete` 0 it only inserts, and with an empty
 * `cInsert` it only deletes. Positions and counts are characters, not
 * bytes, so a UTF-8 character is never cut. BStuff() counts bytes.
 *
 * `nStart` 0 inserts before the first character. `nStart` that is negative
 * or after the end of the string appends `cInsert` at the end. `nDelete`
 * that is negative or larger than the rest of the string deletes all
 * characters up to the end.
 *
 * $NOTES$
 * All four arguments are required. `cString` or `cInsert` that is not a
 * string, and `nStart` or `nDelete` that is not a number raise an argument
 * error.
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
 * Left(), Right(), SubStr(), Len(), BStuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'Stuff( "xDev", 2, 3, "Base" )      ', Stuff( "xDev", 2, 3, "Base" ), "xBase" )
   s_Check( 'Stuff( "żaba", 1, 1, "z" )         ', Stuff( "żaba", 1, 1, "z" ), "zaba" )
   s_Check( 'Stuff( "żaba", 2, 0, "-" )         ', Stuff( "żaba", 2, 0, "-" ), "ż-aba" )
   s_Check( 'Stuff( "żaba", 0, 0, ">" )         ', Stuff( "żaba", 0, 0, ">" ), ">żaba" )
   s_Check( 'Stuff( "żaba", 5, 0, "!" )         ', Stuff( "żaba", 5, 0, "!" ), "żaba!" )
   s_Check( 'Stuff( "żaba", -1, 0, "!" )        ', Stuff( "żaba", -1, 0, "!" ), "żaba!" )
   s_Check( 'Stuff( "żaba", 2, -1, "" )         ', Stuff( "żaba", 2, -1, "" ), "ż" )
   s_Check( 'Stuff( "x", 1, 1 ): expected error ', s_Fails( {|| Stuff( "x", 1, 1 ) } ), .T. )
   s_Check( 'Stuff( 1, 1, 1, "" ): expected error', s_Fails( {|| Stuff( 1, 1, 1, "" ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
