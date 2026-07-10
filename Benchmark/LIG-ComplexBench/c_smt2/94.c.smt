(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const factor Real )
( declare-const factor! Real )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const factor_0 Real )
( declare-const factor_1 Real )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( factor Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( factor Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( factor_0 Real )( factor_1 Real )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = factor_1 2.0 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = factor factor_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( factor Real )( n! Int )( i! Int )( a! ( Array Int Int ) )( factor! Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( factor_0 Real )( factor_1 Real )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = factor! factor )
		)
		( and
			( < i n )
			( = a! ( store a i true ) )
			( = i! ( + i 1 ) )
			( = a! ( store a i ( * ( select a i ) factor ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = factor! factor )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( factor Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( factor_0 Real )( factor_1 Real )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = factor factor )
			)
		)
		( not
			( and
				( not ( < i n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i a factor n_0 i_0 a_0 factor_0 factor_1 i_1 i_2 i_3  )
		( inv-f n i a factor )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a factor )
			( trans-f n i a factor n! i! a! factor! n_0 i_0 a_0 factor_0 factor_1 i_1 i_2 i_3 )
		)
		( inv-f n! i! a! factor! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a factor  )
		( post-f n i a factor n_0 i_0 a_0 factor_0 factor_1 i_1 i_2 i_3 )
	)
))