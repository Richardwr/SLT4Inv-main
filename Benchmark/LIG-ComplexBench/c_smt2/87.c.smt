(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const A ( Array Int Int ) )
( declare-const A! ( Array Int Int ) )
( declare-const B ( Array Int Int ) )
( declare-const B! ( Array Int Int ) )
( declare-const C ( Array Int Int ) )
( declare-const C! ( Array Int Int ) )
( declare-const Sum ( Array Int Int ) )
( declare-const Sum! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const n_0 Int )
( declare-const A_0 ( Array Int Int ) )
( declare-const B_0 ( Array Int Int ) )
( declare-const C_0 ( Array Int Int ) )
( declare-const Sum_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const sum_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const sum_1 Int )
( declare-const i_2 Int )
( declare-const j_2 Int )

( define-fun inv-f( ( n Int )( A ( Array Int Int ) )( B ( Array Int Int ) )( C ( Array Int Int ) )( Sum ( Array Int Int ) )( i Int )( j Int )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( A ( Array Int Int ) )( B ( Array Int Int ) )( C ( Array Int Int ) )( Sum ( Array Int Int ) )( i Int )( j Int )( sum Int )( n_0 Int )( A_0 ( Array Int Int ) )( B_0 ( Array Int Int ) )( C_0 ( Array Int Int ) )( Sum_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( sum_0 Int )( i_1 Int )( j_1 Int )( sum_1 Int )( i_2 Int )( j_2 Int ) ) Bool
	( and
		( = i_1 0 )
		( = j_1 0 )
		( = sum_1 0 )
		( = i_2 0 )
		( = j_2 0 )
		( = n n_0 )
		( = A A_0 )
		( = B B_0 )
		( = C C_0 )
		( = Sum Sum_0 )
		( = i i_2 )
		( = j j_2 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( n Int )( A ( Array Int Int ) )( B ( Array Int Int ) )( C ( Array Int Int ) )( Sum ( Array Int Int ) )( i Int )( j Int )( sum Int )( n! Int )( A! ( Array Int Int ) )( B! ( Array Int Int ) )( C! ( Array Int Int ) )( Sum! ( Array Int Int ) )( i! Int )( j! Int )( sum! Int )( n_0 Int )( A_0 ( Array Int Int ) )( B_0 ( Array Int Int ) )( C_0 ( Array Int Int ) )( Sum_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( sum_0 Int )( i_1 Int )( j_1 Int )( sum_1 Int )( i_2 Int )( j_2 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = A! A )
			( = B! B )
			( = C! C )
			( = Sum! Sum )
			( = i! i )
			( = j! j )
			( = sum! sum )
		)
		( and
			( < j 10 )
			( = A! ( store A i ( + i 1 ) ) )
			( = B! ( store B i ( * ( + j 1 ) 2 ) ) )
			( = C! ( store C i ( + ( select A i ) ( select B i ) ) ) )
			( = sum! ( + ( select C i ) sum ) )
			( = Sum! ( store Sum i sum ) )
			( = i! ( + i 1 ) )
			( = j! ( + j 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( A ( Array Int Int ) )( B ( Array Int Int ) )( C ( Array Int Int ) )( Sum ( Array Int Int ) )( i Int )( j Int )( sum Int )( n_0 Int )( A_0 ( Array Int Int ) )( B_0 ( Array Int Int ) )( C_0 ( Array Int Int ) )( Sum_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( sum_0 Int )( i_1 Int )( j_1 Int )( sum_1 Int )( i_2 Int )( j_2 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = A A )
				( = B B )
				( = C C )
				( = Sum Sum )
				( = i i )
				( = j j )
				( = sum sum )
			)
		)
		( not
			( and
				( not ( < j 10 ) )
				( not ( = ( select Sum j ) ( - ( + ( div ( * ( + 1 j ) j ) 2 ) true ) 2 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n A B C Sum i j sum n_0 A_0 B_0 C_0 Sum_0 i_0 j_0 sum_0 i_1 j_1 sum_1 i_2 j_2  )
		( inv-f n A B C Sum i j sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n A B C Sum i j sum )
			( trans-f n A B C Sum i j sum n! A! B! C! Sum! i! j! sum! n_0 A_0 B_0 C_0 Sum_0 i_0 j_0 sum_0 i_1 j_1 sum_1 i_2 j_2 )
		)
		( inv-f n! A! B! C! Sum! i! j! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n A B C Sum i j sum  )
		( post-f n A B C Sum i j sum n_0 A_0 B_0 C_0 Sum_0 i_0 j_0 sum_0 i_1 j_1 sum_1 i_2 j_2 )
	)
))