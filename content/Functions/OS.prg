/*
 * $DOC$
 * $NAME$
 * OS()
 *
 * $ONELINER$
 * Return the name of the operating system
 *
 * $SYNTAX$
 * OS( ) --> cOsName
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * The short name of the operating system the xDev runtime was built for.
 *
 * $DESCRIPTION$
 * OS() returns "Windows" on Windows and "Linux" on Linux. Other systems get
 * their own short name. The text has no version number.
 *
 * The name is fixed when the xDev runtime is built. OS() does not ask the
 * running system.
 *
 * $NOTES$
 * Version( VERSION_PLATFORM ) returns the same text.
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
 * Version(), OsDriveSeparator(), GetEnv(), NetName()
 *
 * $DOCEND$
 */

#include "version.ch"

PROCEDURE Main()

   s_Check( 'ValType( OS() )                       ', ValType( OS() ), "C" )
   s_Check( 'OS() is not empty                     ', Empty( OS() ), .F. )
   s_Check( 'OS() == Version( VERSION_PLATFORM )   ', OS() == Version( VERSION_PLATFORM ), .T. )

RETURN

STATIC PROCEDURE s_Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( ValType( xResult ) == ValType( xExpected ) .AND. xResult == xExpected, "OK", "ERROR" ) )

RETURN
