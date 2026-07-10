(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const len Int )
( declare-const len! Int )

( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const len_0 Int )
( declare-const len_1 Int )

( define-fun inv-f( ( i Int )( n Int )( a ( Array Int Int ) )( len Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( n Int )( a ( Array Int Int ) )( len Int )( i_0 Int )( n_0 Int )( a_0 ( Array Int Int ) )( len_0 Int )( len_1 Int ) ) Bool
	( and
		( = len_1 0 )
		( = i i_0 )
		( = n n_0 )
		( = a a_0 )
		( = len len_1 )
	)
)

( define-fun trans-f ( ( i Int )( n Int )( a ( Array Int Int ) )( len Int )( i! Int )( n! Int )( a! ( Array Int Int ) )( len! Int )( i_0 Int )( n_0 Int )( a_0 ( Array Int Int ) )( len_0 Int )( len_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = n! n )
			( = a! a )
			( = len! len )
		)
		( and
			( = len 4 )
			( = len! 0 )
			( = a! ( store a len 0 ) )
			( = len! ( + len 1 ) )
			( = i! i )
			( = n! n )
		)
		( and
			( not ( = len 4 ) )
			( = i! i )
			( = n! n )
			( = a! a )
			( = len! len )
		)
	)
)

( define-fun post-f ( ( i Int )( n Int )( a ( Array Int Int ) )( len Int )( i_0 Int )( n_0 Int )( a_0 ( Array Int Int ) )( len_0 Int )( len_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = n n )
				( = a a )
				( = len len )
			)
		)
		( not
			( and
				( not ( and ( >= len 0 ) ( < len n ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i n a len i_0 n_0 a_0 len_0 len_1  )
		( inv-f i n a len )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i n a len )
			( trans-f i n a len i! n! a! len! i_0 n_0 a_0 len_0 len_1 )
		)
		( inv-f i! n! a! len! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i n a len  )
		( post-f i n a len i_0 n_0 a_0 len_0 len_1 )
	)
))