/*
 * $DOC$
 * $NAME$
 * IsSpace()
 *
 * $ONELINER$
 * Check if the first character of a string is a white-space character
 *
 * $SYNTAX$
 * IsSpace( cString ) --> lIsWhiteSpaceChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is white space, `.F.` when it is not.
 *
 * $DESCRIPTION$
 * White space is the space and the codes 9 to 13, which are the tab, the
 * line end and the new page. IsSpace() helps to pass over them when a
 * program reads a text.
 *
 * $NOTES$
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * Len( aSpace )           OK
 * IsSpace( Chr( 10 ) )    OK
 * IsSpace( "x" )          OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * AllTrim(), IsCntrl(), IsPunct()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL aSpace := {}
   LOCAL i

   FOR i := 0 TO 255
      IF IsSpace( Chr( i ) )
         AAdd( aSpace, i )
      ENDIF
   NEXT

   Check( 'Len( aSpace )           ', Len( aSpace ), 6 )
   Check( 'IsSpace( Chr( 10 ) )    ', IsSpace( Chr( 10 ) ), .T. )
   Check( 'IsSpace( "x" )          ', IsSpace( "x" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
