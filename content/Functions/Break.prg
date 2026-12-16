/*
 * $DOC$
 * $NAME$
 * Break()
 *
 * $ONELINER$
 * Leave a BEGIN SEQUENCE and pass a value to RECOVER
 *
 * $SYNTAX$
 * Break( [xValue] ) --> NIL
 *
 * $ARGUMENTS$
 * `xValue`: the value for the variable of RECOVER USING. NIL when it is
 * omitted.
 *
 * $RETURNS$
 * Break() does not return. Control goes to RECOVER of the nearest
 * BEGIN SEQUENCE.
 *
 * $DESCRIPTION$
 * Break() ends the code of the nearest BEGIN SEQUENCE that is still
 * running, also when Break() is called in a function far below it. The
 * functions between them end at once. Control goes to the statement after
 * RECOVER, and RECOVER USING receives `xValue`. Without RECOVER control
 * goes to the statement after ENDSEQUENCE.
 *
 * The BREAK statement does the same. Break() is a function, so it can be
 * used where only an expression is allowed, such as in a code block. The
 * most common use is the error block ErrorBlock( {| e | Break( e ) } ),
 * which passes the Error object of a runtime error to RECOVER.
 *
 * $NOTES$
 * A Break() outside of every BEGIN SEQUENCE ends the program with the
 * message "BREAK without a matching BEGIN SEQUENCE" on the standard error
 * output.
 *
 * More than one argument raises error 3003.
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
 * BEGIN SEQUENCE, ErrorBlock(), ErrorNew(), Throw()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL xReason
   LOCAL nReached := 0

   // Break() in a function far below the sequence
   BEGIN SEQUENCE
      s_Level1()
      nReached := 1
   RECOVER USING xReason
      nReached := 2
   ENDSEQUENCE
   s_Check( 'RECOVER reached                ', nReached, 2 )
   s_Check( 'RECOVER USING value            ', xReason, "stop at level 2" )

   // Break() without a value gives NIL
   xReason := "old"
   BEGIN SEQUENCE
      Break()
   RECOVER USING xReason
   ENDSEQUENCE
   s_Check( 'Break() gives NIL              ', ValType( xReason ), "U" )

   // Break() in a code block
   xReason := NIL
   BEGIN SEQUENCE
      AEval( { 1, 2, 3 }, {| n | IIF( n == 2, Break( n * 10 ), NIL ) } )
   RECOVER USING xReason
   ENDSEQUENCE
   s_Check( 'Break() in a code block        ', xReason, 20 )

   // Without RECOVER control goes after ENDSEQUENCE
   nReached := 0
   BEGIN SEQUENCE
      Break( "x" )
      nReached := 1
   ENDSEQUENCE
   s_Check( 'No RECOVER                     ', nReached, 0 )

RETURN

STATIC PROCEDURE s_Level1()

   s_Level2()
   QOut( "This line is never reached" )

RETURN

STATIC PROCEDURE s_Level2()

   Break( "stop at level 2" )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
