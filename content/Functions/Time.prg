/*
 * $DOC$
 * $NAME$
 * Time()
 *
 * $ONELINER$
 * Return the system time as text
 *
 * $SYNTAX$
 * Time( ) --> cTimeString
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The current local time as text in the form "hh:mm:ss".
 *
 * $DESCRIPTION$
 * Time() reads the system clock and returns the local time. The text always
 * has 8 characters. The hours use the 24 hour clock, from "00" to "23". The
 * minutes and the seconds have two digits each. A colon separates the parts.
 *
 * $NOTES$
 * Time() has no fractions of a second. Use Seconds() for hundredths of a
 * second.
 *
 * Time() and Seconds() read the clock separately. Two calls made one after
 * the other can fall into different seconds.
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
 * Seconds(), Date(), Secs(), TString(), ElapTime()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cTime := Time()

   s_Check( 'ValType( Time() )                 ', ValType( cTime ), "C" )
   s_Check( 'Len( Time() )                     ', Len( cTime ), 8 )
   s_Check( 'SubStr( Time(), 3, 1 )            ', SubStr( cTime, 3, 1 ), ":" )
   s_Check( 'SubStr( Time(), 6, 1 )            ', SubStr( cTime, 6, 1 ), ":" )
   s_Check( 'hours from 0 to 23                ', Val( Left( cTime, 2 ) ) <= 23, .T. )
   s_Check( 'minutes from 0 to 59              ', Val( SubStr( cTime, 4, 2 ) ) <= 59, .T. )
   s_Check( 'seconds from 0 to 59              ', Val( Right( cTime, 2 ) ) <= 59, .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
