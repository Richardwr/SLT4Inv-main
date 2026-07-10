(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const b ( Array Int Int ) )
( declare-const b! ( Array Int Int ) )
( declare-const all_true Int )
( declare-const all_true! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const b_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const all_true_0 Int )

( define-fun inv-f( ( n Int )( i Int )( b ( Array Int Int ) )( all_true Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( b ( Array Int Int ) )( n_0 Int )( i_0 Int )( b_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_true_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = all_true_0 1 )
		( = n n_0 )
		( = i i_2 )
		( = b b_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( b ( Array Int Int ) )( all_true Int )( n! Int )( i! Int )( b! ( Array Int Int ) )( all_true! Int )( n_0 Int )( i_0 Int )( b_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_true_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = b! b )
			( = all_true! all_true )
		)
		( and
			( < i n )
			( = ( select b i ) 0 )
			( = b! ( store b i 1 ) )
			( = i! ( + i 1 ) )
			( = all_true! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( = ( select b i ) 0 ) )
			( = n! n )
			( = i! i )
			( = b! b )
			( = all_true! all_true )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( b ( Array Int Int ) )( all_true Int )( n_0 Int )( i_0 Int )( b_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( all_true_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = b b )
				( = all_true all_true )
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
		( pre-f n i b all_true n_0 i_0 b_0 i_1 i_2 all_true_0  )
		( inv-f n i b all_true )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i b all_true )
			( trans-f n i b all_true n! i! b! all_true! n_0 i_0 b_0 i_1 i_2 all_true_0 )
		)
		( inv-f n! i! b! all_true! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i b all_true  )
		( post-f n i b all_true n_0 i_0 b_0 i_1 i_2 all_true_0 )
	)
))