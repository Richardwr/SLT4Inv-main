(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const N Int )
( declare-const N! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const k Int )
( declare-const k! Int )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const N_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const k_0 Int )
( declare-const j_1 Int )
( declare-const N_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( j Int )( N Int )( a ( Array Int Int ) )( k Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( N Int )( a ( Array Int Int ) )( k Int )( i_0 Int )( j_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( k_0 Int )( j_1 Int )( N_1 Int )( i_1 Int ) ) Bool
	( and
		( = j_1 0 )
		( = N_1 100000 )
		( = i_1 0 )
		( = i i_1 )
		( = j j_1 )
		( = N N_1 )
		( = a a_0 )
		( = k k_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( N Int )( a ( Array Int Int ) )( k Int )( i! Int )( j! Int )( N! Int )( a! ( Array Int Int ) )( k! Int )( i_0 Int )( j_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( k_0 Int )( j_1 Int )( N_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = N! N )
			( = a! a )
			( = k! k )
		)
		( and
			( < k i )
			( = a! ( store a i j ) )
			( = j! ( + j i ) )
			( = i! ( + i 1 ) )
			( = k! ( + k 1 ) )
			( = N! N )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( N Int )( a ( Array Int Int ) )( k Int )( i_0 Int )( j_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( k_0 Int )( j_1 Int )( N_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = N N )
				( = a a )
				( = k k )
			)
		)
		( not
			( and
				( not ( < k i ) )
				( not ( >= ( select a k ) 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j N a k i_0 j_0 N_0 a_0 k_0 j_1 N_1 i_1  )
		( inv-f i j N a k )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j N a k )
			( trans-f i j N a k i! j! N! a! k! i_0 j_0 N_0 a_0 k_0 j_1 N_1 i_1 )
		)
		( inv-f i! j! N! a! k! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j N a k  )
		( post-f i j N a k i_0 j_0 N_0 a_0 k_0 j_1 N_1 i_1 )
	)
))