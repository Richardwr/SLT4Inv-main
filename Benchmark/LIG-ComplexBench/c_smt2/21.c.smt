(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const X Real )
( declare-const X! Real )
( declare-const P Real )
( declare-const P! Real )
( declare-const INIT1 Int )
( declare-const INIT1! Int )
( declare-const INIT2 Int )
( declare-const INIT2! Int )

( declare-const X_0 Real )
( declare-const P_0 Real )
( declare-const X_1 Real )
( declare-const INIT1_0 Int )
( declare-const INIT2_0 Int )

( define-fun inv-f( ( X Real )( P Real )( INIT1 Int )( INIT2 Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( X Real )( P Real )( X_0 Real )( P_0 Real )( X_1 Real )( INIT1_0 Int )( INIT2_0 Int ) ) Bool
	( and
		( = X_1 0 )
		( = INIT1_0 TRUE )
		( = INIT2_0 TRUE )
		( = X X_1 )
		( = P P_0 )
	)
)

( define-fun trans-f ( ( X Real )( P Real )( INIT1 Int )( INIT2 Int )( X! Real )( P! Real )( INIT1! Int )( INIT2! Int )( X_0 Real )( P_0 Real )( X_1 Real )( INIT1_0 Int )( INIT2_0 Int ) ) Bool
	( or
		( and
			( = X! X )
			( = P! P )
			( = INIT1! INIT1 )
			( = INIT2! INIT2 )
		)
		( and
			1
			( and ( >= X ( - 800.0 ) ) ( <= X 800.0 ) )
			( = X! ( + ( * (/ 48999999999999999 50000000000000000) X ) 85.0 ) )
			( = X! ( + X 100.0 ) )
			( = INIT1! FALSE )
			( = X! ( - X 50.0 ) )
			( = INIT2! FALSE )
			( = P! P )
		)
		( and
			1
			( not ( and ( >= X ( - 800.0 ) ) ( <= X 800.0 ) ) )
			( = X! X )
			( = P! P )
			( = INIT1! INIT1 )
			( = INIT2! INIT2 )
		)
	)
)

( define-fun post-f ( ( X Real )( P Real )( INIT1 Int )( INIT2 Int )( X_0 Real )( P_0 Real )( X_1 Real )( INIT1_0 Int )( INIT2_0 Int ) ) Bool
	( or
		( not
			( and
				( = X X )
				( = P P )
				( = INIT1 INIT1 )
				( = INIT2 INIT2 )
			)
		)
		( not
			( and
				( not 1 )
				( not ( and ( >= X ( - 1155.0 ) ) ( <= X 4251.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f X P INIT1 INIT2 X_0 P_0 X_1 INIT1_0 INIT2_0  )
		( inv-f X P INIT1 INIT2 )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f X P INIT1 INIT2 )
			( trans-f X P INIT1 INIT2 X! P! INIT1! INIT2! X_0 P_0 X_1 INIT1_0 INIT2_0 )
		)
		( inv-f X! P! INIT1! INIT2! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f X P INIT1 INIT2  )
		( post-f X P INIT1 INIT2 X_0 P_0 X_1 INIT1_0 INIT2_0 )
	)
))