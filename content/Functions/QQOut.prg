/*
 * $DOC$
 * $NAME$
 * QQOut()
 *
 * $ONELINER$
 * Display values on the console on the current line
 *
 * $SYNTAX$
 * QQOut( [xValue1, ..., xValueN] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue1, ..., xValueN`: the values to display, of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * QQOut() writes the values where the output stopped, separated by one
 * space, and does not move to a new line. Without arguments it writes
 * nothing. The ?? command calls QQOut().
 *
 * QQOut() writes each type of value as QOut() does: a string as it is, a
 * number without leading spaces, a date in the SET DATE format, a logical
 * value as .T. or .F. and NIL as NIL. The table of QOut() lists all types.
 *
 * QOut() moves to a new line before it writes. A line is often started
 * with QOut() and continued with QQOut().
 *
 * $NOTES$
 * With SET PRINTER ON the output goes to the printer. With SET FIXED ON
 * numbers are formatted as Transform() formats them.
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
 * QOut(), DispOut(), Transform()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL n

   QOut( "Counting:" )
   FOR n := 1 TO 5
      QQOut( "", n )
   NEXT

   QOut( "Values:" )
   QQOut( " ", 42, .T., NIL )

   QOut( "Done" )
   QQOut()
   QQOut( "." )

RETURN
