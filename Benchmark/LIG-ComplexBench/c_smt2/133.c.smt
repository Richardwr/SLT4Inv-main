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
( declare-const head Int )
( declare-const head! Int )
( declare-const prev Int )
( declare-const prev! Int )
( declare-const curr Int )
( declare-const curr! Int )
( declare-const next Int )
( declare-const next! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const field_quot_0 ( Array Int Int ) )
( declare-const field_rem_0 ( Array Int Int ) )
( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const nodes_0 ( Array Int Int ) )
( declare-const head_0 Int )
( declare-const prev_0 Int )
( declare-const curr_0 Int )
( declare-const next_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const count_0 Int )
( declare-const i_1 Int )
( declare-const head_1 Int )
( declare-const prev_1 Int )
( declare-const curr_1 Int )
( declare-const count_1 Int )
( declare-const head_2 Int )

( define-fun inv-f( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( prev Int )( curr Int )( next Int )( n Int )( i Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( prev Int )( curr Int )( next Int )( n Int )( i Int )( count Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( prev_0 Int )( curr_0 Int )( next_0 Int )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( head_1 Int )( prev_1 Int )( curr_1 Int )( count_1 Int )( head_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = head_1 true )
		( = prev_1 true )
		( = curr_1 head_1 )
		( = count_1 0 )
		( = head_2 prev_1 )
		( = field_quot field_quot_0 )
		( = field_rem field_rem_0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = nodes nodes_0 )
		( = head head_2 )
		( = prev prev_1 )
		( = curr curr_1 )
		( = next next_0 )
		( = n n_0 )
		( = i i_1 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( prev Int )( curr Int )( next Int )( n Int )( i Int )( count Int )( field_quot! ( Array Int Int ) )( field_rem! ( Array Int Int ) )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( nodes! ( Array Int Int ) )( head! Int )( prev! Int )( curr! Int )( next! Int )( n! Int )( i! Int )( count! Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( prev_0 Int )( curr_0 Int )( next_0 Int )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( head_1 Int )( prev_1 Int )( curr_1 Int )( count_1 Int )( head_2 Int ) ) Bool
	( or
		( and
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = head! head )
			( = prev! prev )
			( = curr! curr )
			( = next! next )
			( = n! n )
			( = i! i )
			( = count! count )
		)
		( and
			( not ( = curr true ) )
			( = field_data! ( store field_data ( select nodes i ) i ) )
			( = field_next! ( store field_next ( select nodes i ) true ) )
			( = i! ( + i 1 ) )
			( = next! ( select field_next curr ) )
			( = field_next! ( store field_next curr prev ) )
			( = prev! curr )
			( = curr! next )
			( = count! ( + count 1 ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = nodes! nodes )
			( = head! head )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( prev Int )( curr Int )( next Int )( n Int )( i Int )( count Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( prev_0 Int )( curr_0 Int )( next_0 Int )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( head_1 Int )( prev_1 Int )( curr_1 Int )( count_1 Int )( head_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_quot field_quot )
				( = field_rem field_rem )
				( = field_data field_data )
				( = field_next field_next )
				( = nodes nodes )
				( = head head )
				( = prev prev )
				( = curr curr )
				( = next next )
				( = n n )
				( = i i )
				( = count count )
			)
		)
		( not
			( and
				( not ( not ( = curr true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_quot field_rem field_data field_next nodes head prev curr next n i count field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 prev_0 curr_0 next_0 n_0 i_0 count_0 i_1 head_1 prev_1 curr_1 count_1 head_2  )
		( inv-f field_quot field_rem field_data field_next nodes head prev curr next n i count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_quot field_rem field_data field_next nodes head prev curr next n i count )
			( trans-f field_quot field_rem field_data field_next nodes head prev curr next n i count field_quot! field_rem! field_data! field_next! nodes! head! prev! curr! next! n! i! count! field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 prev_0 curr_0 next_0 n_0 i_0 count_0 i_1 head_1 prev_1 curr_1 count_1 head_2 )
		)
		( inv-f field_quot! field_rem! field_data! field_next! nodes! head! prev! curr! next! n! i! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_quot field_rem field_data field_next nodes head prev curr next n i count  )
		( post-f field_quot field_rem field_data field_next nodes head prev curr next n i count field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 prev_0 curr_0 next_0 n_0 i_0 count_0 i_1 head_1 prev_1 curr_1 count_1 head_2 )
	)
))