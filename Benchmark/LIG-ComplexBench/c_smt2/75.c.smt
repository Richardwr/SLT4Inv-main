(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const max Int )
( declare-const max! Int )

( declare-const a_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const max_0 Int )
( declare-const i_1 Int )
( declare-const max_1 Int )

( define-fun inv-f( ( a ( Array Int Int ) )( i Int )( n Int )( max Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a ( Array Int Int ) )( i Int )( n Int )( max Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( max_0 Int )( i_1 Int )( max_1 Int ) ) Bool
	( and
		( and ( > n_0 0 ) ( <= n_0 100 ) )
		( = i_1 1 )
		( = max_1 ( select a_0 0 ) )
		( >= max_1 ( select a_0 0 ) )
		( = a a_0 )
		( = i i_1 )
		( = n n_0 )
		( = max max_1 )
	)
)

( define-fun trans-f ( ( a ( Array Int Int ) )( i Int )( n Int )( max Int )( a! ( Array Int Int ) )( i! Int )( n! Int )( max! Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( max_0 Int )( i_1 Int )( max_1 Int ) ) Bool
	( or
		( and
			( = a! a )
			( = i! i )
			( = n! n )
			( = max! max )
		)
		( and
			( < i n )
			( > ( select a i ) max )
			( = max! ( select a i ) )
			( = i! ( + i 1 ) )
			( = a! a )
			( = n! n )
		)
		( and
			( < i n )
			( not ( > ( select a i ) max ) )
			( = a! a )
			( = i! i )
			( = n! n )
			( = max! max )
		)
	)
)

( define-fun post-f ( ( a ( Array Int Int ) )( i Int )( n Int )( max Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( max_0 Int )( i_1 Int )( max_1 Int ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = i i )
				( = n n )
				( = max max )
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
		( pre-f a i n max a_0 i_0 n_0 max_0 i_1 max_1  )
		( inv-f a i n max )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a i n max )
			( trans-f a i n max a! i! n! max! a_0 i_0 n_0 max_0 i_1 max_1 )
		)
		( inv-f a! i! n! max! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a i n max  )
		( post-f a i n max a_0 i_0 n_0 max_0 i_1 max_1 )
	)
))