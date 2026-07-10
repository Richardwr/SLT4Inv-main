(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const sum Int )
( declare-const sum! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const n_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const sum_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const left_1 Int )
( declare-const right_1 Int )
( declare-const sum_1 Int )

( define-fun inv-f( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( sum Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( sum Int )( i Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( sum_0 Int )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = left_1 0 )
		( = right_1 ( - n_0 1 ) )
		( = sum_1 0 )
		( = n n_0 )
		( = left left_1 )
		( = right right_1 )
		( = a a_0 )
		( = sum sum_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( sum Int )( i Int )( n! Int )( left! Int )( right! Int )( a! ( Array Int Int ) )( sum! Int )( i! Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( sum_0 Int )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( sum_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = left! left )
			( = right! right )
			( = a! a )
			( = sum! sum )
			( = i! i )
		)
		( and
			( <= left right )
			( = left right )
			( = a! ( store a i 1 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select a left ) ) )
			( = sum! ( + ( + sum ( select a left ) ) ( select a right ) ) )
			( = left! ( + left 1 ) )
			( = right! ( - right 1 ) )
			( = n! n )
		)
		( and
			( <= left right )
			( not ( = left right ) )
			( = n! n )
			( = left! left )
			( = right! right )
			( = a! a )
			( = sum! sum )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( sum Int )( i Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( sum_0 Int )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = left left )
				( = right right )
				( = a a )
				( = sum sum )
				( = i i )
			)
		)
		( not
			( and
				( not ( <= left right ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n left right a sum i n_0 left_0 right_0 a_0 sum_0 i_0 i_1 left_1 right_1 sum_1  )
		( inv-f n left right a sum i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n left right a sum i )
			( trans-f n left right a sum i n! left! right! a! sum! i! n_0 left_0 right_0 a_0 sum_0 i_0 i_1 left_1 right_1 sum_1 )
		)
		( inv-f n! left! right! a! sum! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n left right a sum i  )
		( post-f n left right a sum i n_0 left_0 right_0 a_0 sum_0 i_0 i_1 left_1 right_1 sum_1 )
	)
))