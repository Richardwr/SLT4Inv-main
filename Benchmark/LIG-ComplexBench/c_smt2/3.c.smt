(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const n_0 Int )
( declare-const k_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( i Int )( j Int )( n Int )( k Int )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( n Int )( k Int )( a ( Array Int Int ) )( i_0 Int )( j_0 Int )( n_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( < n_0 100000 )
		( and ( > j_0 0 ) ( < j_0 10000 ) )
		( and ( > k_0 0 ) ( < k_0 10000 ) )
		( = i_1 1 )
		( = i_2 1 )
		( = i i_2 )
		( = j j_0 )
		( = n n_0 )
		( = k k_0 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( n Int )( k Int )( a ( Array Int Int ) )( i! Int )( j! Int )( n! Int )( k! Int )( a! ( Array Int Int ) )( i_0 Int )( j_0 Int )( n_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = n! n )
			( = k! k )
			( = a! a )
		)
		( and
			( < i n )
			( = a! ( store a i ( + ( + i j ) k ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = j! j )
			( = n! n )
			( = k! k )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( n Int )( k Int )( a ( Array Int Int ) )( i_0 Int )( j_0 Int )( n_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = n n )
				( = k k )
				( = a a )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( >= ( select a i ) ( + i 2 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j n k a i_0 j_0 n_0 k_0 a_0 i_1 i_2  )
		( inv-f i j n k a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j n k a )
			( trans-f i j n k a i! j! n! k! a! i_0 j_0 n_0 k_0 a_0 i_1 i_2 )
		)
		( inv-f i! j! n! k! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j n k a  )
		( post-f i j n k a i_0 j_0 n_0 k_0 a_0 i_1 i_2 )
	)
))