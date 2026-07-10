(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_value ( Array Int Int ) )
( declare-const field_value! ( Array Int Int ) )
( declare-const field_prefix_sum ( Array Int Int ) )
( declare-const field_prefix_sum! ( Array Int Int ) )
( declare-const field_prefix_max ( Array Int Int ) )
( declare-const field_prefix_max! ( Array Int Int ) )
( declare-const items ( Array Int Int ) )
( declare-const items! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const sum Int )
( declare-const sum! Int )
( declare-const current_max Int )
( declare-const current_max! Int )

( declare-const field_value_0 ( Array Int Int ) )
( declare-const field_prefix_sum_0 ( Array Int Int ) )
( declare-const field_prefix_max_0 ( Array Int Int ) )
( declare-const items_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const sum_0 Int )
( declare-const current_max_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const sum_1 Int )
( declare-const current_max_1 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_max ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( i Int )( sum Int )( current_max Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_max ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( i Int )( sum Int )( current_max Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_max_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( current_max_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = sum_1 0 )
		( = current_max_1 ( select field_value_0 ( select items_0 0 ) ) )
		( = i_3 0 )
		( = field_value field_value_0 )
		( = field_prefix_sum field_prefix_sum_0 )
		( = field_prefix_max field_prefix_max_0 )
		( = items items_0 )
		( = n n_0 )
		( = i i_3 )
		( = sum sum_1 )
		( = current_max current_max_1 )
	)
)

( define-fun trans-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_max ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( i Int )( sum Int )( current_max Int )( field_value! ( Array Int Int ) )( field_prefix_sum! ( Array Int Int ) )( field_prefix_max! ( Array Int Int ) )( items! ( Array Int Int ) )( n! Int )( i! Int )( sum! Int )( current_max! Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_max_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( current_max_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_value! field_value )
			( = field_prefix_sum! field_prefix_sum )
			( = field_prefix_max! field_prefix_max )
			( = items! items )
			( = n! n )
			( = i! i )
			( = sum! sum )
			( = current_max! current_max )
		)
		( and
			( < i n )
			( = field_value! ( store field_value ( select items i ) ( + i 1 ) ) )
			( = field_prefix_sum! ( store field_prefix_sum ( select items i ) 0 ) )
			( = field_prefix_max! ( store field_prefix_max ( select items i ) 0 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select field_value ( select items i ) ) ) )
			( = current_max! true )
			( = field_prefix_sum! ( store field_prefix_sum ( select items i ) sum ) )
			( = field_prefix_max! ( store field_prefix_max ( select items i ) current_max ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = items! items )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_max ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( i Int )( sum Int )( current_max Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_max_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sum_0 Int )( current_max_0 Int )( i_1 Int )( i_2 Int )( sum_1 Int )( current_max_1 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_value field_value )
				( = field_prefix_sum field_prefix_sum )
				( = field_prefix_max field_prefix_max )
				( = items items )
				( = n n )
				( = i i )
				( = sum sum )
				( = current_max current_max )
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
		( pre-f field_value field_prefix_sum field_prefix_max items n i sum current_max field_value_0 field_prefix_sum_0 field_prefix_max_0 items_0 n_0 i_0 sum_0 current_max_0 i_1 i_2 sum_1 current_max_1 i_3  )
		( inv-f field_value field_prefix_sum field_prefix_max items n i sum current_max )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_value field_prefix_sum field_prefix_max items n i sum current_max )
			( trans-f field_value field_prefix_sum field_prefix_max items n i sum current_max field_value! field_prefix_sum! field_prefix_max! items! n! i! sum! current_max! field_value_0 field_prefix_sum_0 field_prefix_max_0 items_0 n_0 i_0 sum_0 current_max_0 i_1 i_2 sum_1 current_max_1 i_3 )
		)
		( inv-f field_value! field_prefix_sum! field_prefix_max! items! n! i! sum! current_max! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_value field_prefix_sum field_prefix_max items n i sum current_max  )
		( post-f field_value field_prefix_sum field_prefix_max items n i sum current_max field_value_0 field_prefix_sum_0 field_prefix_max_0 items_0 n_0 i_0 sum_0 current_max_0 i_1 i_2 sum_1 current_max_1 i_3 )
	)
))