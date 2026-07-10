(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_quot ( Array Int Int ) )
( declare-const field_quot! ( Array Int Int ) )
( declare-const field_rem ( Array Int Int ) )
( declare-const field_rem! ( Array Int Int ) )
( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const nodes ( Array Int Int ) )
( declare-const nodes! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const p Int )
( declare-const p! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const push_count Int )
( declare-const push_count! Int )
( declare-const pop_count Int )
( declare-const pop_count! Int )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const field_quot_0 ( Array Int Int ) )
( declare-const field_rem_0 ( Array Int Int ) )
( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const nodes_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const p_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const push_count_0 Int )
( declare-const pop_count_0 Int )
( declare-const sum_0 Int )
( declare-const top_1 Int )
( declare-const i_1 Int )
( declare-const push_count_1 Int )
( declare-const pop_count_1 Int )
( declare-const sum_1 Int )
( declare-const p_1 Int )

( define-fun inv-f( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( top Int )( p Int )( n Int )( i Int )( push_count Int )( pop_count Int )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( top Int )( p Int )( n Int )( i Int )( push_count Int )( pop_count Int )( sum Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( top_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( push_count_0 Int )( pop_count_0 Int )( sum_0 Int )( top_1 Int )( i_1 Int )( push_count_1 Int )( pop_count_1 Int )( sum_1 Int )( p_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = top_1 true )
		( = i_1 0 )
		( = push_count_1 0 )
		( = pop_count_1 0 )
		( = sum_1 0 )
		( = p_1 top_1 )
		( = field_quot field_quot_0 )
		( = field_rem field_rem_0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = nodes nodes_0 )
		( = top top_1 )
		( = p p_1 )
		( = n n_0 )
		( = i i_1 )
		( = push_count push_count_1 )
		( = pop_count pop_count_1 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( top Int )( p Int )( n Int )( i Int )( push_count Int )( pop_count Int )( sum Int )( field_quot! ( Array Int Int ) )( field_rem! ( Array Int Int ) )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( nodes! ( Array Int Int ) )( top! Int )( p! Int )( n! Int )( i! Int )( push_count! Int )( pop_count! Int )( sum! Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( top_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( push_count_0 Int )( pop_count_0 Int )( sum_0 Int )( top_1 Int )( i_1 Int )( push_count_1 Int )( pop_count_1 Int )( sum_1 Int )( p_1 Int ) ) Bool
	( or
		( and
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = top! top )
			( = p! p )
			( = n! n )
			( = i! i )
			( = push_count! push_count )
			( = pop_count! pop_count )
			( = sum! sum )
		)
		( and
			( not ( = p true ) )
			( = field_data! ( store field_data ( select nodes i ) true ) )
			( = field_next! ( store field_next ( select nodes i ) top ) )
			( = top! 0 )
			( = push_count! ( + push_count 1 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select field_data p ) ) )
			( = pop_count! ( + pop_count 1 ) )
			( = p! ( select field_next p ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = nodes! nodes )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( top Int )( p Int )( n Int )( i Int )( push_count Int )( pop_count Int )( sum Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( top_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( push_count_0 Int )( pop_count_0 Int )( sum_0 Int )( top_1 Int )( i_1 Int )( push_count_1 Int )( pop_count_1 Int )( sum_1 Int )( p_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_quot field_quot )
				( = field_rem field_rem )
				( = field_data field_data )
				( = field_next field_next )
				( = nodes nodes )
				( = top top )
				( = p p )
				( = n n )
				( = i i )
				( = push_count push_count )
				( = pop_count pop_count )
				( = sum sum )
			)
		)
		( not
			( and
				( not ( not ( = p true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 top_0 p_0 n_0 i_0 push_count_0 pop_count_0 sum_0 top_1 i_1 push_count_1 pop_count_1 sum_1 p_1  )
		( inv-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum )
			( trans-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum field_quot! field_rem! field_data! field_next! nodes! top! p! n! i! push_count! pop_count! sum! field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 top_0 p_0 n_0 i_0 push_count_0 pop_count_0 sum_0 top_1 i_1 push_count_1 pop_count_1 sum_1 p_1 )
		)
		( inv-f field_quot! field_rem! field_data! field_next! nodes! top! p! n! i! push_count! pop_count! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum  )
		( post-f field_quot field_rem field_data field_next nodes top p n i push_count pop_count sum field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 top_0 p_0 n_0 i_0 push_count_0 pop_count_0 sum_0 top_1 i_1 push_count_1 pop_count_1 sum_1 p_1 )
	)
))