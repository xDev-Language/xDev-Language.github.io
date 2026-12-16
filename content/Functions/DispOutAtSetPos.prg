/*
 * $DOC$
 * $NAME$
 * DispOutAtSetPos()
 *
 * $ONELINER$
 * Return and optionally change whether DispOutAt() moves the cursor
 *
 * $SYNTAX$
 * DispOutAtSetPos( [lNewSetting] ) --> lOldSetting
 *
 * $ARGUMENTS$
 * `lNewSetting`: `.T.`: DispOutAt() leaves the cursor after the value it
 * displayed. `.F.`: DispOutAt() leaves the cursor where it was. Without
 * it the setting stays.
 *
 * $RETURNS$
 * The setting from before the call.
 *
 * $DESCRIPTION$
 * The setting is for every DispOutAt() and DispOutAtExt() called without
 * `lSetPos`. A call with `lSetPos` follows its own argument.
 *
 * With `.F.` a program can write a clock or a status line anywhere on the
 * screen and the cursor of the field being edited stays in its place.
 *
 * $NOTES$
 * The setting is `.T.` when the program starts.
 *
 * DispOutAtSetPos() needs a screen driver. Without one it raises an
 * error. `lNewSetting` that is not a logical value raises an argument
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
 * DispOutAt(), DispOutAtExt()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   LOCAL lOld

   Scroll()

   SetPos( 10, 0 )
   DispOutAt( 2, 10, "The cursor moves" )
   DispOutAt( 3, 10, Row() )

   lOld := DispOutAtSetPos( .F. )

   SetPos( 10, 0 )
   DispOutAt( 5, 10, "The cursor stays" )
   DispOutAt( 6, 10, Row() )

   DispOutAtSetPos( lOld )
   Inkey( 0 )

RETURN
