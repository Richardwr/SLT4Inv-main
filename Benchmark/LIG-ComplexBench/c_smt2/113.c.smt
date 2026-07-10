(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const max_prefix ( Array Int Int ) )
( declare-const max_prefix! ( Array Int Int ) )
( declare-const current_max Int )
( declare-const current_max! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const max_prefix_0 ( Array Int Int ) )
( declare-const current_max_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const current_max_1 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( a ( Array Int Int ) )( max_prefix ( Array Int Int ) )( current_max Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max_prefix ( Array Int Int ) )( current_max Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_prefix_0 ( Array Int Int ) )( current_max_0 Int )( i_1 Int )( i_2 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = current_max_1 ( select a_0 0 ) )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = a a_0 )
		( = max_prefix max_prefix_0 )
		( = current_max current_max_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max_prefix ( Array Int Int ) )( current_max Int )( n! Int )( i! Int )( a! ( Array Int Int ) )( max_prefix! ( Array Int Int ) )( current_max! Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_prefix_0 ( Array Int Int ) )( current_max_0 Int )( i_1 Int )( i_2 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = a! a )
			( = max_prefix! max_prefix )
			( = current_max! current_max )
		)
		( and
			( < i n )
			( > ( select a i ) current_max )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = current_max! ( select a i ) )
			( = max_prefix! ( store max_prefix i current_max ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( > ( select a i ) current_max ) )
			( = n! n )
			( = i! i )
			( = a! a )
			( = max_prefix! max_prefix )
			( = current_max! current_max )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( a ( Array Int Int ) )( max_prefix ( Array Int Int ) )( current_max Int )( n_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( max_prefix_0 ( Array Int Int ) )( current_max_0 Int )( i_1 Int )( i_2 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = a a )
				( = max_prefix max_prefix )
				( = current_max current_max )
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
		( pre-f n i a max_prefix current_max n_0 i_0 a_0 max_prefix_0 current_max_0 i_1 i_2 current_max_1 i_3  )
		( inv-f n i a max_prefix current_max )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i a max_prefix current_max )
			( trans-f n i a max_prefix current_max n! i! a! max_prefix! current_max! n_0 i_0 a_0 max_prefix_0 current_max_0 i_1 i_2 current_max_1 i_3 )
		)
		( inv-f n! i! a! max_prefix! current_max! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i a max_prefix current_max  )
		( post-f n i a max_prefix current_max n_0 i_0 a_0 max_prefix_0 current_max_0 i_1 i_2 current_max_1 i_3 )
	)
))