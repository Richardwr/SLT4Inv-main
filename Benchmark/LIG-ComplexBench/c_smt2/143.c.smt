(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const min Int )
( declare-const min! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const min_0 Int )
( declare-const i_1 Int )
( declare-const min_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( min Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( min Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( min_0 Int )( i_1 Int )( min_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = min_1 ( select a_0 0 ) )
		( = i_2 1 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = min min_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( min Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( min! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( min_0 Int )( i_1 Int )( min_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = min! min )
		)
		( and
			( < i n )
			( < ( select a i ) min )
			( = a! ( store a i ( - n i ) ) )
			( = i! ( + i 1 ) )
			( = min! ( select a i ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < ( select a i ) min ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = min! min )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( min Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( min_0 Int )( i_1 Int )( min_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = min min )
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
		( pre-f n i a min n_0 i_0 a_0 min_0 i_1 min_1 i_2 i_3  )
		( inv-f n i a min )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a min )
			( trans-f n i a min n! i! a! min! n_0 i_0 a_0 min_0 i_1 min_1 i_2 i_3 )
		)
		( inv-f n! i! a! min! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a min  )
		( post-f n i a min n_0 i_0 a_0 min_0 i_1 min_1 i_2 i_3 )
	)
))