(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const N Int )
( declare-const N! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const R Int )
( declare-const R! Int )

( declare-const N_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const R_0 Int )
( declare-const N_1 Int )
( declare-const j_1 Int )
( declare-const R_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( N Int )( i Int )( j Int )( a ( Array Int Int ) )( R Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( N Int )( i Int )( j Int )( a ( Array Int Int ) )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( N_1 Int )( j_1 Int )( R_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( = N_1 1000000 )
		( = j_1 0 )
		( = R_1 3 )
		( = i_1 0 )
		( = i_2 0 )
		( = N N_1 )
		( = i i_2 )
		( = j j_1 )
		( = a a_0 )
		( = R R_1 )
	)
)

( define-fun trans-f ( ( N Int )( i Int )( j Int )( a ( Array Int Int ) )( R Int )( N! Int )( i! Int )( j! Int )( a! ( Array Int Int ) )( R! Int )( N_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( N_1 Int )( j_1 Int )( R_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = N! N )
			( = i! i )
			( = j! j )
			( = a! a )
			( = R! R )
		)
		( and
			( < i N )
			( = ( select a i ) 0 )
			( = a! ( store a i ( + i 1 ) ) )
			( = a! ( store a i ( mod i R ) ) )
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
			( = a! a )
			( = R! R )
		)
	)
)

( define-fun post-f ( ( N Int )( i Int )( j Int )( a ( Array Int Int ) )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( R_0 Int )( N_1 Int )( j_1 Int )( R_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = N N )
				( = i i )
				( = j j )
				( = a a )
				( = R R )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( < j ( + ( div N 6 ) 2 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f N i j a R N_0 i_0 j_0 a_0 R_0 N_1 j_1 R_1 i_1 i_2  )
		( inv-f N i j a R )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f N i j a R )
			( trans-f N i j a R N! i! j! a! R! N_0 i_0 j_0 a_0 R_0 N_1 j_1 R_1 i_1 i_2 )
		)
		( inv-f N! i! j! a! R! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f N i j a R  )
		( post-f N i j a R N_0 i_0 j_0 a_0 R_0 N_1 j_1 R_1 i_1 i_2 )
	)
))