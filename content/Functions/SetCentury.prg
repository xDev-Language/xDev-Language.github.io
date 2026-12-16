/*
 * $DOC$
 * $NAME$
 * SetCentury()
 *
 * $ONELINER$
 * Show or hide the century digits of dates
 *
 * $SYNTAX$
 * SetCentury( [lOn | cOnOff] ) --> lPrevious
 *
 * $ARGUMENTS$
 * `lOn`: .T. shows the year of a date with four digits, .F. with two.
 * `cOnOff`: "ON" or "OFF", in uppercase or lowercase, the same as .T. or
 * .F.
 * Without an argument, or with NIL, the setting does not change.
 *
 * $RETURNS$
 * The setting before the call, .T. for four digits of the year.
 *
 * $DESCRIPTION$
 * The century setting is part of the SET DATE format. It is on when the
 * first group of Y letters in the format has four letters or more, as in
 * "dd.mm.yyyy", and off when it has fewer, as in "dd.mm.yy". The default
 * format "MM/DD/YY" has the setting off.
 *
 * SetCentury( .T. ) replaces the first group of Y letters of the format
 * with "YYYY", and SetCentury( .F. ) with "YY". The new format is written
 * in uppercase, so after SetCentury( .T. ) the format "dd.mm.yy" reads
 * "DD.MM.YYYY" from Set( _SET_DATEFORMAT ). The case of the letters does
 * not change how dates are written or read. When the setting already has
 * the value asked for, the format does not change at all.
 *
 * The other way also works: Set( _SET_DATEFORMAT, cFormat ) sets the
 * century setting from the Y letters of `cFormat`. xDev has no
 * _SET_CENTURY, so Set() cannot read or change the setting directly.
 * Saving the format with Set( _SET_DATEFORMAT ) and putting it back
 * restores the century setting too.
 *
 * What the setting changes:
 *
 * - DToC() writes the year with four digits or with its last two.
 * - CToD() reads a year of four digits or of two. A year of two digits
 *   gets its century from SET EPOCH. With the setting off, the text
 *   "15.12.2026" is read as the year "20" and the rest is ignored.
 * - TToC(), MDY(), DMY() and the date picture of Transform() follow it.
 *
 * Date values themselves always keep the full year. DToS(), Year() and
 * date arithmetic do not depend on the setting.
 *
 * The commands of std.ch call SetCentury():
 *
 * | Command | Calls |
 * |---|---|
 * | SET CENTURY ON | SetCentury( "ON" ) |
 * | SET CENTURY OFF | SetCentury( "OFF" ) |
 * | SET CENTURY ( lExpr ) | SetCentury( lExpr ) |
 *
 * The named formats of std.ch, such as SET DATE GERMAN or SET DATE
 * BRITISH, ask SetCentury() and choose the format with four or with two
 * Y letters, so they keep the setting.
 *
 * $NOTES$
 * CSetCent() changes the same setting.
 *
 * An argument that is not NIL, a logical value, "ON" or "OFF" raises an
 * argument error, code 1102.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * std.ch
 *
 * $SEEALSO$
 * CSetCent(), DToC(), CToD(), TToC(), MDY(), DMY(), Year()
 *
 * $DOCEND$
 */

#include "std.ch"

PROCEDURE Main()

   LOCAL cFormat := Set( _SET_DATEFORMAT, "dd.mm.yy" )
   LOCAL nEpoch := Set( _SET_EPOCH, 1950 )
   LOCAL dDay := SToD( "20261215" )
   LOCAL lOld

   s_Check( 'SetCentury() with dd.mm.yy               ', SetCentury(), .F. )
   s_Check( 'DToC( dDay ), century off                ', DToC( dDay ), "15.12.26" )

   lOld := SetCentury( .T. )
   s_Check( 'SetCentury( .T. ) gives the old value    ', lOld, .F. )
   s_Check( 'SetCentury() after .T.                   ', SetCentury(), .T. )
   s_Check( 'The format has four Y letters            ', Set( _SET_DATEFORMAT ), "DD.MM.YYYY" )
   s_Check( 'DToC( dDay ), century on                 ', DToC( dDay ), "15.12.2026" )
   s_Check( 'CToD( "15.12.2026" ), century on         ', CToD( "15.12.2026" ) == dDay, .T. )
   s_Check( 'SetCentury( .T. ) when it is on          ', SetCentury( .T. ), .T. )
   s_Check( 'The format does not change               ', Set( _SET_DATEFORMAT ), "DD.MM.YYYY" )

   s_Check( 'SetCentury( "OFF" )                      ', SetCentury( "OFF" ), .T. )
   s_Check( 'The format has two Y letters             ', Set( _SET_DATEFORMAT ), "DD.MM.YY" )
   s_Check( 'DToC( dDay ), century off                ', DToC( dDay ), "15.12.26" )
   s_Check( 'CToD( "15.12.26" ) with SET EPOCH 1950   ', CToD( "15.12.26" ) == dDay, .T. )
   s_Check( 'CToD( "15.12.2026" ), century off        ', DToS( CToD( "15.12.2026" ) ), "20201215" )
   s_Check( 'DToS( dDay ) does not depend on it       ', DToS( dDay ), "20261215" )

   s_Check( 'SetCentury( "on" )                       ', SetCentury( "on" ), .F. )
   s_Check( 'SetCentury( NIL ) only reads             ', SetCentury( NIL ), .T. )

   SET CENTURY OFF
   s_Check( 'SET CENTURY OFF                          ', SetCentury(), .F. )
   SET CENTURY ON
   s_Check( 'SET CENTURY ON                           ', SetCentury(), .T. )
   SET CENTURY ( .F. )
   s_Check( 'SET CENTURY ( .F. )                      ', SetCentury(), .F. )
   s_Check( 'CSetCent() reads the same setting        ', CSetCent(), .F. )

   Set( _SET_DATEFORMAT, "yyyy-mm-dd" )
   s_Check( 'A format with yyyy turns it on           ', SetCentury(), .T. )
   Set( _SET_DATEFORMAT, "mm/dd/yy" )
   s_Check( 'A format with yy turns it off            ', SetCentury(), .F. )

   SET DATE GERMAN
   s_Check( 'SET DATE GERMAN, century off             ', Set( _SET_DATEFORMAT ), "dd.mm.yy" )
   SetCentury( .T. )
   SET DATE GERMAN
   s_Check( 'SET DATE GERMAN, century on              ', Set( _SET_DATEFORMAT ), "dd.mm.yyyy" )

   s_Check( 'SetCentury( 1 ): expected error          ', s_ErrorCode( {|| SetCentury( 1 ) } ), 1102 )
   s_Check( 'SetCentury( "YES" ): expected error      ', s_ErrorCode( {|| SetCentury( "YES" ) } ), 1102 )

   // The format holds the century setting, so this restores both
   Set( _SET_DATEFORMAT, cFormat )
   Set( _SET_EPOCH, nEpoch )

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
