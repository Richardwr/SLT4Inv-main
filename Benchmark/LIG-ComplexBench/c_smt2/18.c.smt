(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a Real )
( declare-const a! Real )
( declare-const b Real )
( declare-const b! Real )
( declare-const c Real )
( declare-const c! Real )
( declare-const e Int )
( declare-const e! Int )

( declare-const a_0 Real )
( declare-const b_0 Real )
( declare-const c_0 Real )
( declare-const e_0 Int )
( declare-const b_1 Real )
( declare-const c_1 Real )

( define-fun inv-f( ( a Real )( b Real )( c Real )( e Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a Real )( b Real )( c Real )( e Int )( a_0 Real )( b_0 Real )( c_0 Real )( e_0 Int )( b_1 Real )( c_1 Real ) ) Bool
	( and
		( and ( >= a_0 (/ 1 10000000000) ) ( <= a_0 10000000000.0 ) )
		( = b_1 true )
		( = c_1 true )
		( = a a_0 )
		( = b b_1 )
		( = c c_1 )
		( = e e_0 )
	)
)

( define-fun trans-f ( ( a Real )( b Real )( c Real )( e Int )( a! Real )( b! Real )( c! Real )( e! Int )( a_0 Real )( b_0 Real )( c_0 Real )( e_0 Int )( b_1 Real )( c_1 Real ) ) Bool
	( or
		( and
			( = a! a )
			( = b! b )
			( = c! c )
			( = e! e )
		)
		( and
			( = a! a )
			( = b! b )
			( = c! c )
			( = e! e )
		)
	)
)

( define-fun post-f ( ( a Real )( b Real )( c Real )( e Int )( a_0 Real )( b_0 Real )( c_0 Real )( e_0 Int )( b_1 Real )( c_1 Real ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = b b )
				( = c c )
				( = e e )
			)
		)
		( not
			( and
				( not ( and ( >= c 0.0 ) ( <= c 1000000.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f a b c e a_0 b_0 c_0 e_0 b_1 c_1  )
		( inv-f a b c e )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a b c e )
			( trans-f a b c e a! b! c! e! a_0 b_0 c_0 e_0 b_1 c_1 )
		)
		( inv-f a! b! c! e! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a b c e  )
		( post-f a b c e a_0 b_0 c_0 e_0 b_1 c_1 )
	)
))