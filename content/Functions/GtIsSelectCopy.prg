/*
 * $DOC$
 * $NAME$
 * GtIsSelectCopy()
 *
 * $ONELINER$
 * Check whether the user can copy a part of the window with the mouse
 *
 * $SYNTAX$
 * GtIsSelectCopy() --> lOn
 *
 * $ARGUMENTS$
 * None.
 *
 * $RETURNS$
 * `.T.` when the copy with the mouse is on, `.F.` when it is off.
 *
 * $DESCRIPTION$
 * GtIsSelectCopy() gives the state set with GtSetSelectCopy(). While it is
 * on, the left button of the mouse marks a part of the window and copies
 * it to the clipboard. The keys depend on the driver, see
 * GtSetSelectCopy().
 *
 * $NOTES$
 * GtIsSelectCopy() needs a screen driver. Without one it raises an error.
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
 * GtSetSelectCopy(), GtGetClipboard()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   ? GtIsSelectCopy()

   GtSetSelectCopy( .T. )
   ? GtIsSelectCopy()

   GtSetSelectCopy( .F. )
   ? GtIsSelectCopy()

   Inkey( 0 )

RETURN
