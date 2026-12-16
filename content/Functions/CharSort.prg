/*
 * $DOC$
 * $NAME$
 * CharSort()
 *
 * $ONELINER$
 * Sort characters or character sequences within a string
 *
 * $SYNTAX$
 * CharSort( cString, [nSeqLen], [nCompareLen], [nSkipChars], [nSkipSeq], [nSortLen], [lDescending] ) --> cResult
 *
 * $ARGUMENTS$
 * `cString`: the string to sort. Given with `@`, it also gets the result.
 *
 * `nSeqLen`: the length of one part, 1 by default.
 *
 * `nCompareLen`: how many characters of a part are compared. By default the
 * whole part.
 *
 * `nSkipChars`: how many characters at the beginning of the string stay as
 * they are, 0 by default.
 *
 * `nSkipSeq`: how many characters at the beginning of each part are not
 * compared, 0 by default.
 *
 * `nSortLen`: how many characters of the string are sorted. By default all
 * after `nSkipChars`.
 *
 * `lDescending`: `.T.` sorts downwards. The default is `.F.`.
 *
 * $RETURNS$
 * The sorted string. An empty string when the lengths do not fit together.
 *
 * $DESCRIPTION$
 * With one argument CharSort() puts the characters in the order of their
 * codes. With `nSeqLen` the string is a list of parts of the same length and
 * the parts change places as a whole.
 *
 * `CharSort( "b1a4a3a2a1", 2, 1 )` has parts of two characters and compares
 * only the letter. With `nSkipSeq` 1 it compares only the digit.
 *
 * $NOTES$
 * The lengths count characters, not bytes. A rest shorter than one part
 * stays at the end.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharSort( "qwert" )                    OK
 * CharSort( "qwert", 2 )                 OK
 * CharSort( "b1a4a3a2a1", 2, 1 )         OK
 * CharSort( "XXXqwert", 1, 1, 3 )        OK
 * CharSort( "b1a4a3a2a1", 2, 1, 0, 1 )   OK
 * CharSort( "384172852", 1, 1, 0, 0, 4 ) OK
 * CharSort( "qwert", , , , , , .T. )     OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * ASort(), CharSList()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharSort( "qwert" )                    ', CharSort( "qwert" ), "eqrtw" )
   Check( 'CharSort( "qwert", 2 )                 ', CharSort( "qwert", 2 ), "erqwt" )
   Check( 'CharSort( "b1a4a3a2a1", 2, 1 )         ', CharSort( "b1a4a3a2a1", 2, 1 ), "a4a3a2a1b1" )
   Check( 'CharSort( "XXXqwert", 1, 1, 3 )        ', CharSort( "XXXqwert", 1, 1, 3 ), "XXXeqrtw" )
   Check( 'CharSort( "b1a4a3a2a1", 2, 1, 0, 1 )   ', CharSort( "b1a4a3a2a1", 2, 1, 0, 1 ), "b1a1a2a3a4" )
   Check( 'CharSort( "384172852", 1, 1, 0, 0, 4 ) ', CharSort( "384172852", 1, 1, 0, 0, 4 ), "134872852" )
   Check( 'CharSort( "qwert", , , , , , .T. )     ', CharSort( "qwert", , , , , , .T. ), "wtrqe" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
