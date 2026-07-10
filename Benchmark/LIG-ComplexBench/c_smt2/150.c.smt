(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const window_sum Int )
( declare-const window_sum! Int )

( declare-const n_0 Int )
( declare-const k_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const window_sum_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const window_sum_1 Int )

( define-fun inv-f( ( n Int )( k Int )( i Int )( a ( Array Int Int ) )( window_sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( k Int )( i Int )( a ( Array Int Int ) )( window_sum Int )( n_0 Int )( k_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( window_sum_0 Int )( i_1 Int )( i_2 Int )( window_sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( >= k_0 0 )
		( <= k_0 n_0 )
		( = i_1 0 )
		( = i_2 0 )
		( = window_sum_1 0 )
		( = n n_0 )
		( = k k_0 )
		( = i i_2 )
		( = a a_0 )
		( = window_sum window_sum_1 )
	)
)

( define-fun trans-f ( ( n Int )( k Int )( i Int )( a ( Array Int Int ) )( window_sum Int )( n! Int )( k! Int )( i! Int )( a! ( Array Int Int ) )( window_sum! Int )( n_0 Int )( k_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( window_sum_0 Int )( i_1 Int )( i_2 Int )( window_sum_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = k! k )
			( = i! i )
			( = a! a )
			( = window_sum! window_sum )
		)
		( and
			( < i k )
			( = a! ( store a i 1 ) )
			( = i! ( + i 1 ) )
			( = window_sum! ( + window_sum ( select a i ) ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = k! k )
		)
	)
)

( define-fun post-f ( ( n Int )( k Int )( i Int )( a ( Array Int Int ) )( window_sum Int )( n_0 Int )( k_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( window_sum_0 Int )( i_1 Int )( i_2 Int )( window_sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = k k )
				( = i i )
				( = a a )
				( = window_sum window_sum )
			)
		)
		( not
			( and
				( not ( < i k ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n k i a window_sum n_0 k_0 i_0 a_0 window_sum_0 i_1 i_2 window_sum_1  )
		( inv-f n k i a window_sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n k i a window_sum )
			( trans-f n k i a window_sum n! k! i! a! window_sum! n_0 k_0 i_0 a_0 window_sum_0 i_1 i_2 window_sum_1 )
		)
		( inv-f n! k! i! a! window_sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n k i a window_sum  )
		( post-f n k i a window_sum n_0 k_0 i_0 a_0 window_sum_0 i_1 i_2 window_sum_1 )
	)
))