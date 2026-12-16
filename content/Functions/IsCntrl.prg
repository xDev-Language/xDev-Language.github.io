/*
 * $DOC$
 * $NAME$
 * IsCntrl()
 *
 * $ONELINER$
 * Check if the first character of a string is a control character
 *
 * $SYNTAX$
 * IsCntrl( cString ) --> lIsCtrlChar
 *
 * $ARGUMENTS$
 * `cString`: the string to check.
 *
 * $RETURNS$
 * `.T.` when the first character is a control character, `.F.` when it is
 * not.
 *
 * $DESCRIPTION$
 * Control characters have the codes 1 to 31 and 127. They are for example
 * the tab, the line end and Esc. They control the output and have no sign of
 * their own.
 *
 * $NOTES$
 * `Chr( 0 )` gives `.F.`.
 *
 * Only the first character counts. An empty string gives `.F.`.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * IsCntrl( Chr( 9 ) )   OK
 * IsCntrl( Chr( 13 ) )  OK
 * IsCntrl( Chr( 127 ) ) OK
 * IsCntrl( "ABC" )      OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * IsPrint(), IsSpace(), RangeRem()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   Check( 'IsCntrl( Chr( 9 ) )   ', IsCntrl( Chr( 9 ) ), .T. )
   Check( 'IsCntrl( Chr( 13 ) )  ', IsCntrl( Chr( 13 ) ), .T. )
   Check( 'IsCntrl( Chr( 127 ) ) ', IsCntrl( Chr( 127 ) ), .T. )
   Check( 'IsCntrl( "ABC" )      ', IsCntrl( "ABC" ), .F. )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
