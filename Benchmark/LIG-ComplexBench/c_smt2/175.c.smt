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
( declare-const p Int )
( declare-const p! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const field_quot_0 ( Array Int Int ) )
( declare-const field_rem_0 ( Array Int Int ) )
( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const nodes_0 ( Array Int Int ) )
( declare-const head_0 Int )
( declare-const p_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const head_1 Int )
( declare-const p_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( a ( Array Int Int ) )( n Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( a ( Array Int Int ) )( n Int )( i Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = head_1 true )
		( = p_1 head_1 )
		( = i_2 0 )
		( = field_quot field_quot_0 )
		( = field_rem field_rem_0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = nodes nodes_0 )
		( = head head_1 )
		( = p p_1 )
		( = a a_0 )
		( = n n_0 )
		( = i i_2 )
	)
)

( define-fun trans-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( a ( Array Int Int ) )( n Int )( i Int )( field_quot! ( Array Int Int ) )( field_rem! ( Array Int Int ) )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( nodes! ( Array Int Int ) )( head! Int )( p! Int )( a! ( Array Int Int ) )( n! Int )( i! Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = head! head )
			( = p! p )
			( = a! a )
			( = n! n )
			( = i! i )
		)
		( and
			( not ( = p true ) )
			( = field_data! ( store field_data ( select nodes i ) i ) )
			( = field_next! ( store field_next ( select nodes i ) true ) )
			( = i! ( + i 1 ) )
			( = a! ( store a i ( select field_data p ) ) )
			( = p! ( select field_next p ) )
			( = i! ( + i 1 ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = nodes! nodes )
			( = head! head )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( a ( Array Int Int ) )( n Int )( i Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_quot field_quot )
				( = field_rem field_rem )
				( = field_data field_data )
				( = field_next field_next )
				( = nodes nodes )
				( = head head )
				( = p p )
				( = a a )
				( = n n )
				( = i i )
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
		( pre-f field_quot field_rem field_data field_next nodes head p a n i field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 a_0 n_0 i_0 i_1 head_1 p_1 i_2  )
		( inv-f field_quot field_rem field_data field_next nodes head p a n i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_quot field_rem field_data field_next nodes head p a n i )
			( trans-f field_quot field_rem field_data field_next nodes head p a n i field_quot! field_rem! field_data! field_next! nodes! head! p! a! n! i! field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 a_0 n_0 i_0 i_1 head_1 p_1 i_2 )
		)
		( inv-f field_quot! field_rem! field_data! field_next! nodes! head! p! a! n! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_quot field_rem field_data field_next nodes head p a n i  )
		( post-f field_quot field_rem field_data field_next nodes head p a n i field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 a_0 n_0 i_0 i_1 head_1 p_1 i_2 )
	)
))