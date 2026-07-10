(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_out_degree ( Array Int Int ) )
( declare-const field_out_degree! ( Array Int Int ) )
( declare-const field_edge_count ( Array Int Int ) )
( declare-const field_edge_count! ( Array Int Int ) )
( declare-const field_symmetric ( Array Int Int ) )
( declare-const field_symmetric! ( Array Int Int ) )
( declare-const adj ( Array Int Int ) )
( declare-const adj! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const info Int )
( declare-const info! Int )

( declare-const field_out_degree_0 ( Array Int Int ) )
( declare-const field_edge_count_0 ( Array Int Int ) )
( declare-const field_symmetric_0 ( Array Int Int ) )
( declare-const adj_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const info_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const i_2 Int )
( declare-const field_edge_count_1 ( Array Int Int ) )
( declare-const field_symmetric_1 ( Array Int Int ) )
( declare-const i_3 Int )
( declare-const i_4 Int )

( define-fun inv-f( ( field_out_degree ( Array Int Int ) )( field_edge_count ( Array Int Int ) )( field_symmetric ( Array Int Int ) )( adj ( Array Int Int ) )( n Int )( i Int )( j Int )( info Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_out_degree ( Array Int Int ) )( field_edge_count ( Array Int Int ) )( field_symmetric ( Array Int Int ) )( adj ( Array Int Int ) )( n Int )( i Int )( j Int )( info Int )( field_out_degree_0 ( Array Int Int ) )( field_edge_count_0 ( Array Int Int ) )( field_symmetric_0 ( Array Int Int ) )( adj_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( info_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( field_edge_count_1 ( Array Int Int ) )( field_symmetric_1 ( Array Int Int ) )( i_3 Int )( i_4 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( = i_1 0 )
		( = j_1 0 )
		( = i_2 0 )
		( = field_edge_count_1 ( store field_edge_count_0 info_0 0 ) )
		( = field_symmetric_1 ( store field_symmetric_0 info_0 1 ) )
		( = i_3 0 )
		( = i_4 0 )
		( = field_out_degree field_out_degree_0 )
		( = field_edge_count field_edge_count_1 )
		( = field_symmetric field_symmetric_1 )
		( = adj adj_0 )
		( = n n_0 )
		( = i i_4 )
		( = j j_1 )
		( = info info_0 )
	)
)

( define-fun trans-f ( ( field_out_degree ( Array Int Int ) )( field_edge_count ( Array Int Int ) )( field_symmetric ( Array Int Int ) )( adj ( Array Int Int ) )( n Int )( i Int )( j Int )( info Int )( field_out_degree! ( Array Int Int ) )( field_edge_count! ( Array Int Int ) )( field_symmetric! ( Array Int Int ) )( adj! ( Array Int Int ) )( n! Int )( i! Int )( j! Int )( info! Int )( field_out_degree_0 ( Array Int Int ) )( field_edge_count_0 ( Array Int Int ) )( field_symmetric_0 ( Array Int Int ) )( adj_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( info_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( field_edge_count_1 ( Array Int Int ) )( field_symmetric_1 ( Array Int Int ) )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( and
			( = field_out_degree! field_out_degree )
			( = field_edge_count! field_edge_count )
			( = field_symmetric! field_symmetric )
			( = adj! adj )
			( = n! n )
			( = i! i )
			( = j! j )
			( = info! info )
		)
		( and
			( < i n )
			( not ( = ( select ( select adj i ) j ) ( select ( select adj j ) i ) ) )
			( = None! ( store None j true ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = None! ( store None i 0 ) )
			( = i! ( + i 1 ) )
			( = j! 0 )
			( = None! ( store None i ( + ( select ( select field_out_degree info ) i ) 1 ) ) )
			( = field_edge_count! ( store field_edge_count info ( + ( select field_edge_count info ) 1 ) ) )
			( = field_symmetric! ( store field_symmetric info 0 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = field_out_degree! field_out_degree )
			( = adj! adj )
			( = n! n )
			( = info! info )
		)
		( and
			( < i n )
			( not ( not ( = ( select ( select adj i ) j ) ( select ( select adj j ) i ) ) ) )
			( = field_out_degree! field_out_degree )
			( = field_edge_count! field_edge_count )
			( = field_symmetric! field_symmetric )
			( = adj! adj )
			( = n! n )
			( = i! i )
			( = j! j )
			( = info! info )
		)
	)
)

( define-fun post-f ( ( field_out_degree ( Array Int Int ) )( field_edge_count ( Array Int Int ) )( field_symmetric ( Array Int Int ) )( adj ( Array Int Int ) )( n Int )( i Int )( j Int )( info Int )( field_out_degree_0 ( Array Int Int ) )( field_edge_count_0 ( Array Int Int ) )( field_symmetric_0 ( Array Int Int ) )( adj_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( info_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( field_edge_count_1 ( Array Int Int ) )( field_symmetric_1 ( Array Int Int ) )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( not
			( and
				( = field_out_degree field_out_degree )
				( = field_edge_count field_edge_count )
				( = field_symmetric field_symmetric )
				( = adj adj )
				( = n n )
				( = i i )
				( = j j )
				( = info info )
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
		( pre-f field_out_degree field_edge_count field_symmetric adj n i j info field_out_degree_0 field_edge_count_0 field_symmetric_0 adj_0 n_0 i_0 j_0 info_0 i_1 j_1 i_2 field_edge_count_1 field_symmetric_1 i_3 i_4  )
		( inv-f field_out_degree field_edge_count field_symmetric adj n i j info )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_out_degree field_edge_count field_symmetric adj n i j info )
			( trans-f field_out_degree field_edge_count field_symmetric adj n i j info field_out_degree! field_edge_count! field_symmetric! adj! n! i! j! info! field_out_degree_0 field_edge_count_0 field_symmetric_0 adj_0 n_0 i_0 j_0 info_0 i_1 j_1 i_2 field_edge_count_1 field_symmetric_1 i_3 i_4 )
		)
		( inv-f field_out_degree! field_edge_count! field_symmetric! adj! n! i! j! info! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_out_degree field_edge_count field_symmetric adj n i j info  )
		( post-f field_out_degree field_edge_count field_symmetric adj n i j info field_out_degree_0 field_edge_count_0 field_symmetric_0 adj_0 n_0 i_0 j_0 info_0 i_1 j_1 i_2 field_edge_count_1 field_symmetric_1 i_3 i_4 )
	)
))