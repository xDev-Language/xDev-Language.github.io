/*
 * $DOC$
 * $NAME$
 * GetEnv()
 *
 * $ONELINER$
 * Return the value of an environment variable
 *
 * $SYNTAX$
 * GetEnv( cVariable, [cDefault] ) --> cValue
 *
 * $ARGUMENTS$
 * `cVariable`: the name of the environment variable.
 *
 * `cDefault`: the text to return when the variable does not exist. When it
 * is omitted, an empty string is used.
 *
 * $RETURNS$
 * The value of the variable as text. When the variable does not exist,
 * `cDefault` or an empty string.
 *
 * $DESCRIPTION$
 * GetEnv() looks up `cVariable` in the environment of the running program
 * and returns its value unchanged.
 *
 * `cDefault` is used only when the variable does not exist. A variable that
 * exists with an empty value returns an empty string, not `cDefault`.
 *
 * $NOTES$
 * `cVariable` that is missing or not a string raises an argument error.
 * `cDefault` that is given but is not a string also raises an argument
 * error.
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
 * OS(), NetName()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   s_Check( 'GetEnv( "XDEV_NO_SUCH_VAR_7Q" )          ', GetEnv( "XDEV_NO_SUCH_VAR_7Q" ), "" )
   s_Check( 'GetEnv( "XDEV_NO_SUCH_VAR_7Q", "none" )  ', GetEnv( "XDEV_NO_SUCH_VAR_7Q", "none" ), "none" )
   s_Check( 'ValType( GetEnv( "PATH" ) )              ', ValType( GetEnv( "PATH" ) ), "C" )
   s_Check( 'GetEnv( "PATH" ) is not empty            ', Empty( GetEnv( "PATH" ) ), .F. )
   s_Check( 'GetEnv( "PATH", "none" )                 ', GetEnv( "PATH", "none" ) == GetEnv( "PATH" ), .T. )
   s_Check( 'GetEnv( 1 ): expected error              ', s_Fails( {|| GetEnv( 1 ) } ), .T. )
   s_Check( 'GetEnv( "PATH", 1 ): expected error      ', s_Fails( {|| GetEnv( "PATH", 1 ) } ), .T. )

RETURN

STATIC FUNCTION s_Fails( bAction )

   LOCAL lFailed := .F.
   LOCAL bError := ErrorBlock( {| oError | Break( oError ) } )

   BEGIN SEQUENCE
      Eval( bAction )
   RECOVER
      lFailed := .T.
   ENDSEQUENCE
   ErrorBlock( bError )

RETURN lFailed

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
