(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_left ( Array Int Int ) )
( declare-const field_left! ( Array Int Int ) )
( declare-const field_right ( Array Int Int ) )
( declare-const field_right! ( Array Int Int ) )
( declare-const field_size ( Array Int Int ) )
( declare-const field_size! ( Array Int Int ) )
( declare-const tree ( Array Int Int ) )
( declare-const tree! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )

( declare-const field_left_0 ( Array Int Int ) )
( declare-const field_right_0 ( Array Int Int ) )
( declare-const field_size_0 ( Array Int Int ) )
( declare-const tree_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_size ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_size ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_size_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 ( - n_0 1 ) )
		( = i_3 0 )
		( = field_left field_left_0 )
		( = field_right field_right_0 )
		( = field_size field_size_0 )
		( = tree tree_0 )
		( = n n_0 )
		( = i i_3 )
		( = left left_0 )
		( = right right_0 )
	)
)

( define-fun trans-f ( ( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_size ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( field_left! ( Array Int Int ) )( field_right! ( Array Int Int ) )( field_size! ( Array Int Int ) )( tree! ( Array Int Int ) )( n! Int )( i! Int )( left! Int )( right! Int )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_size_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_left! field_left )
			( = field_right! field_right )
			( = field_size! field_size )
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
		)
		( and
			( < i n )
			( < right n )
			( = field_left! ( store field_left ( select tree i ) ( + ( * 2 i ) 1 ) ) )
			( = field_right! ( store field_right ( select tree i ) ( + ( * 2 i ) 2 ) ) )
			( = field_size! ( store field_size ( select tree i ) 1 ) )
			( = i! ( + i 1 ) )
			( = left! ( select field_left ( select tree i ) ) )
			( = right! ( select field_right ( select tree i ) ) )
			( = field_size! ( store field_size ( select tree i ) 1 ) )
			( = field_size! ( store field_size ( select tree i ) ( + ( select field_size ( select tree i ) ) ( select field_size ( select tree left ) ) ) ) )
			( = field_size! ( store field_size ( select tree i ) ( + ( select field_size ( select tree i ) ) ( select field_size ( select tree right ) ) ) ) )
			( = i! ( - i 1 ) )
			( = i! ( + i 1 ) )
			( = tree! tree )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < right n ) )
			( = field_left! field_left )
			( = field_right! field_right )
			( = field_size! field_size )
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
		)
	)
)

( define-fun post-f ( ( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_size ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_size_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_left field_left )
				( = field_right field_right )
				( = field_size field_size )
				( = tree tree )
				( = n n )
				( = i i )
				( = left left )
				( = right right )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( > n 0 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_left field_right field_size tree n i left right field_left_0 field_right_0 field_size_0 tree_0 n_0 i_0 left_0 right_0 i_1 i_2 i_3  )
		( inv-f field_left field_right field_size tree n i left right )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_left field_right field_size tree n i left right )
			( trans-f field_left field_right field_size tree n i left right field_left! field_right! field_size! tree! n! i! left! right! field_left_0 field_right_0 field_size_0 tree_0 n_0 i_0 left_0 right_0 i_1 i_2 i_3 )
		)
		( inv-f field_left! field_right! field_size! tree! n! i! left! right! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_left field_right field_size tree n i left right  )
		( post-f field_left field_right field_size tree n i left right field_left_0 field_right_0 field_size_0 tree_0 n_0 i_0 left_0 right_0 i_1 i_2 i_3 )
	)
))