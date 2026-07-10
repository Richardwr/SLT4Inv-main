(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( n Int )( i Int )( j Int )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( j Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( = i_1 0 )
		( = i_2 0 )
		( = n n_0 )
		( = i i_2 )
		( = j j_0 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( j Int )( a ( Array Int Int ) )( n! Int )( i! Int )( j! Int )( a! ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = j! j )
			( = a! a )
		)
		( and
			( < i n )
			( = i j )
			( = j! 0 )
			( = None! ( store None j 1 ) )
			( = None! ( store None j 0 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = a! a )
		)
		( and
			( < i n )
			( not ( = i j ) )
			( = n! n )
			( = i! i )
			( = j! j )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( j Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = j j )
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
		( pre-f n i j a n_0 i_0 j_0 a_0 i_1 i_2  )
		( inv-f n i j a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i j a )
			( trans-f n i j a n! i! j! a! n_0 i_0 j_0 a_0 i_1 i_2 )
		)
		( inv-f n! i! j! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i j a  )
		( post-f n i j a n_0 i_0 j_0 a_0 i_1 i_2 )
	)
))