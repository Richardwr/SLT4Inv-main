(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const sum_sq Int )
( declare-const sum_sq! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const sum_sq_0 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( sum_sq Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( sum_sq_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = sum_sq_0 0 )
		( = n n_0 )
		( = i i_2 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sum_sq Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( sum_sq! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( sum_sq_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = sum_sq! sum_sq )
		)
		( and
			( < i n )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = sum_sq! ( + sum_sq ( * ( * 1 ( select a i ) ) ( select a i ) ) ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sum_sq Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( sum_sq_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = sum_sq sum_sq )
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
		( pre-f n i a sum_sq n_0 i_0 a_0 i_1 i_2 sum_sq_0  )
		( inv-f n i a sum_sq )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a sum_sq )
			( trans-f n i a sum_sq n! i! a! sum_sq! n_0 i_0 a_0 i_1 i_2 sum_sq_0 )
		)
		( inv-f n! i! a! sum_sq! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a sum_sq  )
		( post-f n i a sum_sq n_0 i_0 a_0 i_1 i_2 sum_sq_0 )
	)
))