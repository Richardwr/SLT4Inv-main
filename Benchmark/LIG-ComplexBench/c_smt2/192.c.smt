(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_id ( Array Int Int ) )
( declare-const field_id! ( Array Int Int ) )
( declare-const field_cost ( Array Int Int ) )
( declare-const field_cost! ( Array Int Int ) )
( declare-const field_processed ( Array Int Int ) )
( declare-const field_processed! ( Array Int Int ) )
( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const top Int )
( declare-const top! Int )
( declare-const total_score Int )
( declare-const total_score! Int )
( declare-const cur Int )
( declare-const cur! Int )

( declare-const field_id_0 ( Array Int Int ) )
( declare-const field_cost_0 ( Array Int Int ) )
( declare-const field_processed_0 ( Array Int Int ) )
( declare-const stack_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const top_0 Int )
( declare-const total_score_0 Int )
( declare-const cur_0 Int )
( declare-const i_1 Int )
( declare-const top_1 Int )
( declare-const total_score_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( field_id ( Array Int Int ) )( field_cost ( Array Int Int ) )( field_processed ( Array Int Int ) )( stack ( Array Int Int ) )( n Int )( i Int )( top Int )( total_score Int )( cur Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_id ( Array Int Int ) )( field_cost ( Array Int Int ) )( field_processed ( Array Int Int ) )( stack ( Array Int Int ) )( n Int )( i Int )( top Int )( total_score Int )( cur Int )( field_id_0 ( Array Int Int ) )( field_cost_0 ( Array Int Int ) )( field_processed_0 ( Array Int Int ) )( stack_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( total_score_0 Int )( cur_0 Int )( i_1 Int )( top_1 Int )( total_score_1 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = top_1 0 )
		( = total_score_1 0 )
		( = i_2 0 )
		( = field_id field_id_0 )
		( = field_cost field_cost_0 )
		( = field_processed field_processed_0 )
		( = stack stack_0 )
		( = n n_0 )
		( = i i_2 )
		( = top top_1 )
		( = total_score total_score_1 )
		( = cur cur_0 )
	)
)

( define-fun trans-f ( ( field_id ( Array Int Int ) )( field_cost ( Array Int Int ) )( field_processed ( Array Int Int ) )( stack ( Array Int Int ) )( n Int )( i Int )( top Int )( total_score Int )( cur Int )( field_id! ( Array Int Int ) )( field_cost! ( Array Int Int ) )( field_processed! ( Array Int Int ) )( stack! ( Array Int Int ) )( n! Int )( i! Int )( top! Int )( total_score! Int )( cur! Int )( field_id_0 ( Array Int Int ) )( field_cost_0 ( Array Int Int ) )( field_processed_0 ( Array Int Int ) )( stack_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( total_score_0 Int )( cur_0 Int )( i_1 Int )( top_1 Int )( total_score_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = field_id! field_id )
			( = field_cost! field_cost )
			( = field_processed! field_processed )
			( = stack! stack )
			( = n! n )
			( = i! i )
			( = top! top )
			( = total_score! total_score )
			( = cur! cur )
		)
		( and
			( < i n )
			( = field_id! ( store field_id ( select stack top ) i ) )
			( = field_cost! ( store field_cost ( select stack top ) 1 ) )
			( = field_processed! ( store field_processed ( select stack top ) 0 ) )
			( = top! ( + top 1 ) )
			( = i! ( + i 1 ) )
			( = top! ( - top 1 ) )
			( = cur! ( select stack top ) )
			( = total_score! ( + total_score true ) )
			( = field_processed! ( store field_processed ( select stack top ) 1 ) )
			( = i! ( + i 1 ) )
			( = stack! stack )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_id ( Array Int Int ) )( field_cost ( Array Int Int ) )( field_processed ( Array Int Int ) )( stack ( Array Int Int ) )( n Int )( i Int )( top Int )( total_score Int )( cur Int )( field_id_0 ( Array Int Int ) )( field_cost_0 ( Array Int Int ) )( field_processed_0 ( Array Int Int ) )( stack_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( total_score_0 Int )( cur_0 Int )( i_1 Int )( top_1 Int )( total_score_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_id field_id )
				( = field_cost field_cost )
				( = field_processed field_processed )
				( = stack stack )
				( = n n )
				( = i i )
				( = top top )
				( = total_score total_score )
				( = cur cur )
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
		( pre-f field_id field_cost field_processed stack n i top total_score cur field_id_0 field_cost_0 field_processed_0 stack_0 n_0 i_0 top_0 total_score_0 cur_0 i_1 top_1 total_score_1 i_2  )
		( inv-f field_id field_cost field_processed stack n i top total_score cur )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_id field_cost field_processed stack n i top total_score cur )
			( trans-f field_id field_cost field_processed stack n i top total_score cur field_id! field_cost! field_processed! stack! n! i! top! total_score! cur! field_id_0 field_cost_0 field_processed_0 stack_0 n_0 i_0 top_0 total_score_0 cur_0 i_1 top_1 total_score_1 i_2 )
		)
		( inv-f field_id! field_cost! field_processed! stack! n! i! top! total_score! cur! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_id field_cost field_processed stack n i top total_score cur  )
		( post-f field_id field_cost field_processed stack n i top total_score cur field_id_0 field_cost_0 field_processed_0 stack_0 n_0 i_0 top_0 total_score_0 cur_0 i_1 top_1 total_score_1 i_2 )
	)
))