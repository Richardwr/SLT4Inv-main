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
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const count_even Int )
( declare-const count_even! Int )

( declare-const field_quot_0 ( Array Int Int ) )
( declare-const field_rem_0 ( Array Int Int ) )
( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const nodes_0 ( Array Int Int ) )
( declare-const head_0 Int )
( declare-const p_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const count_even_0 Int )
( declare-const i_1 Int )
( declare-const head_1 Int )
( declare-const p_1 Int )
( declare-const count_even_1 Int )

( define-fun inv-f( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( n Int )( i Int )( count_even Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( n Int )( i Int )( count_even Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( count_even_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( count_even_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = head_1 true )
		( = p_1 head_1 )
		( = count_even_1 0 )
		( = field_quot field_quot_0 )
		( = field_rem field_rem_0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = nodes nodes_0 )
		( = head head_1 )
		( = p p_1 )
		( = n n_0 )
		( = i i_1 )
		( = count_even count_even_1 )
	)
)

( define-fun trans-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( n Int )( i Int )( count_even Int )( field_quot! ( Array Int Int ) )( field_rem! ( Array Int Int ) )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( nodes! ( Array Int Int ) )( head! Int )( p! Int )( n! Int )( i! Int )( count_even! Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( count_even_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( count_even_1 Int ) ) Bool
	( or
		( and
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = head! head )
			( = p! p )
			( = n! n )
			( = i! i )
			( = count_even! count_even )
		)
		( and
			( not ( = p true ) )
			( = ( mod ( select field_data p ) 2 ) 0 )
			( = field_data! ( store field_data ( select nodes i ) ( * 2 i ) ) )
			( = field_next! ( store field_next ( select nodes i ) true ) )
			( = i! ( + i 1 ) )
			( = count_even! ( + count_even 1 ) )
			( = p! ( select field_next p ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = nodes! nodes )
			( = head! head )
			( = n! n )
		)
		( and
			( not ( = p true ) )
			( not ( = ( mod ( select field_data p ) 2 ) 0 ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = head! head )
			( = p! p )
			( = n! n )
			( = i! i )
			( = count_even! count_even )
		)
	)
)

( define-fun post-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( head Int )( p Int )( n Int )( i Int )( count_even Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( head_0 Int )( p_0 Int )( n_0 Int )( i_0 Int )( count_even_0 Int )( i_1 Int )( head_1 Int )( p_1 Int )( count_even_1 Int ) ) Bool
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
				( = n n )
				( = i i )
				( = count_even count_even )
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
		( pre-f field_quot field_rem field_data field_next nodes head p n i count_even field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 n_0 i_0 count_even_0 i_1 head_1 p_1 count_even_1  )
		( inv-f field_quot field_rem field_data field_next nodes head p n i count_even )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_quot field_rem field_data field_next nodes head p n i count_even )
			( trans-f field_quot field_rem field_data field_next nodes head p n i count_even field_quot! field_rem! field_data! field_next! nodes! head! p! n! i! count_even! field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 n_0 i_0 count_even_0 i_1 head_1 p_1 count_even_1 )
		)
		( inv-f field_quot! field_rem! field_data! field_next! nodes! head! p! n! i! count_even! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_quot field_rem field_data field_next nodes head p n i count_even  )
		( post-f field_quot field_rem field_data field_next nodes head p n i count_even field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 head_0 p_0 n_0 i_0 count_even_0 i_1 head_1 p_1 count_even_1 )
	)
))