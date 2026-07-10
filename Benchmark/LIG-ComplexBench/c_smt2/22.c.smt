(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_d ( Array Int Int ) )
( declare-const field_d! ( Array Int Int ) )
( declare-const field_i ( Array Int Int ) )
( declare-const field_i! ( Array Int Int ) )
( declare-const a Real )
( declare-const a! Real )
( declare-const r Real )
( declare-const r! Real )

( declare-const field_d_0 ( Array Int Int ) )
( declare-const field_i_0 ( Array Int Int ) )
( declare-const a_0 Real )
( declare-const r_0 Real )
( declare-const r_1 Real )

( define-fun inv-f( ( field_d ( Array Int Int ) )( field_i ( Array Int Int ) )( a Real )( r Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_d ( Array Int Int ) )( field_i ( Array Int Int ) )( a Real )( r Real )( field_d_0 ( Array Int Int ) )( field_i_0 ( Array Int Int ) )( a_0 Real )( r_0 Real )( r_1 Real ) ) Bool
	( and
		( and ( >= a_0 20.0 ) ( <= a_0 30.0 ) )
		( = r_1 true )
		( = field_d field_d_0 )
		( = field_i field_i_0 )
		( = a a_0 )
		( = r r_1 )
	)
)

( define-fun trans-f ( ( field_d ( Array Int Int ) )( field_i ( Array Int Int ) )( a Real )( r Real )( field_d! ( Array Int Int ) )( field_i! ( Array Int Int ) )( a! Real )( r! Real )( field_d_0 ( Array Int Int ) )( field_i_0 ( Array Int Int ) )( a_0 Real )( r_0 Real )( r_1 Real ) ) Bool
	( or
		( and
			( = field_d! field_d )
			( = field_i! field_i )
			( = a! a )
			( = r! r )
		)
		( and
			( = field_d! field_d )
			( = field_i! field_i )
			( = a! a )
			( = r! r )
		)
	)
)

( define-fun post-f ( ( field_d ( Array Int Int ) )( field_i ( Array Int Int ) )( a Real )( r Real )( field_d_0 ( Array Int Int ) )( field_i_0 ( Array Int Int ) )( a_0 Real )( r_0 Real )( r_1 Real ) ) Bool
	( or
		( not
			( and
				( = field_d field_d )
				( = field_i field_i )
				( = a a )
				( = r r )
			)
		)
		( not
			( and
				( not ( and ( >= r 0 ) ( <= r (/ 29999999999999999 500000000000000000) ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_d field_i a r field_d_0 field_i_0 a_0 r_0 r_1  )
		( inv-f field_d field_i a r )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_d field_i a r )
			( trans-f field_d field_i a r field_d! field_i! a! r! field_d_0 field_i_0 a_0 r_0 r_1 )
		)
		( inv-f field_d! field_i! a! r! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_d field_i a r  )
		( post-f field_d field_i a r field_d_0 field_i_0 a_0 r_0 r_1 )
	)
))