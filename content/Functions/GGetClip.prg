/*
 * $DOC$
 * $NAME$
 * GGetClip()
 *
 * $ONELINER$
 * Return the rectangle that limits drawing in pixels
 *
 * $SYNTAX$
 * GGetClip() --> aClip
 *
 * $ARGUMENTS$
 * None. Arguments given to it are not looked at.
 *
 * $RETURNS$
 * A new array of four numbers, `{ nTop, nLeft, nBottom, nRight }`, in
 * pixels, in the order of the arguments of GSetClip(). The top is never
 * larger than the bottom and the left never larger than the right.
 *
 * Four zeros mean that drawing is not limited.
 *
 * $DESCRIPTION$
 * GGetClip() returns the rectangle of the last GSetClip(). The numbers are
 * those that GSetClip() got, with the corners put in order. They are not
 * cut to the size of the window: a rectangle that reaches past the window
 * comes back as it was set.
 *
 * Every call returns a new array. Changing its elements does not change
 * the rectangle. Only GSetClip() does.
 *
 * What GGetClip() returns before the program calls GSetClip():
 *
 * - GTGLFW, GTSDL3 and GTWVT return the whole window,
 *   `{ 0, 0, nHeight - 1, nWidth - 1 }` in their pixels. They return it
 *   again after they made a new drawing surface, for example for a new
 *   number of rows or columns.
 * - GTXWC returns `{ 0, 0, 0, 0 }`, no limit.
 * - GTANSI keeps no rectangle and always returns `{ 0, 0, 0, 0 }`.
 *
 * GTWVT counts the pixels at a display scale of 100 %.
 *
 * $NOTES$
 * The array fits GSetClip() directly. A program saves the rectangle with
 * `aOld := GGetClip()` and gives it back with
 * `GSetClip( aOld[ 1 ], aOld[ 2 ], aOld[ 3 ], aOld[ 4 ] )`.
 *
 * GGetClip() needs a screen driver. Without one it raises error 1901.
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
 * GSetClip(), GWriteAt(), MSetClip(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL aOld := GGetClip()
   LOCAL lGraphic := GtIsGraphic()
   LOCAL aClip, nIndex, lNumbers

   s_Check( 'GGetClip() gives an array            ', ValType( aOld ), "A" )
   s_Check( 'The array has 4 elements             ', Len( aOld ), 4 )

   lNumbers := .T.
   FOR nIndex := 1 TO Len( aOld )
      IF !( ValType( aOld[ nIndex ] ) == "N" )
         lNumbers := .F.
      ENDIF
   NEXT
   s_Check( 'All elements are numbers             ', lNumbers, .T. )
   s_Check( 'Top and left come first              ', aOld[ 1 ] <= aOld[ 3 ] .AND. aOld[ 2 ] <= aOld[ 4 ], .T. )

   IF lGraphic
      GSetClip( 5, 6, 70, 80 )
      s_Check( 'The rectangle of GSetClip()          ', s_Text( GGetClip() ), "5,6,70,80" )

      GSetClip( 70, 80, 5, 6 )
      s_Check( 'The corners put in order             ', s_Text( GGetClip() ), "5,6,70,80" )

      GSetClip( -10, -20, 100000, 100000 )
      s_Check( 'Not cut to the window                ', s_Text( GGetClip() ), "-10,-20,100000,100000" )

      // a change of the array does not change the rectangle
      aClip := GGetClip()
      aClip[ 1 ] := 33
      aClip := GGetClip()
      s_Check( 'The array is a copy                  ', aClip[ 1 ], -10 )
   ELSE
      // a text driver keeps no rectangle
      GSetClip( 5, 6, 70, 80 )
      s_Check( 'A text driver gives zeros            ', s_Text( GGetClip() ), "0,0,0,0" )
   ENDIF

   GSetClip( 0, 0, 0, 0 )
   s_Check( 'No limit: four zeros                 ', s_Text( GGetClip() ), "0,0,0,0" )

   s_Check( 'Arguments are not looked at          ', s_ErrorCode( {|| GGetClip( "x", .T. ) } ), 0 )

   // the rectangle from the start of the program
   GSetClip( aOld[ 1 ], aOld[ 2 ], aOld[ 3 ], aOld[ 4 ] )
   s_Check( 'The old rectangle is back            ', s_Text( GGetClip() ), s_Text( aOld ) )

   QOut( "" )
   QOut( "The rectangle at the start: " + s_Text( aOld ) )
   QOut( "Any key or 10 seconds ends the program" )
   Inkey( 10 )

RETURN

STATIC FUNCTION s_Text( aClip )

   LOCAL cText := ""
   LOCAL nIndex

   FOR nIndex := 1 TO Len( aClip )
      cText := cText + IIF( nIndex > 1, ",", "" ) + LTrim( Str( aClip[ nIndex ] ) )
   NEXT

RETURN cText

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
