(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const diff ( Array Int Int ) )
( declare-const diff! ( Array Int Int ) )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const diff_0 ( Array Int Int ) )
( declare-const a_0 ( Array Int Int ) )
( declare-const diff_1 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const a_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( diff ( Array Int Int ) )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( diff ( Array Int Int ) )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( diff_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( diff_1 ( Array Int Int ) )( i_1 Int )( a_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = diff_1 ( store diff_0 0 1 ) )
		( = i_1 1 )
		( = a_1 ( store a_0 0 ( select diff_1 0 ) ) )
		( = i_2 1 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = diff diff_1 )
		( = a a_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( diff ( Array Int Int ) )( a ( Array Int Int ) )( n! Int )( i! Int )( diff! ( Array Int Int ) )( a! ( Array Int Int ) )( n_0 Int )( i_0 Int )( diff_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( diff_1 ( Array Int Int ) )( i_1 Int )( a_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = diff! diff )
			( = a! a )
		)
		( and
			( < i n )
			( = diff! ( store diff i 1 ) )
			( = i! ( + i 1 ) )
			( = a! ( store a i ( + ( select a ( - i 1 ) ) ( select diff i ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( diff ( Array Int Int ) )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( diff_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( diff_1 ( Array Int Int ) )( i_1 Int )( a_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = diff diff )
				( = a a )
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
		( pre-f n i diff a n_0 i_0 diff_0 a_0 diff_1 i_1 a_1 i_2 i_3  )
		( inv-f n i diff a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i diff a )
			( trans-f n i diff a n! i! diff! a! n_0 i_0 diff_0 a_0 diff_1 i_1 a_1 i_2 i_3 )
		)
		( inv-f n! i! diff! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i diff a  )
		( post-f n i diff a n_0 i_0 diff_0 a_0 diff_1 i_1 a_1 i_2 i_3 )
	)
))