(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const N Int )
( declare-const N! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const R Int )
( declare-const R! Int )

( declare-const N_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const R_0 Int )
( declare-const j_1 Int )
( declare-const k_1 Int )
( declare-const N_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( R Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( = j_1 0 )
		( = k_1 0 )
		( = N_1 1000000 )
		( > R_0 0 )
		( = i_1 0 )
		( = i_2 0 )
		( = N N_1 )
		( = i i_2 )
		( = j j_1 )
		( = k k_1 )
		( = a a_0 )
		( = R R_0 )
	)
)

( define-fun trans-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( R Int )( N! Int )( i! Int )( j! Int )( k! Int )( a! ( Array Int Int ) )( R! Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = N! N )
			( = i! i )
			( = j! j )
			( = k! k )
			( = a! a )
			( = R! R )
		)
		( and
			( < i N )
			( = ( select a i ) 0 )
			( = a! ( store a i ( + i 1 ) ) )
			( = a! ( store a i ( mod i R ) ) )
			( = k! ( + k 1 ) )
			( = i! ( + i 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = N! N )
			( = R! R )
		)
		( and
			( < i N )
			( not ( = ( select a i ) 0 ) )
			( = N! N )
			( = i! i )
			( = j! j )
			( = k! k )
			( = a! a )
			( = R! R )
		)
	)
)

( define-fun post-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = N N )
				( = i i )
				( = j j )
				( = k k )
				( = a a )
				( = R R )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( < j 2 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f N i j k a R N_0 i_0 j_0 k_0 a_0 R_0 j_1 k_1 N_1 i_1 i_2  )
		( inv-f N i j k a R )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f N i j k a R )
			( trans-f N i j k a R N! i! j! k! a! R! N_0 i_0 j_0 k_0 a_0 R_0 j_1 k_1 N_1 i_1 i_2 )
		)
		( inv-f N! i! j! k! a! R! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f N i j k a R  )
		( post-f N i j k a R N_0 i_0 j_0 k_0 a_0 R_0 j_1 k_1 N_1 i_1 i_2 )
	)
))