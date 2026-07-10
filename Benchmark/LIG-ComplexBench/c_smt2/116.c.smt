(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const temp Int )
( declare-const temp! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const temp_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const left_1 Int )
( declare-const left_2 Int )
( declare-const right_1 Int )

( define-fun inv-f( ( n Int )( left Int )( right Int )( temp Int )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( left Int )( right Int )( temp Int )( a ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( temp_0 Int )( a_0 ( Array Int Int ) )( left_1 Int )( left_2 Int )( right_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = left_1 0 )
		( = left_2 0 )
		( = right_1 ( - n_0 1 ) )
		( = n n_0 )
		( = left left_2 )
		( = right right_1 )
		( = temp temp_0 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( left Int )( right Int )( temp Int )( a ( Array Int Int ) )( n! Int )( left! Int )( right! Int )( temp! Int )( a! ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( temp_0 Int )( a_0 ( Array Int Int ) )( left_1 Int )( left_2 Int )( right_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = left! left )
			( = right! right )
			( = temp! temp )
			( = a! a )
		)
		( and
			( < left right )
			( = a! ( store a left left ) )
			( = left! ( + left 1 ) )
			( = temp! ( select a left ) )
			( = a! ( store a left ( select a right ) ) )
			( = a! ( store a right temp ) )
			( = left! ( + left 1 ) )
			( = right! ( - right 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( left Int )( right Int )( temp Int )( a ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( temp_0 Int )( a_0 ( Array Int Int ) )( left_1 Int )( left_2 Int )( right_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = left left )
				( = right right )
				( = temp temp )
				( = a a )
			)
		)
		( not
			( and
				( not ( < left right ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n left right temp a n_0 left_0 right_0 temp_0 a_0 left_1 left_2 right_1  )
		( inv-f n left right temp a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n left right temp a )
			( trans-f n left right temp a n! left! right! temp! a! n_0 left_0 right_0 temp_0 a_0 left_1 left_2 right_1 )
		)
		( inv-f n! left! right! temp! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n left right temp a  )
		( post-f n left right temp a n_0 left_0 right_0 temp_0 a_0 left_1 left_2 right_1 )
	)
))