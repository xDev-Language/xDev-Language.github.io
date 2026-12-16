/*
 * $DOC$
 * $NAME$
 * QOut()
 *
 * $ONELINER$
 * Display values on the console on a new line
 *
 * $SYNTAX$
 * QOut( [xValue1, ..., xValueN] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue1, ..., xValueN`: the values to display, of any type.
 *
 * $RETURNS$
 * NIL.
 *
 * $DESCRIPTION$
 * QOut() first moves to a new line and then writes the values, separated
 * by one space. Without arguments it only moves to a new line. QQOut()
 * writes the same way, but without the new line. The ? and ?? commands
 * call QOut() and QQOut().
 *
 * The values are written as follows:
 *
 * | Value | Written as |
 * |---|---|
 * | string | the text itself, without quotes |
 * | integer | all its digits, such as `42` |
 * | other number | up to 15 significant digits, such as `3.14` |
 * | date | in the SET DATE format |
 * | logical | `.T.` or `.F.` |
 * | NIL | `NIL` |
 * | array | `<ARRAY n>`, where n is the number of elements |
 * | object | the class name in angle brackets |
 * | code block | `<BLOCK>` |
 * | pointer | `<POINTER>` |
 *
 * Numbers are written without leading spaces. With SET FIXED ON they are
 * formatted as Transform() formats them.
 *
 * $NOTES$
 * With SET PRINTER ON the output goes to the printer.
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
 * QQOut(), DispOut(), Alert(), Transform()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   QOut( "xDev" )
   QOut( "a", "b", "c" )
   QOut( 42, 3.14, -7 )
   QOut( .T., .F., NIL )
   QOut( { 1, 2, 3 } )
   QOut( "Sum:", 2 + 3 )
   QOut()
   QOut( "first" )
   QQOut( " and" )
   QQOut( " second" )

RETURN
