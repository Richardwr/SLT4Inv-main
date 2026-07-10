(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const target Int )
( declare-const target! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const found Int )
( declare-const found! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const target_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const target_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const found_0 Int )

( define-fun inv-f( ( n Int )( i Int )( target Int )( a ( Array Int Int ) )( found Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( target Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( target_0 Int )( a_0 ( Array Int Int ) )( target_1 Int )( i_1 Int )( i_2 Int )( found_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = target_1 7 )
		( = i_1 0 )
		( = i_2 0 )
		( = found_0 0 )
		( = n n_0 )
		( = i i_2 )
		( = target target_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( target Int )( a ( Array Int Int ) )( found Int )( n! Int )( i! Int )( target! Int )( a! ( Array Int Int ) )( found! Int )( n_0 Int )( i_0 Int )( target_0 Int )( a_0 ( Array Int Int ) )( target_1 Int )( i_1 Int )( i_2 Int )( found_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = target! target )
			( = a! a )
			( = found! found )
		)
		( and
			( < i n )
			( = ( select a i ) target )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = found! 1 )
			( = i! ( + i 1 ) )
			( = n! n )
			( = target! target )
		)
		( and
			( < i n )
			( not ( = ( select a i ) target ) )
			( = n! n )
			( = i! i )
			( = target! target )
			( = a! a )
			( = found! found )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( target Int )( a ( Array Int Int ) )( found Int )( n_0 Int )( i_0 Int )( target_0 Int )( a_0 ( Array Int Int ) )( target_1 Int )( i_1 Int )( i_2 Int )( found_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = target target )
				( = a a )
				( = found found )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( > n 7 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i target a found n_0 i_0 target_0 a_0 target_1 i_1 i_2 found_0  )
		( inv-f n i target a found )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i target a found )
			( trans-f n i target a found n! i! target! a! found! n_0 i_0 target_0 a_0 target_1 i_1 i_2 found_0 )
		)
		( inv-f n! i! target! a! found! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i target a found  )
		( post-f n i target a found n_0 i_0 target_0 a_0 target_1 i_1 i_2 found_0 )
	)
))