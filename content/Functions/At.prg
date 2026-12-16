/*
 * $DOC$
 * $NAME$
 * At()
 *
 * $ONELINER$
 * Return the position of a substring within a character string
 *
 * $SYNTAX$
 * At( cSearch, cTarget, [nStart], [nEnd] ) --> nPosition
 *
 * $ARGUMENTS$
 * `cSearch`: the text to find.
 *
 * `cTarget`: the string to search.
 *
 * `nStart`: the first position to search, 1 by default.
 *
 * `nEnd`: the last position to search. By default the end of the string.
 *
 * $RETURNS$
 * The position of the first occurrence, counted from the beginning of the
 * string. 0 when the text is not found.
 *
 * $DESCRIPTION$
 * At() gives the position for SubStr() and Left(). To find the next
 * occurrence, call it again with `nStart` one greater than the last result.
 *
 * RAt() searches from the end. The operator `$` only tells whether the text
 * is there.
 *
 * $NOTES$
 * Upper and lower case letters are different.
 *
 * The position counts characters, not bytes.
 *
 * `cSearch` or `cTarget` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * At( "@", cMail )                    OK
 * Left( cMail, At( "@", cMail ) - 1 ) OK
 * At( "a", cMail, 2 )                 OK
 * At( "e", cMail, 1, 5 )              OK
 * At( "#", cMail )                    OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AtNum(), NumAt(), RAt(), SubStr()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cMail := "anna@example.com"

   Check( 'At( "@", cMail )                    ', At( "@", cMail ), 5 )
   Check( 'Left( cMail, At( "@", cMail ) - 1 ) ', Left( cMail, At( "@", cMail ) - 1 ), "anna" )
   Check( 'At( "a", cMail, 2 )                 ', At( "a", cMail, 2 ), 4 )
   Check( 'At( "e", cMail, 1, 5 )              ', At( "e", cMail, 1, 5 ), 0 )
   Check( 'At( "#", cMail )                    ', At( "#", cMail ), 0 )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
