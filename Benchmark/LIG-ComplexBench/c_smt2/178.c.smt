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
( declare-const p Int )
( declare-const p! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const even_sum Int )
( declare-const even_sum! Int )
( declare-const odd_sum Int )
( declare-const odd_sum! Int )

( declare-const field_quot_0 ( Array Int Int ) )
( declare-const field_rem_0 ( Array Int Int ) )
( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const nodes_0 ( Array Int Int ) )
( declare-const p_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const even_sum_0 Int )
( declare-const odd_sum_0 Int )
( declare-const i_1 Int )
( declare-const p_1 Int )
( declare-const even_sum_1 Int )
( declare-const odd_sum_1 Int )

( define-fun inv-f( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( p Int )( n Int )( i Int )( even_sum Int )( odd_sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( p Int )( n Int )( i Int )( even_sum Int )( odd_sum Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( even_sum_0 Int )( odd_sum_0 Int )( i_1 Int )( p_1 Int )( even_sum_1 Int )( odd_sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = p_1 true )
		( = even_sum_1 0 )
		( = odd_sum_1 0 )
		( = field_quot field_quot_0 )
		( = field_rem field_rem_0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = nodes nodes_0 )
		( = p p_1 )
		( = n n_0 )
		( = i i_1 )
		( = even_sum even_sum_1 )
		( = odd_sum odd_sum_1 )
	)
)

( define-fun trans-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( p Int )( n Int )( i Int )( even_sum Int )( odd_sum Int )( field_quot! ( Array Int Int ) )( field_rem! ( Array Int Int ) )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( nodes! ( Array Int Int ) )( p! Int )( n! Int )( i! Int )( even_sum! Int )( odd_sum! Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( even_sum_0 Int )( odd_sum_0 Int )( i_1 Int )( p_1 Int )( even_sum_1 Int )( odd_sum_1 Int ) ) Bool
	( or
		( and
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = field_data! field_data )
			( = field_next! field_next )
			( = nodes! nodes )
			( = p! p )
			( = n! n )
			( = i! i )
			( = even_sum! even_sum )
			( = odd_sum! odd_sum )
		)
		( and
			( not ( = p true ) )
			( = ( mod ( select field_data p ) 2 ) 0 )
			( = field_data! ( store field_data ( select nodes i ) i ) )
			( = field_next! ( store field_next ( select nodes i ) true ) )
			( = i! ( + i 1 ) )
			( = even_sum! ( + even_sum ( select field_data p ) ) )
			( = odd_sum! ( + odd_sum ( select field_data p ) ) )
			( = p! ( select field_next p ) )
			( = field_quot! field_quot )
			( = field_rem! field_rem )
			( = nodes! nodes )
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
			( = p! p )
			( = n! n )
			( = i! i )
			( = even_sum! even_sum )
			( = odd_sum! odd_sum )
		)
	)
)

( define-fun post-f ( ( field_quot ( Array Int Int ) )( field_rem ( Array Int Int ) )( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( nodes ( Array Int Int ) )( p Int )( n Int )( i Int )( even_sum Int )( odd_sum Int )( field_quot_0 ( Array Int Int ) )( field_rem_0 ( Array Int Int ) )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( nodes_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( even_sum_0 Int )( odd_sum_0 Int )( i_1 Int )( p_1 Int )( even_sum_1 Int )( odd_sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_quot field_quot )
				( = field_rem field_rem )
				( = field_data field_data )
				( = field_next field_next )
				( = nodes nodes )
				( = p p )
				( = n n )
				( = i i )
				( = even_sum even_sum )
				( = odd_sum odd_sum )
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
		( pre-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 p_0 n_0 i_0 even_sum_0 odd_sum_0 i_1 p_1 even_sum_1 odd_sum_1  )
		( inv-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum )
			( trans-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum field_quot! field_rem! field_data! field_next! nodes! p! n! i! even_sum! odd_sum! field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 p_0 n_0 i_0 even_sum_0 odd_sum_0 i_1 p_1 even_sum_1 odd_sum_1 )
		)
		( inv-f field_quot! field_rem! field_data! field_next! nodes! p! n! i! even_sum! odd_sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum  )
		( post-f field_quot field_rem field_data field_next nodes p n i even_sum odd_sum field_quot_0 field_rem_0 field_data_0 field_next_0 nodes_0 p_0 n_0 i_0 even_sum_0 odd_sum_0 i_1 p_1 even_sum_1 odd_sum_1 )
	)
))