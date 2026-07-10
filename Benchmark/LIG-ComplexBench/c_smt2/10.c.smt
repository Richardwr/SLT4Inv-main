(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const N Int )
( declare-const N! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const b ( Array Int Int ) )
( declare-const b! ( Array Int Int ) )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const N_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const b_0 ( Array Int Int ) )
( declare-const k_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( i Int )( j Int )( k Int )( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( k Int )( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( k_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( = k_1 0 )
		( and ( < j_0 10000 ) ( > j_0 ( - 10000 ) ) )
		( and ( < N_0 10000 ) ( > N_0 ( - 10000 ) ) )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = i i_3 )
		( = j j_0 )
		( = k k_1 )
		( = N N_0 )
		( = a a_0 )
		( = b b_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( k Int )( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i! Int )( j! Int )( k! Int )( N! Int )( a! ( Array Int Int ) )( b! ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( k_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = k! k )
			( = N! N )
			( = a! a )
			( = b! b )
		)
		( and
			( < i N )
			( > j ( select a i ) )
			( = j! ( select a i ) )
			( = i! ( + i 1 ) )
			( = b! ( store b i ( - ( select a i ) j ) ) )
			( = i! ( + i 1 ) )
			( = k! ( + ( + k ( select b i ) ) i ) )
			( = i! ( + i 1 ) )
			( = N! N )
			( = a! a )
		)
		( and
			( < i N )
			( not ( > j ( select a i ) ) )
			( = i! i )
			( = j! j )
			( = k! k )
			( = N! N )
			( = a! a )
			( = b! b )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( k Int )( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( k_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = k k )
				( = N N )
				( = a a )
				( = b b )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( >= k 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j k N a b i_0 j_0 k_0 N_0 a_0 b_0 k_1 i_1 i_2 i_3  )
		( inv-f i j k N a b )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j k N a b )
			( trans-f i j k N a b i! j! k! N! a! b! i_0 j_0 k_0 N_0 a_0 b_0 k_1 i_1 i_2 i_3 )
		)
		( inv-f i! j! k! N! a! b! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j k N a b  )
		( post-f i j k N a b i_0 j_0 k_0 N_0 a_0 b_0 k_1 i_1 i_2 i_3 )
	)
))