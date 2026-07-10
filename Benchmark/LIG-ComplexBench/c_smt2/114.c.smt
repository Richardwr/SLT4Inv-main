(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const pref ( Array Int Int ) )
( declare-const pref! ( Array Int Int ) )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const pref_0 ( Array Int Int ) )
( declare-const sum_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const sum_1 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( pref ( Array Int Int ) )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( pref ( Array Int Int ) )( sum Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( pref_0 ( Array Int Int ) )( sum_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = sum_1 0 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = pref pref_0 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( pref ( Array Int Int ) )( sum Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( pref! ( Array Int Int ) )( sum! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( pref_0 ( Array Int Int ) )( sum_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = pref! pref )
			( = sum! sum )
		)
		( and
			( < i n )
			( = a! ( store a i 1 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select a i ) ) )
			( = pref! ( store pref i sum ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( pref ( Array Int Int ) )( sum Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( pref_0 ( Array Int Int ) )( sum_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = pref pref )
				( = sum sum )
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
		( pre-f n i a pref sum n_0 i_0 a_0 pref_0 sum_0 i_1 i_2 sum_1 i_3  )
		( inv-f n i a pref sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a pref sum )
			( trans-f n i a pref sum n! i! a! pref! sum! n_0 i_0 a_0 pref_0 sum_0 i_1 i_2 sum_1 i_3 )
		)
		( inv-f n! i! a! pref! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a pref sum  )
		( post-f n i a pref sum n_0 i_0 a_0 pref_0 sum_0 i_1 i_2 sum_1 i_3 )
	)
))