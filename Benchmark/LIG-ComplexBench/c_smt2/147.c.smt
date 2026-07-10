(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const sorted Int )
( declare-const sorted! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const sorted_0 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( sorted Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( sorted_0 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = sorted_0 1 )
		( = i_2 1 )
		( = n n_0 )
		( = i i_2 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sorted Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( sorted! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( sorted_0 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = sorted! sorted )
		)
		( and
			( < i n )
			( < ( select a i ) ( select a ( - i 1 ) ) )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = sorted! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < ( select a i ) ( select a ( - i 1 ) ) ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = sorted! sorted )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( sorted Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( sorted_0 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = sorted sorted )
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
		( pre-f n i a sorted n_0 i_0 a_0 i_1 sorted_0 i_2  )
		( inv-f n i a sorted )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a sorted )
			( trans-f n i a sorted n! i! a! sorted! n_0 i_0 a_0 i_1 sorted_0 i_2 )
		)
		( inv-f n! i! a! sorted! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a sorted  )
		( post-f n i a sorted n_0 i_0 a_0 i_1 sorted_0 i_2 )
	)
))