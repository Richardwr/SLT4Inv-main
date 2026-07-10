(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const arr ( Array Int Int ) )
( declare-const arr! ( Array Int Int ) )
( declare-const prefix ( Array Int Int ) )
( declare-const prefix! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const arr_0 ( Array Int Int ) )
( declare-const prefix_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const j_1 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( j Int )( arr ( Array Int Int ) )( prefix ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( j Int )( arr ( Array Int Int ) )( prefix ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( arr_0 ( Array Int Int ) )( prefix_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( j_1 Int )( i_3 Int ) ) Bool
	( and
		( and ( > n_0 0 ) ( <= n_0 100 ) )
		( = i_1 0 )
		( = i_2 0 )
		( = j_1 0 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = j j_1 )
		( = arr arr_0 )
		( = prefix prefix_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( j Int )( arr ( Array Int Int ) )( prefix ( Array Int Int ) )( n! Int )( i! Int )( j! Int )( arr! ( Array Int Int ) )( prefix! ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( arr_0 ( Array Int Int ) )( prefix_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( j_1 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = j! j )
			( = arr! arr )
			( = prefix! prefix )
		)
		( and
			( < i n )
			( = i! ( + i 1 ) )
			( = prefix! ( store prefix i 0 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = arr! arr )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( j Int )( arr ( Array Int Int ) )( prefix ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( arr_0 ( Array Int Int ) )( prefix_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( j_1 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = j j )
				( = arr arr )
				( = prefix prefix )
			)
		)
		( not
			( and
				( not ( < i n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i j arr prefix n_0 i_0 j_0 arr_0 prefix_0 i_1 i_2 j_1 i_3  )
		( inv-f n i j arr prefix )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i j arr prefix )
			( trans-f n i j arr prefix n! i! j! arr! prefix! n_0 i_0 j_0 arr_0 prefix_0 i_1 i_2 j_1 i_3 )
		)
		( inv-f n! i! j! arr! prefix! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i j arr prefix  )
		( post-f n i j arr prefix n_0 i_0 j_0 arr_0 prefix_0 i_1 i_2 j_1 i_3 )
	)
))