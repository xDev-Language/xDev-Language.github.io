/*
 * $DOC$
 * $NAME$
 * SetCursor()
 *
 * $ONELINER$
 * Return the shape of the cursor and optionally change it
 *
 * $SYNTAX$
 * SetCursor( [nShape] ) --> nOldShape
 *
 * $ARGUMENTS$
 * `nShape`: the new shape of the cursor, a number from 0 to 4. The file
 * setcurs.ch names the shapes:
 *
 * - `SC_NONE` (0): no cursor.
 * - `SC_NORMAL` (1): the normal cursor.
 * - `SC_INSERT` (2): the cursor of the insert mode.
 * - `SC_SPECIAL1` (3): the first special shape.
 * - `SC_SPECIAL2` (4): the second special shape.
 *
 * Without `nShape`, or with NIL, the shape does not change.
 *
 * $RETURNS$
 * The shape the cursor had before the call, a number from 0 to 4.
 *
 * $DESCRIPTION$
 * SetCursor() reads the shape of the cursor and, with `nShape`, sets a
 * new one. The value it returns is always the shape from before the
 * call, so a program can keep it and give it back later:
 *
 * `nOld := SetCursor( SC_NONE )` hides the cursor, `SetCursor( nOld )`
 * shows it again with its old shape.
 *
 * A number outside 0 to 4 changes nothing. SetCursor() then only returns
 * the shape the cursor has.
 *
 * The cursor has the shape `SC_NORMAL` when the program starts. How each
 * shape looks on the screen depends on the screen driver.
 *
 * Set( _SET_CURSOR ) returns the same shape, and Set( _SET_CURSOR,
 * nShape ) changes it like SetCursor( nShape ). SET CURSOR ON of std.ch
 * calls SetCursor( 1 ), SET CURSOR OFF calls SetCursor( 0 ).
 *
 * The shape does not move the cursor. SetPos() moves it, Row() and Col()
 * return its position.
 *
 * $NOTES$
 * SetCursor() needs a screen driver. Without one it raises error 1901,
 * also when `nShape` is wrong.
 *
 * `nShape` that is not a number or NIL raises argument error 1102.
 * SetCursor() takes no logical value, CSetCurs() does.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * setcurs.ch
 *
 * $SEEALSO$
 * CSetCurs(), SaveCursor(), RestCursor(), SetPos(), Row(), Col()
 *
 * $DOCEND$
 */

#include "set.ch"
#include "setcurs.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL nOld := SetCursor()

   Scroll()
   SetPos( 0, 0 )

   s_Check( 'SetCursor() gives a number           ', ValType( nOld ), "N" )

   SetCursor( SC_INSERT )
   s_Check( 'The shape is SC_INSERT               ', SetCursor(), SC_INSERT )
   s_Check( 'SetCursor( SC_NONE ) gives the old   ', SetCursor( SC_NONE ), SC_INSERT )
   s_Check( 'Set( _SET_CURSOR ) reads the shape   ', Set( _SET_CURSOR ), SC_NONE )

   Set( _SET_CURSOR, SC_SPECIAL1 )
   s_Check( 'Set( _SET_CURSOR, 3 ) changes it     ', SetCursor(), SC_SPECIAL1 )

   // A number outside 0 to 4 changes nothing
   s_Check( 'SetCursor( 5 ) gives the shape       ', SetCursor( 5 ), SC_SPECIAL1 )
   s_Check( 'The shape stays after 5              ', SetCursor(), SC_SPECIAL1 )
   s_Check( 'SetCursor( -1 ) gives the shape      ', SetCursor( -1 ), SC_SPECIAL1 )
   s_Check( 'The shape stays after -1             ', SetCursor(), SC_SPECIAL1 )
   s_Check( 'SetCursor( NIL ) gives the shape     ', SetCursor( NIL ), SC_SPECIAL1 )
   s_Check( 'The shape stays after NIL            ', SetCursor(), SC_SPECIAL1 )

   s_Check( 'Logical value: error 1102            ', s_ErrorCode( {|| SetCursor( .T. ) } ), 1102 )
   s_Check( 'String: error 1102                   ', s_ErrorCode( {|| SetCursor( "1" ) } ), 1102 )
   s_Check( 'An error keeps the shape             ', SetCursor(), SC_SPECIAL1 )

   SetCursor( nOld )
   s_Check( 'Shape restored                       ', SetCursor(), nOld )

   QOut( "" )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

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
