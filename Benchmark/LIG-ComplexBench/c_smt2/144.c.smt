(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const zero_count Int )
( declare-const zero_count! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const zero_count_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const zero_count_1 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( zero_count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( zero_count Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( zero_count_0 Int )( i_1 Int )( i_2 Int )( zero_count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = zero_count_1 0 )
		( = n n_0 )
		( = i i_2 )
		( = a a_0 )
		( = zero_count zero_count_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( zero_count Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( zero_count! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( zero_count_0 Int )( i_1 Int )( i_2 Int )( zero_count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = zero_count! zero_count )
		)
		( and
			( < i n )
			( = ( select a i ) 0 )
			( = a! ( store a i ( mod i 3 ) ) )
			( = i! ( + i 1 ) )
			( = zero_count! ( + zero_count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( = ( select a i ) 0 ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = zero_count! zero_count )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( zero_count Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( zero_count_0 Int )( i_1 Int )( i_2 Int )( zero_count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = zero_count zero_count )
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
		( pre-f n i a zero_count n_0 i_0 a_0 zero_count_0 i_1 i_2 zero_count_1  )
		( inv-f n i a zero_count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a zero_count )
			( trans-f n i a zero_count n! i! a! zero_count! n_0 i_0 a_0 zero_count_0 i_1 i_2 zero_count_1 )
		)
		( inv-f n! i! a! zero_count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a zero_count  )
		( post-f n i a zero_count n_0 i_0 a_0 zero_count_0 i_1 i_2 zero_count_1 )
	)
))