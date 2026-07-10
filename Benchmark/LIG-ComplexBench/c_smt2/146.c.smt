(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const all_even Int )
( declare-const all_even! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const all_even_0 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( all_even Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_even_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = all_even_0 1 )
		( = n n_0 )
		( = i i_2 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( all_even Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( all_even! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_even_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = all_even! all_even )
		)
		( and
			( < i n )
			( not ( = ( mod ( select a i ) 2 ) 0 ) )
			( = a! ( store a i ( * 2 i ) ) )
			( = i! ( + i 1 ) )
			( = all_even! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( not ( = ( mod ( select a i ) 2 ) 0 ) ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = all_even! all_even )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( all_even Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_even_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = all_even all_even )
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
		( pre-f n i a all_even n_0 i_0 a_0 i_1 i_2 all_even_0  )
		( inv-f n i a all_even )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a all_even )
			( trans-f n i a all_even n! i! a! all_even! n_0 i_0 a_0 i_1 i_2 all_even_0 )
		)
		( inv-f n! i! a! all_even! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a all_even  )
		( post-f n i a all_even n_0 i_0 a_0 i_1 i_2 all_even_0 )
	)
))