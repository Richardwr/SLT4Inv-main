(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_coef ( Array Int Int ) )
( declare-const field_coef! ( Array Int Int ) )
( declare-const field_degree ( Array Int Int ) )
( declare-const field_degree! ( Array Int Int ) )
( declare-const p Int )
( declare-const p! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const value Int )
( declare-const value! Int )
( declare-const abs_value Int )
( declare-const abs_value! Int )

( declare-const field_coef_0 ( Array Int Int ) )
( declare-const field_degree_0 ( Array Int Int ) )
( declare-const p_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const x_0 Int )
( declare-const field_degree_1 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const value_0 Int )
( declare-const abs_value_0 Int )

( define-fun inv-f( ( field_coef ( Array Int Int ) )( field_degree ( Array Int Int ) )( p Int )( n Int )( i Int )( x Int )( value Int )( abs_value Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_coef ( Array Int Int ) )( field_degree ( Array Int Int ) )( p Int )( n Int )( i Int )( x Int )( field_coef_0 ( Array Int Int ) )( field_degree_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( x_0 Int )( field_degree_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( value_0 Int )( abs_value_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( >= x_0 0 )
		( <= x_0 2 )
		( = field_degree_1 ( store field_degree_0 p_0 n_0 ) )
		( = i_1 0 )
		( = i_2 n_0 )
		( = value_0 0 )
		( = abs_value_0 value_0 )
		( = field_coef field_coef_0 )
		( = field_degree field_degree_1 )
		( = p p_0 )
		( = n n_0 )
		( = i i_2 )
		( = x x_0 )
	)
)

( define-fun trans-f ( ( field_coef ( Array Int Int ) )( field_degree ( Array Int Int ) )( p Int )( n Int )( i Int )( x Int )( value Int )( abs_value Int )( field_coef! ( Array Int Int ) )( field_degree! ( Array Int Int ) )( p! Int )( n! Int )( i! Int )( x! Int )( value! Int )( abs_value! Int )( field_coef_0 ( Array Int Int ) )( field_degree_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( x_0 Int )( field_degree_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( value_0 Int )( abs_value_0 Int ) ) Bool
	( or
		( and
			( = field_coef! field_coef )
			( = field_degree! field_degree )
			( = p! p )
			( = n! n )
			( = i! i )
			( = x! x )
			( = value! value )
			( = abs_value! abs_value )
		)
		( and
			( >= i 0 )
			( = None! ( store None i 1 ) )
			( = i! ( + i 1 ) )
			( = value! true )
			( = i! ( - i 1 ) )
			( = field_coef! field_coef )
			( = field_degree! field_degree )
			( = p! p )
			( = n! n )
			( = x! x )
			( = abs_value! abs_value )
		)
	)
)

( define-fun post-f ( ( field_coef ( Array Int Int ) )( field_degree ( Array Int Int ) )( p Int )( n Int )( i Int )( x Int )( value Int )( abs_value Int )( field_coef_0 ( Array Int Int ) )( field_degree_0 ( Array Int Int ) )( p_0 Int )( n_0 Int )( i_0 Int )( x_0 Int )( field_degree_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( value_0 Int )( abs_value_0 Int ) ) Bool
	( or
		( not
			( and
				( = field_coef field_coef )
				( = field_degree field_degree )
				( = p p )
				( = n n )
				( = i i )
				( = x x )
				( = value value )
				( = abs_value abs_value )
			)
		)
		( not
			( and
				( not ( >= i 0 ) )
				( < abs_value 0 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_coef field_degree p n i x value abs_value field_coef_0 field_degree_0 p_0 n_0 i_0 x_0 field_degree_1 i_1 i_2 value_0 abs_value_0  )
		( inv-f field_coef field_degree p n i x value abs_value )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_coef field_degree p n i x value abs_value )
			( trans-f field_coef field_degree p n i x value abs_value field_coef! field_degree! p! n! i! x! value! abs_value! field_coef_0 field_degree_0 p_0 n_0 i_0 x_0 field_degree_1 i_1 i_2 value_0 abs_value_0 )
		)
		( inv-f field_coef! field_degree! p! n! i! x! value! abs_value! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_coef field_degree p n i x value abs_value  )
		( post-f field_coef field_degree p n i x value abs_value field_coef_0 field_degree_0 p_0 n_0 i_0 x_0 field_degree_1 i_1 i_2 value_0 abs_value_0 )
	)
))