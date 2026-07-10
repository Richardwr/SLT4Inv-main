(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_value ( Array Int Int ) )
( declare-const field_value! ( Array Int Int ) )
( declare-const field_left ( Array Int Int ) )
( declare-const field_left! ( Array Int Int ) )
( declare-const field_right ( Array Int Int ) )
( declare-const field_right! ( Array Int Int ) )
( declare-const field_valid ( Array Int Int ) )
( declare-const field_valid! ( Array Int Int ) )
( declare-const tree ( Array Int Int ) )
( declare-const tree! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const field_value_0 ( Array Int Int ) )
( declare-const field_left_0 ( Array Int Int ) )
( declare-const field_right_0 ( Array Int Int ) )
( declare-const field_valid_0 ( Array Int Int ) )
( declare-const tree_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const sum_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )
( declare-const sum_1 Int )

( define-fun inv-f( ( field_value ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_valid ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_value ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_valid ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( sum Int )( field_value_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 n_0 )
		( = i_3 0 )
		( = sum_1 0 )
		( = field_value field_value_0 )
		( = field_left field_left_0 )
		( = field_right field_right_0 )
		( = field_valid field_valid_0 )
		( = tree tree_0 )
		( = n n_0 )
		( = i i_3 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( field_value ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_valid ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( sum Int )( field_value! ( Array Int Int ) )( field_left! ( Array Int Int ) )( field_right! ( Array Int Int ) )( field_valid! ( Array Int Int ) )( tree! ( Array Int Int ) )( n! Int )( i! Int )( sum! Int )( field_value_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( sum_1 Int ) ) Bool
	( or
		( and
			( = field_value! field_value )
			( = field_left! field_left )
			( = field_right! field_right )
			( = field_valid! field_valid )
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = sum! sum )
		)
		( and
			( < i n )
			( select field_valid ( select tree i ) )
			( = field_value! ( store field_value ( select tree i ) 1 ) )
			( = field_left! ( store field_left ( select tree i ) ( + ( * 2 i ) 1 ) ) )
			( = field_right! ( store field_right ( select tree i ) ( + ( * 2 i ) 2 ) ) )
			( = field_valid! ( store field_valid ( select tree i ) 1 ) )
			( = i! ( + i 1 ) )
			( = field_value! ( store field_value ( select tree i ) 0 ) )
			( = field_left! ( store field_left ( select tree i ) ( - 1 ) ) )
			( = field_right! ( store field_right ( select tree i ) ( - 1 ) ) )
			( = field_valid! ( store field_valid ( select tree i ) 0 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select field_value ( select tree i ) ) ) )
			( = i! ( + i 1 ) )
			( = tree! tree )
			( = n! n )
		)
		( and
			( < i n )
			( not ( select field_valid ( select tree i ) ) )
			( = field_value! field_value )
			( = field_left! field_left )
			( = field_right! field_right )
			( = field_valid! field_valid )
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = sum! sum )
		)
	)
)

( define-fun post-f ( ( field_value ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( field_valid ( Array Int Int ) )( tree ( Array Int Int ) )( n Int )( i Int )( sum Int )( field_value_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_value field_value )
				( = field_left field_left )
				( = field_right field_right )
				( = field_valid field_valid )
				( = tree tree )
				( = n n )
				( = i i )
				( = sum sum )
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
		( pre-f field_value field_left field_right field_valid tree n i sum field_value_0 field_left_0 field_right_0 field_valid_0 tree_0 n_0 i_0 sum_0 i_1 i_2 i_3 sum_1  )
		( inv-f field_value field_left field_right field_valid tree n i sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_value field_left field_right field_valid tree n i sum )
			( trans-f field_value field_left field_right field_valid tree n i sum field_value! field_left! field_right! field_valid! tree! n! i! sum! field_value_0 field_left_0 field_right_0 field_valid_0 tree_0 n_0 i_0 sum_0 i_1 i_2 i_3 sum_1 )
		)
		( inv-f field_value! field_left! field_right! field_valid! tree! n! i! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_value field_left field_right field_valid tree n i sum  )
		( post-f field_value field_left field_right field_valid tree n i sum field_value_0 field_left_0 field_right_0 field_valid_0 tree_0 n_0 i_0 sum_0 i_1 i_2 i_3 sum_1 )
	)
))