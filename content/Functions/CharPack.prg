/*
 * $DOC$
 * $NAME$
 * CharPack()
 *
 * $ONELINER$
 * Compress a string
 *
 * $SYNTAX$
 * CharPack( cString ) --> cCompressed
 *
 * $ARGUMENTS$
 * `cString`: the string to make shorter. It can hold any bytes.
 *
 * $RETURNS$
 * The packed string.
 *
 * $DESCRIPTION$
 * CharPack() writes a run of the same byte as a count and one byte. It is
 * good for text with many spaces or lines, and for saved screens. CharUnpack()
 * gives the string back.
 *
 * $NOTES$
 * A string without runs becomes a few bytes longer. Ordinary sentences do
 * not get shorter.
 *
 * The result is a string of bytes and not text for the screen. Only
 * CharUnpack() can read it.
 *
 * `cString` that is not a string raises an argument error.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 * CharUnpack( CharPack( "AAAAAAAAAAAA" ) ) OK
 * Len( CharPack( cLine ) ) < Len( cLine )  OK
 * CharUnpack( CharPack( cLine ) )          OK
 * CharUnpack( CharPack( cData ) )          OK
 * CharUnpack( CharPack( "" ) )             OK
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 *
 * $SEEALSO$
 * CharUnpack()
 *
 * $DOCEND$
 */

PROCEDURE Main()

   LOCAL cLine := Replicate( "-", 100 )
   LOCAL cData := "AAAAAAAAAAAA" + Chr( 0 ) + "xDev" + Replicate( BChr( 255 ), 300 )

   Check( 'CharUnpack( CharPack( "AAAAAAAAAAAA" ) ) ', CharUnpack( CharPack( "AAAAAAAAAAAA" ) ), "AAAAAAAAAAAA" )
   Check( 'Len( CharPack( cLine ) ) < Len( cLine )  ', Len( CharPack( cLine ) ) < Len( cLine ), .T. )
   Check( 'CharUnpack( CharPack( cLine ) )          ', CharUnpack( CharPack( cLine ) ), cLine )
   Check( 'CharUnpack( CharPack( cData ) )          ', CharUnpack( CharPack( cData ) ), cData )
   Check( 'CharUnpack( CharPack( "" ) )             ', CharUnpack( CharPack( "" ) ), "" )

RETURN

STATIC PROCEDURE Check( cTitle, xResult, xExpected )

   QOut( cTitle + IIF( xResult == xExpected, "OK", "ERROR" ) )

RETURN
