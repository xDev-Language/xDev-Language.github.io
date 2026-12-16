/*
 * $DOC$
 * $NAME$
 * CharSList()
 *
 * $ONELINER$
 * Remove duplicate characters from a string and sort the result
 *
 * $SYNTAX$
 * CharSList( cString ) --> cSortedList
 *
 * $ARGUMENTS$
 * `cString`: the string to read.
 *
 * $RETURNS$
 * Each character of the string once, sorted by its code.
 *
 * $DESCRIPTION$
 * Two strings made of the same characters give the same result, whatever
 * their order. CharList() keeps the order of the string.
 *
 * $NOTES$
 * The codes put digits before upper case letters and those before lower case
 * letters. Letters with accents come after all of them.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharSList( "mississippi" ) OK
 * CharSList( "2026-11-02" )  OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharList(), CharSort()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'CharSList( "mississippi" ) ', CharSList( "mississippi" ), "imps" )
   Check( 'CharSList( "2026-11-02" )  ', CharSList( "2026-11-02" ), "-0126" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
