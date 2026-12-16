/*
 * $DOC$
 * $NAME$
 * GtPlaySound()
 *
 * $ONELINER$
 * Play a sound file in the background
 *
 * $SYNTAX$
 * GtPlaySound( cFile ) --> lStarted
 *
 * $ARGUMENTS$
 * `cFile`: the name of a WAV file, with a path or relative to the current
 * folder.
 *
 * $RETURNS$
 * `.T.` when the sound started, `.F.` when the file could not be played or
 * the driver cannot play sounds.
 *
 * $DESCRIPTION$
 * GtPlaySound() starts the sound and returns at once. The program goes on
 * while the sound plays. There is no function to wait for the end of the
 * sound or to stop it.
 *
 * - GTWVT and GTGLFW on Windows give the file to the sound service of the
 *   system, which plays it in the background. A missing file gives `.F.`
 *   and no default sound.
 * - GTSDL3 reads the whole WAV file and plays it on the default audio
 *   output. A new sound stops the one that still plays. A file that is
 *   missing or not a WAV file, or audio that cannot start, gives `.F.`.
 * - GTXWC checks that the file exists and starts with the header of a WAV
 *   file, then starts the sound player program of the desktop. `.F.` when
 *   the check fails or no player is found.
 * - GTGLFW on Linux starts the player program named in the environment
 *   variable `XDEV_SOUND_PLAYER`, otherwise the sound player program of
 *   the desktop. It does not check the file: the result is `.T.` when a
 *   player was found and started, also for a missing file. On other
 *   systems GTGLFW returns `.F.`.
 * - GTANSI has no window. It plays nothing and returns `.F.`.
 *
 * $NOTES$
 * A file name with `Chr( 0 )` in it gives `.F.` in every driver that
 * plays sounds.
 *
 * GtPlaySound() needs a screen driver. Without one it raises error 1901.
 * `cFile` that is missing or not a string raises argument error 1102, also
 * without a screen driver.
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
 * GtOpenUrl(), GtMsgBox(), GtIsGraphic()
 *
 * $DOCEND$
 */

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   s_Check( 'No argument: error 1102         ', s_ErrorCode( {|| GtPlaySound() } ), 1102 )
   s_Check( 'NIL: error 1102                 ', s_ErrorCode( {|| GtPlaySound( NIL ) } ), 1102 )
   s_Check( 'Number: error 1102              ', s_ErrorCode( {|| GtPlaySound( 1 ) } ), 1102 )

   // a file that does not exist: nothing plays
   s_Check( 'Missing file gives .F.          ', GtPlaySound( "no-such-sound-file.wav" ), .F. )

   // wait for a key before the window closes
   Inkey( 0 )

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
