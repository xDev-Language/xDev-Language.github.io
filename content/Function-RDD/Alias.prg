/*
 * $DOC$
 * $NAME$
 * Alias()
 *
 * $ONELINER$
 * Return a specified work area alias
 *
 * $SYNTAX$
 * Alias( [nWorkArea] ) --> cAlias
 *
 * $ARGUMENTS$
 * `nWorkArea`: the number of a work area. Without it, or with 0, the
 * current work area.
 *
 * $RETURNS$
 * The alias of the work area. An empty string when no table is open there.
 *
 * $DESCRIPTION$
 * The alias is the name of an open table. DbUseArea() gives it when it
 * opens the table. Alias() reads it back.
 *
 * Use it to remember the current table before you go to another one, and
 * to check whether a work area is in use.
 *
 * $NOTES$
 * `nWorkArea` that is not a number raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions RDD
 *
 * $HEADER$
 *
 * $SEEALSO$
 * DbUseArea(), Select(), Used()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   DbCreate( "alias_demo.dbf", { { "NAME", "C", 20, 0 } } )
   DbUseArea( .T., , "alias_demo.dbf", "Staff" )

   QOut( "Current alias: " + Alias() )
   QOut( "Alias by area: " + Alias( Select() ) )

   DbCloseArea()
   QOut( "After close: " + IIF( Used(), "OPEN", "CLOSED" ) )
   FErase( "alias_demo.dbf" )

RETURN
