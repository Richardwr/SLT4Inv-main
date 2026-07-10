(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const min Int )
( declare-const min! Int )

( declare-const a_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const min_0 Int )
( declare-const min_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( a ( Array Int Int ) )( i Int )( n Int )( min Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a ( Array Int Int ) )( i Int )( n Int )( min Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( min_0 Int )( min_1 Int )( i_1 Int ) ) Bool
	( and
		( and ( > n_0 0 ) ( <= n_0 100 ) )
		( = min_1 ( select a_0 0 ) )
		( = i_1 1 )
		( <= min_1 ( select a_0 0 ) )
		( = a a_0 )
		( = i i_1 )
		( = n n_0 )
		( = min min_1 )
	)
)

( define-fun trans-f ( ( a ( Array Int Int ) )( i Int )( n Int )( min Int )( a! ( Array Int Int ) )( i! Int )( n! Int )( min! Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( min_0 Int )( min_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = a! a )
			( = i! i )
			( = n! n )
			( = min! min )
		)
		( and
			( < i n )
			( < ( select a i ) min )
			( = min! ( select a i ) )
			( = i! ( + i 1 ) )
			( = a! a )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < ( select a i ) min ) )
			( = a! a )
			( = i! i )
			( = n! n )
			( = min! min )
		)
	)
)

( define-fun post-f ( ( a ( Array Int Int ) )( i Int )( n Int )( min Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( min_0 Int )( min_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = i i )
				( = n n )
				( = min min )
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
		( pre-f a i n min a_0 i_0 n_0 min_0 min_1 i_1  )
		( inv-f a i n min )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a i n min )
			( trans-f a i n min a! i! n! min! a_0 i_0 n_0 min_0 min_1 i_1 )
		)
		( inv-f a! i! n! min! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a i n min  )
		( post-f a i n min a_0 i_0 n_0 min_0 min_1 i_1 )
	)
))