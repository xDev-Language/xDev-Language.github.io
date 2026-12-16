/*
 * $DOC$
 * $NAME$
 * LToC()
 *
 * $ONELINER$
 * Convert a logical value to a character
 *
 * $SYNTAX$
 * LToC( [lLogic] ) --> cChar
 *
 * $ARGUMENTS$
 * `lLogic`: a logical value. The default is `.F.`.
 *
 * $RETURNS$
 * `"T"` for `.T.` and `"F"` for `.F.`.
 *
 * $DESCRIPTION$
 * LToC() writes a logical value as one letter, for example for a report or a
 * text file.
 *
 * $NOTES$
 * `lLogic` that is not a logical value raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * LToC()      OK
 * LToC( .F. ) OK
 * LToC( .T. ) OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * LToN(), XToC()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'LToC()      ', LToC(), "F" )
   Check( 'LToC( .F. ) ', LToC( .F. ), "F" )
   Check( 'LToC( .T. ) ', LToC( .T. ), "T" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
