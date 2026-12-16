/*
 * $DOC$
 * $NAME$
 * Asc()
 *
 * $ONELINER$
 * Convert a character to its ASCII value
 *
 * $SYNTAX$
 * Asc( cExp ) --> nCode
 *
 * $ARGUMENTS$
 * `cExp`: the string to read.
 *
 * $RETURNS$
 * The Unicode code of the first character. 0 for an empty string.
 *
 * $DESCRIPTION$
 * Asc() turns a character into its number and Chr() turns the number back
 * into the character. The codes 0 to 127 are the same as in ASCII: `"A"` is
 * 65, a space is 32.
 *
 * $NOTES$
 * A byte that is not correct UTF-8 gives 65533. To read bytes use BAsc().
 *
 * `cExp` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Asc( "A" )             OK
 * Asc( "xDev" )          OK
 * Chr( Asc( "A" ) + 1 )  OK
 * Asc( "ż" )             OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AscPos(), BAsc(), Chr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'Asc( "A" )             ', Asc( "A" ), 65 )
   Check( 'Asc( "xDev" )          ', Asc( "xDev" ), 120 )
   Check( 'Chr( Asc( "A" ) + 1 )  ', Chr( Asc( "A" ) + 1 ), "B" )
   Check( 'Asc( "ż" )             ', Asc( "ż" ), 380 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
