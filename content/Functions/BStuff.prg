/*
 * $DOC$
 * $NAME$
 * BStuff()
 *
 * $ONELINER$
 * Delete and insert bytes in a string
 *
 * $SYNTAX$
 * BStuff( cString, nStart, nDelete, cInsert ) --> cNewString
 *
 * $ARGUMENTS$
 * `cString`: the source string.
 * `nStart`: the byte position where the change starts, counted from 1.
 * `nDelete`: the number of bytes to delete from `nStart`.
 * `cInsert`: the bytes to insert at `nStart`.
 *
 * $RETURNS$
 * A new string. `cString` itself does not change.
 *
 * $DESCRIPTION$
 * BStuff() works as Stuff(), but it counts bytes, not characters. It
 * deletes `nDelete` bytes at `nStart` and puts `cInsert` in their place.
 * With `nDelete` 0 it only inserts, and with an empty `cInsert` it only
 * deletes.
 *
 * `nStart` 0 inserts before the first byte. `nStart` that is negative or
 * after the end of the string appends `cInsert` at the end. `nDelete` that
 * is negative or larger than the rest of the string deletes all bytes up to
 * the end.
 *
 * $NOTES$
 * BStuff() can cut a UTF-8 character in the middle. The result is then no
 * valid text. StrIsUTF8() checks this.
 *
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
 * BAsc(), BAt(), BChr(), BLeft(), BLen(), BRight(), BSubStr(), Stuff()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'BStuff( "xDev", 2, 3, "Base" )   ', BStuff( "xDev", 2, 3, "Base" ), "xBase" )
   s_Check( 'BStuff( "xDev", 2, 0, "-" )      ', BStuff( "xDev", 2, 0, "-" ), "x-Dev" )
   s_Check( 'BStuff( "xDev", 2, 1, "" )       ', BStuff( "xDev", 2, 1, "" ), "xev" )
   s_Check( 'BStuff( "xDev", 0, 0, ">" )      ', BStuff( "xDev", 0, 0, ">" ), ">xDev" )
   s_Check( 'BStuff( "xDev", 5, 0, "!" )      ', BStuff( "xDev", 5, 0, "!" ), "xDev!" )
   s_Check( 'BStuff( "xDev", -1, 0, "!" )     ', BStuff( "xDev", -1, 0, "!" ), "xDev!" )
   s_Check( 'BStuff( "xDev", 3, 10, "" )      ', BStuff( "xDev", 3, 10, "" ), "xD" )
   s_Check( 'BStuff( "xDev", 2, -1, "" )      ', BStuff( "xDev", 2, -1, "" ), "x" )
   s_Check( 'BStuff( "żaba", 1, 2, "z" )      ', BStuff( "żaba", 1, 2, "z" ), "zaba" )
   s_Check( 'BStuff( "x", 1, 1 ): expected error', s_Fails( {|| BStuff( "x", 1, 1 ) } ), .T. )
   s_Check( 'BStuff( 1, 1, 1, "" ): expected error', s_Fails( {|| BStuff( 1, 1, 1, "" ) } ), .T. )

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
