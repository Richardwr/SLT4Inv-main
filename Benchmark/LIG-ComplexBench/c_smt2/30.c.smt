(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const a Int )
( declare-const a! Int )
( declare-const b Int )
( declare-const b! Int )

( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const a_0 Int )
( declare-const b_0 Int )
( declare-const i_1 Int )
( declare-const a_1 Int )
( declare-const b_1 Int )

( define-fun inv-f( ( i Int )( n Int )( a Int )( b Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( n Int )( a Int )( b Int )( i_0 Int )( n_0 Int )( a_0 Int )( b_0 Int )( i_1 Int )( a_1 Int )( b_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = a_1 0 )
		( = b_1 0 )
		( > n_0 0 )
		( = i i_1 )
		( = n n_0 )
		( = a a_1 )
		( = b b_1 )
	)
)

( define-fun trans-f ( ( i Int )( n Int )( a Int )( b Int )( i! Int )( n! Int )( a! Int )( b! Int )( i_0 Int )( n_0 Int )( a_0 Int )( b_0 Int )( i_1 Int )( a_1 Int )( b_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = n! n )
			( = a! a )
			( = b! b )
		)
		( and
			( < i n )
			true
			( = a! ( + a 1 ) )
			( = b! ( + b 2 ) )
			( = a! ( + a 2 ) )
			( = b! ( + b 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not true )
			( = i! i )
			( = n! n )
			( = a! a )
			( = b! b )
		)
	)
)

( define-fun post-f ( ( i Int )( n Int )( a Int )( b Int )( i_0 Int )( n_0 Int )( a_0 Int )( b_0 Int )( i_1 Int )( a_1 Int )( b_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = n n )
				( = a a )
				( = b b )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( = ( + a b ) ( * 3 n ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i n a b i_0 n_0 a_0 b_0 i_1 a_1 b_1  )
		( inv-f i n a b )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i n a b )
			( trans-f i n a b i! n! a! b! i_0 n_0 a_0 b_0 i_1 a_1 b_1 )
		)
		( inv-f i! n! a! b! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i n a b  )
		( post-f i n a b i_0 n_0 a_0 b_0 i_1 a_1 b_1 )
	)
))