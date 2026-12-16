/*
 * $DOC$
 * $NAME$
 * GtSysMenuAdd()
 *
 * $ONELINER$
 * Add, change or remove an item of the system menu of the window
 *
 * $SYNTAX$
 * GtSysMenuAdd( nKey, [cCaption] ) --> lDone
 *
 * $ARGUMENTS$
 * `nKey`: the key code the item puts into the keyboard buffer when the
 * user selects it. It also identifies the item: there is one item for
 * each key code. Any key code other than 0 can be used, for example a
 * constant of inkey.ch or a number the program uses for nothing else.
 *
 * `cCaption`: the text of the item in UTF-8. A new `nKey` adds an item, an
 * `nKey` that has an item already gets the new text. Without `cCaption`,
 * or with NIL, the item of `nKey` is removed.
 *
 * $RETURNS$
 * `.T.` when the item was added, changed or removed, otherwise `.F.`.
 *
 * $DESCRIPTION$
 * The system menu is the menu of the window that opens with the icon at
 * the left of the title bar or with Alt+Space. GtSysMenuAdd() adds own
 * items to it.
 *
 * When the user selects an item, the driver puts `nKey` into the keyboard
 * buffer, as if the user pressed that key. Inkey() then returns `nKey`
 * and the program reacts to it like to any other key.
 *
 * - GTWVT adds the items at the end of the system menu, after the item of
 *   GtSetSelectCopy(). Before the window opens it keeps the items for the
 *   window to come. A new text for an open window moves the item to the
 *   end of the menu. GTWVT returns `.F.` when `nKey` is 0 and when
 *   `cCaption` is missing and `nKey` has no item.
 * - GTXWC, GTSDL3, GTGLFW and GTANSI cannot add items to the system
 *   menu. They do nothing and return `.F.`.
 *
 * $NOTES$
 * A decimal `nKey` is cut to a whole number.
 *
 * GtSysMenuAdd() needs a screen driver. Without one it raises error 1901.
 * `nKey` that is missing or not a number and `cCaption` that is not a
 * string or NIL raise argument error 1102, also without a screen driver.
 *
 * $EXAMPLES$
 *
 * $OUTPUT$
 *
 * $CATEGORY$
 * Functions
 *
 * $HEADER$
 * inkey.ch
 *
 * $SEEALSO$
 * GtSetSelectCopy(), GtSetKeyFilter(), GtIsGraphic()
 *
 * $DOCEND$
 */

#include "inkey.ch"

#if OS_LINUX
   REQUEST GTXWC
#else
   REQUEST GTWVT
#endif

PROCEDURE Main()

   // only some drivers have the items: the result only has to be logical
   LOCAL lAdded := GtSysMenuAdd( K_F12, "Help F12" )

   s_Check( 'Add an item: logical result         ', ValType( lAdded ), "L" )
   s_Check( 'New text: the same result           ', GtSysMenuAdd( K_F12, "Help (F12)" ), lAdded )
   s_Check( 'Remove the item: the same result    ', GtSysMenuAdd( K_F12 ), lAdded )

   // nothing to do: .F. in every driver
   s_Check( 'Remove it again                     ', GtSysMenuAdd( K_F12 ), .F. )
   s_Check( 'Remove with NIL                     ', GtSysMenuAdd( K_F12, NIL ), .F. )
   s_Check( 'Key code 0                          ', GtSysMenuAdd( 0, "Nothing" ), .F. )

   s_Check( 'No argument: error 1102             ', s_ErrorCode( {|| GtSysMenuAdd() } ), 1102 )
   s_Check( 'String nKey: error 1102             ', s_ErrorCode( {|| GtSysMenuAdd( "F12" ) } ), 1102 )
   s_Check( 'Number cCaption: error 1102         ', s_ErrorCode( {|| GtSysMenuAdd( K_F12, 1 ) } ), 1102 )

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
