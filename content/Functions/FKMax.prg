/*
 * $DOC$
 * $NAME$
 * FKMax()
 *
 * $ONELINER$
 * Return the number of function keys
 *
 * $SYNTAX$
 * FKMax() --> nFunctionKeys
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The number of function keys, always 40.
 *
 * $DESCRIPTION$
 * FKMax() returns a constant, 40. It does not ask the keyboard or the
 * screen driver how many function keys there are. FKLabel() gives a name
 * to each number from 1 to FKMax().
 *
 * $NOTES$
 * FKMax() does not need a screen driver. It ignores its arguments and
 * raises no error. s_ErrorCode() in the example shows that an argument
 * raises no error.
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
 * FKLabel(), Inkey()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'FKMax() is 40                        ', FKMax(), 40 )
   s_Check( 'FKMax() is a number                  ', ValType( FKMax() ), "N" )
   s_Check( 'FKLabel( FKMax() ) is "F40"          ', FKLabel( FKMax() ), "F40" )
   s_Check( 'FKLabel( FKMax() + 1 ) is empty      ', FKLabel( FKMax() + 1 ), "" )

   // An argument is ignored
   s_Check( 'FKMax( "x" ) is 40                   ', FKMax( "x" ), 40 )
   s_Check( 'and raises no error                  ', s_ErrorCode( {|| FKMax( "x" ) } ), 0 )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN

STATIC FUNCTION s_ErrorCode( bAction )

   LOCAL nCode := 0
   LOCAL oError
   LOCAL bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER USING oError
      nCode := oError:SubCode
   ENDSEQUENCE
   ErrorBlock( bPrevious )

RETURN nCode
