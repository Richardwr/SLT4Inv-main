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
( declare-const lim Int )
( declare-const lim! Int )
( declare-const R Int )
( declare-const R! Int )

( declare-const N_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const lim_0 Int )
( declare-const R_0 Int )
( declare-const R_1 Int )
( declare-const j_1 Int )
( declare-const k_1 Int )
( declare-const N_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( lim Int )( R Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( lim Int )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( lim_0 Int )( R_0 Int )( R_1 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( = R_1 3 )
		( = j_1 0 )
		( = k_1 0 )
		( = N_1 1000 )
		( and ( > R_1 1 ) ( < R_1 6 ) )
		( and ( < 0 lim_0 ) ( < lim_0 ( div N_1 R_1 ) ) )
		( = i_1 0 )
		( = i_2 0 )
		( = N N_1 )
		( = i i_2 )
		( = j j_1 )
		( = k k_1 )
		( = a a_0 )
		( = lim lim_0 )
		( = R R_1 )
	)
)

( define-fun trans-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( lim Int )( R Int )( N! Int )( i! Int )( j! Int )( k! Int )( a! ( Array Int Int ) )( lim! Int )( R! Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( lim_0 Int )( R_0 Int )( R_1 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = N! N )
			( = i! i )
			( = j! j )
			( = k! k )
			( = a! a )
			( = lim! lim )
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
			( = lim! lim )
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
			( = lim! lim )
			( = R! R )
		)
	)
)

( define-fun post-f ( ( N Int )( i Int )( j Int )( k Int )( a ( Array Int Int ) )( lim Int )( R Int )( N_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( a_0 ( Array Int Int ) )( lim_0 Int )( R_0 Int )( R_1 Int )( j_1 Int )( k_1 Int )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = N N )
				( = i i )
				( = j j )
				( = k k )
				( = a a )
				( = lim lim )
				( = R R )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( < j ( div ( * N ( - R 1 ) ) ( * R R ) ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f N i j k a lim R N_0 i_0 j_0 k_0 a_0 lim_0 R_0 R_1 j_1 k_1 N_1 i_1 i_2  )
		( inv-f N i j k a lim R )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f N i j k a lim R )
			( trans-f N i j k a lim R N! i! j! k! a! lim! R! N_0 i_0 j_0 k_0 a_0 lim_0 R_0 R_1 j_1 k_1 N_1 i_1 i_2 )
		)
		( inv-f N! i! j! k! a! lim! R! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f N i j k a lim R  )
		( post-f N i j k a lim R N_0 i_0 j_0 k_0 a_0 lim_0 R_0 R_1 j_1 k_1 N_1 i_1 i_2 )
	)
))