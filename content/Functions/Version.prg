/*
 * $DOC$
 * $NAME$
 * Version()
 *
 * $ONELINER$
 * Return xDev version information
 *
 * $SYNTAX$
 * Version( [nSelector] ) --> xVersion
 *
 * $ARGUMENTS$
 * `nSelector`: one of the VERSION constants from version.ch. When it is
 * omitted or NIL, VERSION_XDEV is used.
 *
 * $RETURNS$
 * The information chosen by `nSelector`. The type depends on the selector.
 * An unknown selector returns NIL.
 *
 * $DESCRIPTION$
 * The selectors and their results are:
 *
 * VERSION_XDEV (1): the text "xDev " followed by the version number in the
 * form "major.minor.release".
 *
 * VERSION_COMPILER (2): the name and the version of the C compiler that
 * built the xDev runtime, as text.
 *
 * VERSION_MAJOR (3), VERSION_MINOR (4), VERSION_RELEASE (5): the parts of
 * the version number, as numbers.
 *
 * VERSION_PLATFORM (6): the name of the operating system, the same text as
 * OS().
 *
 * VERSION_BITWIDTH (7): the size of a memory address in bits, as a number.
 * It is 32 or 64.
 *
 * VERSION_ENDIANNESS (8): the byte order of the processor, as a number.
 * VERSION_ENDIAN_LITTLE (1) or VERSION_ENDIAN_BIG (2).
 *
 * VERSION_BUILD_DATE_STR (9): the date when the xDev runtime was built, as
 * text such as "Nov 19 2026".
 *
 * VERSION_BUILD_TIME (10): the time when the xDev runtime was built, as text
 * such as "10:15:00".
 *
 * VERSION_URL_BASE (11): the web address of the xDev project, as text.
 *
 * $NOTES$
 * `nSelector` that is given but is neither a number nor NIL raises an
 * argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * version.ch for the VERSION constants
 *
 * $SEEALSO$
 * OS(), BuildDate(), Compiler()
 *
 * $DOCEND$
 */

#include "version.ch"

PROCEDURE Main()

   LOCAL cNumber := LTrim( Str( Version( VERSION_MAJOR ) ) ) + "." + LTrim( Str( Version( VERSION_MINOR ) ) ) + "." + LTrim( Str( Version( VERSION_RELEASE ) ) )

   s_Check( 'Version() == Version( VERSION_XDEV )      ', Version() == Version( VERSION_XDEV ), .T. )
   s_Check( 'Version( VERSION_XDEV )                   ', Version( VERSION_XDEV ), "xDev " + cNumber )
   s_Check( 'ValType( Version( VERSION_COMPILER ) )    ', ValType( Version( VERSION_COMPILER ) ), "C" )
   s_Check( 'ValType( Version( VERSION_MAJOR ) )       ', ValType( Version( VERSION_MAJOR ) ), "N" )
   s_Check( 'Version( VERSION_PLATFORM ) == OS()       ', Version( VERSION_PLATFORM ) == OS(), .T. )
   s_Check( 'Version( VERSION_BITWIDTH ) is 32 or 64   ', Version( VERSION_BITWIDTH ) == 32 .OR. Version( VERSION_BITWIDTH ) == 64, .T. )
   s_Check( 'Version( VERSION_ENDIANNESS ) is 1 or 2   ', Version( VERSION_ENDIANNESS ) == VERSION_ENDIAN_LITTLE .OR. Version( VERSION_ENDIANNESS ) == VERSION_ENDIAN_BIG, .T. )
   s_Check( 'Len( Version( VERSION_BUILD_DATE_STR ) )  ', Len( Version( VERSION_BUILD_DATE_STR ) ), 11 )
   s_Check( 'Len( Version( VERSION_BUILD_TIME ) )      ', Len( Version( VERSION_BUILD_TIME ) ), 8 )
   s_Check( 'Left( Version( VERSION_URL_BASE ), 8 )    ', Left( Version( VERSION_URL_BASE ), 8 ), "https://" )
   s_Check( 'Version( 99 )                             ', Version( 99 ), NIL )
   s_Check( 'Version( "1" ): expected error            ', s_Fails( {|| Version( "1" ) } ), .T. )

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
