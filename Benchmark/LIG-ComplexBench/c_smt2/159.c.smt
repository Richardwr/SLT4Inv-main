(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const sum Real )
( declare-const sum! Real )
( declare-const avg Real )
( declare-const avg! Real )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const sum_0 Real )
( declare-const avg_0 Real )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const sum_1 Real )
( declare-const avg_1 Real )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( sum Real )( avg Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sum Real )( avg Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( sum_0 Real )( avg_0 Real )( i_1 Int )( i_2 Int )( sum_1 Real )( avg_1 Real ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = sum_1 0.0 )
		( = avg_1 ( / sum_1 n_0 ) )
		( = n n_0 )
		( = i i_2 )
		( = a a_0 )
		( = sum sum_1 )
		( = avg avg_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sum Real )( avg Real )( n! Int )( i! Int )( a! ( Array Int Int ) )( sum! Real )( avg! Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( sum_0 Real )( avg_0 Real )( i_1 Int )( i_2 Int )( sum_1 Real )( avg_1 Real ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = sum! sum )
			( = avg! avg )
		)
		( and
			( < i n )
			( = a! ( store a i 1.0 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select a i ) ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = avg! avg )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sum Real )( avg Real )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( sum_0 Real )( avg_0 Real )( i_1 Int )( i_2 Int )( sum_1 Real )( avg_1 Real ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = sum sum )
				( = avg avg )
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
		( pre-f n i a sum avg n_0 i_0 a_0 sum_0 avg_0 i_1 i_2 sum_1 avg_1  )
		( inv-f n i a sum avg )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a sum avg )
			( trans-f n i a sum avg n! i! a! sum! avg! n_0 i_0 a_0 sum_0 avg_0 i_1 i_2 sum_1 avg_1 )
		)
		( inv-f n! i! a! sum! avg! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a sum avg  )
		( post-f n i a sum avg n_0 i_0 a_0 sum_0 avg_0 i_1 i_2 sum_1 avg_1 )
	)
))