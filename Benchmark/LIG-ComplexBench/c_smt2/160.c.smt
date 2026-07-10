(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const max Real )
( declare-const max! Real )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const max_0 Real )
( declare-const i_1 Int )
( declare-const max_1 Real )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( max Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_0 Real )( i_1 Int )( max_1 Real )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = max_1 ( select a_0 0 ) )
		( = i_2 1 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = max max_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max Real )( n! Int )( i! Int )( a! ( Array Int Int ) )( max! Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_0 Real )( i_1 Int )( max_1 Real )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = max! max )
		)
		( and
			( < i n )
			( > ( select a i ) max )
			( = a! ( store a i true ) )
			( = i! ( + i 1 ) )
			( = max! ( select a i ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( > ( select a i ) max ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = max! max )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_0 Real )( i_1 Int )( max_1 Real )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = max max )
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
		( pre-f n i a max n_0 i_0 a_0 max_0 i_1 max_1 i_2 i_3  )
		( inv-f n i a max )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a max )
			( trans-f n i a max n! i! a! max! n_0 i_0 a_0 max_0 i_1 max_1 i_2 i_3 )
		)
		( inv-f n! i! a! max! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a max  )
		( post-f n i a max n_0 i_0 a_0 max_0 i_1 max_1 i_2 i_3 )
	)
))