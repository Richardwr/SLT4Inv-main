(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const new_node Int )
( declare-const new_node! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )

( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const new_node_0 Int )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const top_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( new_node Int )( i Int )( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( new_node Int )( i Int )( n Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( new_node_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( = top_1 0 )
		( = i_1 0 )
		( or ( not ( = top_1 0 ) ) ( = n_0 0 ) )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = top top_1 )
		( = new_node new_node_0 )
		( = i i_1 )
		( = n n_0 )
	)
)

( define-fun trans-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( new_node Int )( i Int )( n Int )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( top! Int )( new_node! Int )( i! Int )( n! Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( new_node_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = field_data! field_data )
			( = field_next! field_next )
			( = top! top )
			( = new_node! new_node )
			( = i! i )
			( = n! n )
		)
		( and
			( < i n )
			( = new_node! true )
			( = field_data! ( store field_data new_node i ) )
			( = field_next! ( store field_next new_node top ) )
			( = top! new_node )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( new_node Int )( i Int )( n Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( new_node_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_data field_data )
				( = field_next field_next )
				( = top top )
				( = new_node new_node )
				( = i i )
				( = n n )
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
		( pre-f field_data field_next top new_node i n field_data_0 field_next_0 top_0 new_node_0 i_0 n_0 top_1 i_1  )
		( inv-f field_data field_next top new_node i n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_data field_next top new_node i n )
			( trans-f field_data field_next top new_node i n field_data! field_next! top! new_node! i! n! field_data_0 field_next_0 top_0 new_node_0 i_0 n_0 top_1 i_1 )
		)
		( inv-f field_data! field_next! top! new_node! i! n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_data field_next top new_node i n  )
		( post-f field_data field_next top new_node i n field_data_0 field_next_0 top_0 new_node_0 i_0 n_0 top_1 i_1 )
	)
))