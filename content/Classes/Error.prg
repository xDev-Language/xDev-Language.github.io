/*
 * $DOC$
 * $NAME$
 * Error
 *
 * $ONELINER$
 * Information about a runtime error
 *
 * $SYNTAX$
 * ErrorNew( [cSubSystem], [nGenCode], [nSubCode], [cOperation], [cDescription], [aArgs] ) --> oError
 *
 * $ARGUMENTS$
 * `cSubSystem`: the name of the subsystem that raises the error.
 * `nGenCode`: the general error code.
 * `nSubCode`: the error code of the subsystem.
 * `cOperation`: the name of the failed function or operation.
 * `cDescription`: the text that describes the error.
 * `aArgs`: an array with the arguments of the failed function or operator.
 *
 * $RETURNS$
 * A new Error object. A variable without an argument keeps its initial value.
 *
 * $DESCRIPTION$
 * The runtime creates an Error object when an error occurs and passes it to the block of
 * ErrorBlock(). A program can also create its own Error object.
 *
 * A new object has empty texts, 0 in the numbers, .F. in the logical variables and NIL in
 * `args` and `cargo`.
 *
 * $VARIABLES$
 * | Variable | Description |
 * |---|---|
 * | `args` | Array with the arguments of the failed function or operator. |
 * | `canDefault` | .T. when the default recovery is available. |
 * | `canRetry` | .T. when the failed operation can be tried again. |
 * | `canSubstitute` | .T. when a new result can replace the failed one. |
 * | `cargo` | Any value of the program. |
 * | `description` | Text that describes the error. |
 * | `filename` | Name of the file connected with the error. |
 * | `genCode` | General error code. |
 * | `operation` | Name of the failed function or operation. |
 * | `osCode` | Error code of the operating system. |
 * | `severity` | Severity of the error. |
 * | `subCode` | Error code of the subsystem. |
 * | `subSystem` | Name of the subsystem that raised the error. |
 * | `tries` | Number of attempts of the failed operation. |
 *
 * $NOTES$
 * The variables have types. A text assigned to `genCode` or a number assigned to
 * `description` is a runtime error. `cargo` takes any value.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * MYLIB 2001: File not found (data.dbf)
 * MYLIB 2002: Disk full
 * 1102: Argument error
 *
 * $CATEGORY$
 * Classes
 *
 * $SEEALSO$
 * BEGIN SEQUENCE, ErrorBlock(), Break()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL oError
   LOCAL oCaught
   LOCAL bPrevious
   LOCAL xNumber := 1

   // a new Error object, filled one variable at a time
   oError := ErrorNew()
   oError:subSystem   := "MYLIB"
   oError:subCode     := 2001
   oError:description := "File not found"
   oError:filename    := "data.dbf"
   QOut( oError:subSystem + " " + LTrim( Str( oError:subCode ) ) + ": " + oError:description + " (" + oError:filename + ")" )

   // the arguments fill the object in one line
   oError := ErrorNew( "MYLIB", 21, 2002, "Save", "Disk full" )
   QOut( oError:subSystem + " " + LTrim( Str( oError:subCode ) ) + ": " + oError:description )

   // a runtime error arrives as an Error object
   bPrevious := ErrorBlock( {| oFailure | Break( oFailure ) } )
   BEGIN SEQUENCE
      Upper( xNumber )
   RECOVER USING oCaught
      QOut( LTrim( Str( oCaught:subCode ) ) + ": " + oCaught:description )
   ENDSEQUENCE
   ErrorBlock( bPrevious )

   RETURN
