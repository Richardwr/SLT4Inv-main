(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const temp Int )
( declare-const temp! Int )
( declare-const arr ( Array Int Int ) )
( declare-const arr! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const temp_0 Int )
( declare-const arr_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const k_1 Int )

( define-fun inv-f( ( n Int )( i Int )( j Int )( k Int )( temp Int )( arr ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( j Int )( k Int )( temp Int )( arr ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( temp_0 Int )( arr_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = j_1 0 )
		( = k_1 0 )
		( = n n_0 )
		( = i i_1 )
		( = j j_1 )
		( = k k_1 )
		( = temp temp_0 )
		( = arr arr_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( j Int )( k Int )( temp Int )( arr ( Array Int Int ) )( n! Int )( i! Int )( j! Int )( k! Int )( temp! Int )( arr! ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( temp_0 Int )( arr_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = j! j )
			( = k! k )
			( = temp! temp )
			( = arr! arr )
		)
		( and
			( < k n )
			( > ( select arr j ) ( select arr ( + j 1 ) ) )
			( = temp! ( select arr j ) )
			( = arr! ( store arr j ( select arr ( + j 1 ) ) ) )
			( = arr! ( store arr ( + j 1 ) temp ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = k! ( + k 1 ) )
			( = n! n )
		)
		( and
			( < k n )
			( not ( > ( select arr j ) ( select arr ( + j 1 ) ) ) )
			( = n! n )
			( = i! i )
			( = j! j )
			( = k! k )
			( = temp! temp )
			( = arr! arr )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( j Int )( k Int )( temp Int )( arr ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( temp_0 Int )( arr_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = j j )
				( = k k )
				( = temp temp )
				( = arr arr )
			)
		)
		( not
			( and
				( not ( < k n ) )
				( not ( <= ( select arr k ) ( select arr ( + k 1 ) ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i j k temp arr n_0 i_0 j_0 k_0 temp_0 arr_0 i_1 j_1 k_1  )
		( inv-f n i j k temp arr )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i j k temp arr )
			( trans-f n i j k temp arr n! i! j! k! temp! arr! n_0 i_0 j_0 k_0 temp_0 arr_0 i_1 j_1 k_1 )
		)
		( inv-f n! i! j! k! temp! arr! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i j k temp arr  )
		( post-f n i j k temp arr n_0 i_0 j_0 k_0 temp_0 arr_0 i_1 j_1 k_1 )
	)
))