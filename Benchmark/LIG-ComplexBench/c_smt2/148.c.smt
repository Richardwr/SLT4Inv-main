(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const diff ( Array Int Int ) )
( declare-const diff! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const diff_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( diff ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( diff ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( diff_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 1 )
		( = i_3 1 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = diff diff_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( diff ( Array Int Int ) )( n! Int )( i! Int )( a! ( Array Int Int ) )( diff! ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( diff_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = diff! diff )
		)
		( and
			( < i n )
			( = a! ( store a i ( * 2 i ) ) )
			( = i! ( + i 1 ) )
			( = diff! ( store diff i ( - ( select a i ) ( select a ( - i 1 ) ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( diff ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( diff_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = diff diff )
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
		( pre-f n i a diff n_0 i_0 a_0 diff_0 i_1 i_2 i_3  )
		( inv-f n i a diff )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a diff )
			( trans-f n i a diff n! i! a! diff! n_0 i_0 a_0 diff_0 i_1 i_2 i_3 )
		)
		( inv-f n! i! a! diff! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a diff  )
		( post-f n i a diff n_0 i_0 a_0 diff_0 i_1 i_2 i_3 )
	)
))