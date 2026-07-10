(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_key ( Array Int Int ) )
( declare-const field_key! ( Array Int Int ) )
( declare-const field_value ( Array Int Int ) )
( declare-const field_value! ( Array Int Int ) )
( declare-const field_active ( Array Int Int ) )
( declare-const field_active! ( Array Int Int ) )
( declare-const input ( Array Int Int ) )
( declare-const input! ( Array Int Int ) )
( declare-const output ( Array Int Int ) )
( declare-const output! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const compact_ok Int )
( declare-const compact_ok! Int )

( declare-const field_key_0 ( Array Int Int ) )
( declare-const field_value_0 ( Array Int Int ) )
( declare-const field_active_0 ( Array Int Int ) )
( declare-const input_0 ( Array Int Int ) )
( declare-const output_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const k_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const k_1 Int )
( declare-const compact_ok_0 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_key ( Array Int Int ) )( field_value ( Array Int Int ) )( field_active ( Array Int Int ) )( input ( Array Int Int ) )( output ( Array Int Int ) )( n Int )( i Int )( k Int )( compact_ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_key ( Array Int Int ) )( field_value ( Array Int Int ) )( field_active ( Array Int Int ) )( input ( Array Int Int ) )( output ( Array Int Int ) )( n Int )( i Int )( k Int )( field_key_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( field_active_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( output_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( i_1 Int )( i_2 Int )( k_1 Int )( compact_ok_0 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = k_1 0 )
		( = compact_ok_0 1 )
		( = i_3 0 )
		( = field_key field_key_0 )
		( = field_value field_value_0 )
		( = field_active field_active_0 )
		( = input input_0 )
		( = output output_0 )
		( = n n_0 )
		( = i i_3 )
		( = k k_1 )
	)
)

( define-fun trans-f ( ( field_key ( Array Int Int ) )( field_value ( Array Int Int ) )( field_active ( Array Int Int ) )( input ( Array Int Int ) )( output ( Array Int Int ) )( n Int )( i Int )( k Int )( compact_ok Int )( field_key! ( Array Int Int ) )( field_value! ( Array Int Int ) )( field_active! ( Array Int Int ) )( input! ( Array Int Int ) )( output! ( Array Int Int ) )( n! Int )( i! Int )( k! Int )( compact_ok! Int )( field_key_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( field_active_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( output_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( i_1 Int )( i_2 Int )( k_1 Int )( compact_ok_0 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_key! field_key )
			( = field_value! field_value )
			( = field_active! field_active )
			( = input! input )
			( = output! output )
			( = n! n )
			( = i! i )
			( = k! k )
			( = compact_ok! compact_ok )
		)
		( and
			( < i k )
			( = ( select field_active ( select output i ) ) 0 )
			( = field_key! ( store field_key ( select input i ) i ) )
			( = field_value! ( store field_value ( select input i ) ( + i 10 ) ) )
			( = field_active! ( store field_active ( select input i ) true ) )
			( = i! ( + i 1 ) )
			( = output! ( store output k ( select input i ) ) )
			( = k! ( + k 1 ) )
			( = i! ( + i 1 ) )
			( = compact_ok! 0 )
			( = i! ( + i 1 ) )
			( = input! input )
			( = n! n )
		)
		( and
			( < i k )
			( not ( = ( select field_active ( select output i ) ) 0 ) )
			( = field_key! field_key )
			( = field_value! field_value )
			( = field_active! field_active )
			( = input! input )
			( = output! output )
			( = n! n )
			( = i! i )
			( = k! k )
			( = compact_ok! compact_ok )
		)
	)
)

( define-fun post-f ( ( field_key ( Array Int Int ) )( field_value ( Array Int Int ) )( field_active ( Array Int Int ) )( input ( Array Int Int ) )( output ( Array Int Int ) )( n Int )( i Int )( k Int )( compact_ok Int )( field_key_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( field_active_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( output_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( i_1 Int )( i_2 Int )( k_1 Int )( compact_ok_0 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_key field_key )
				( = field_value field_value )
				( = field_active field_active )
				( = input input )
				( = output output )
				( = n n )
				( = i i )
				( = k k )
				( = compact_ok compact_ok )
			)
		)
		( not
			( and
				( not ( < i k ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_key field_value field_active input output n i k compact_ok field_key_0 field_value_0 field_active_0 input_0 output_0 n_0 i_0 k_0 i_1 i_2 k_1 compact_ok_0 i_3  )
		( inv-f field_key field_value field_active input output n i k compact_ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_key field_value field_active input output n i k compact_ok )
			( trans-f field_key field_value field_active input output n i k compact_ok field_key! field_value! field_active! input! output! n! i! k! compact_ok! field_key_0 field_value_0 field_active_0 input_0 output_0 n_0 i_0 k_0 i_1 i_2 k_1 compact_ok_0 i_3 )
		)
		( inv-f field_key! field_value! field_active! input! output! n! i! k! compact_ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_key field_value field_active input output n i k compact_ok  )
		( post-f field_key field_value field_active input output n i k compact_ok field_key_0 field_value_0 field_active_0 input_0 output_0 n_0 i_0 k_0 i_1 i_2 k_1 compact_ok_0 i_3 )
	)
))