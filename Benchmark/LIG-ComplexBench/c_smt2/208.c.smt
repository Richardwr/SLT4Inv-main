(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_state ( Array Int Int ) )
( declare-const field_state! ( Array Int Int ) )
( declare-const field_transitions ( Array Int Int ) )
( declare-const field_transitions! ( Array Int Int ) )
( declare-const field_error ( Array Int Int ) )
( declare-const field_error! ( Array Int Int ) )
( declare-const input ( Array Int Int ) )
( declare-const input! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const sm Int )
( declare-const sm! Int )
( declare-const positive_count Int )
( declare-const positive_count! Int )
( declare-const zero_count Int )
( declare-const zero_count! Int )

( declare-const field_state_0 ( Array Int Int ) )
( declare-const field_transitions_0 ( Array Int Int ) )
( declare-const field_error_0 ( Array Int Int ) )
( declare-const input_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const sm_0 Int )
( declare-const positive_count_0 Int )
( declare-const zero_count_0 Int )
( declare-const i_1 Int )
( declare-const field_state_1 ( Array Int Int ) )
( declare-const field_transitions_1 ( Array Int Int ) )
( declare-const field_error_1 ( Array Int Int ) )
( declare-const positive_count_1 Int )
( declare-const zero_count_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( field_state ( Array Int Int ) )( field_transitions ( Array Int Int ) )( field_error ( Array Int Int ) )( input ( Array Int Int ) )( n Int )( i Int )( sm Int )( positive_count Int )( zero_count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_state ( Array Int Int ) )( field_transitions ( Array Int Int ) )( field_error ( Array Int Int ) )( input ( Array Int Int ) )( n Int )( i Int )( sm Int )( positive_count Int )( zero_count Int )( field_state_0 ( Array Int Int ) )( field_transitions_0 ( Array Int Int ) )( field_error_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sm_0 Int )( positive_count_0 Int )( zero_count_0 Int )( i_1 Int )( field_state_1 ( Array Int Int ) )( field_transitions_1 ( Array Int Int ) )( field_error_1 ( Array Int Int ) )( positive_count_1 Int )( zero_count_1 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = field_state_1 ( store field_state_0 sm_0 0 ) )
		( = field_transitions_1 ( store field_transitions_0 sm_0 0 ) )
		( = field_error_1 ( store field_error_0 sm_0 0 ) )
		( = positive_count_1 0 )
		( = zero_count_1 0 )
		( = i_2 0 )
		( = field_state field_state_1 )
		( = field_transitions field_transitions_1 )
		( = field_error field_error_1 )
		( = input input_0 )
		( = n n_0 )
		( = i i_2 )
		( = sm sm_0 )
		( = positive_count positive_count_1 )
		( = zero_count zero_count_1 )
	)
)

( define-fun trans-f ( ( field_state ( Array Int Int ) )( field_transitions ( Array Int Int ) )( field_error ( Array Int Int ) )( input ( Array Int Int ) )( n Int )( i Int )( sm Int )( positive_count Int )( zero_count Int )( field_state! ( Array Int Int ) )( field_transitions! ( Array Int Int ) )( field_error! ( Array Int Int ) )( input! ( Array Int Int ) )( n! Int )( i! Int )( sm! Int )( positive_count! Int )( zero_count! Int )( field_state_0 ( Array Int Int ) )( field_transitions_0 ( Array Int Int ) )( field_error_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sm_0 Int )( positive_count_0 Int )( zero_count_0 Int )( i_1 Int )( field_state_1 ( Array Int Int ) )( field_transitions_1 ( Array Int Int ) )( field_error_1 ( Array Int Int ) )( positive_count_1 Int )( zero_count_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = field_state! field_state )
			( = field_transitions! field_transitions )
			( = field_error! field_error )
			( = input! input )
			( = n! n )
			( = i! i )
			( = sm! sm )
			( = positive_count! positive_count )
			( = zero_count! zero_count )
		)
		( and
			( < i n )
			( < ( select field_state sm ) 0 )
			( = input! ( store input i 1 ) )
			( = i! ( + i 1 ) )
			( = positive_count! ( + positive_count 1 ) )
			( = zero_count! ( + zero_count 1 ) )
			( = field_state! ( store field_state sm true ) )
			( = field_transitions! ( store field_transitions sm ( + ( select field_transitions sm ) 1 ) ) )
			( = field_error! ( store field_error sm 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = sm! sm )
		)
		( and
			( < i n )
			( not ( < ( select field_state sm ) 0 ) )
			( = field_state! field_state )
			( = field_transitions! field_transitions )
			( = field_error! field_error )
			( = input! input )
			( = n! n )
			( = i! i )
			( = sm! sm )
			( = positive_count! positive_count )
			( = zero_count! zero_count )
		)
	)
)

( define-fun post-f ( ( field_state ( Array Int Int ) )( field_transitions ( Array Int Int ) )( field_error ( Array Int Int ) )( input ( Array Int Int ) )( n Int )( i Int )( sm Int )( positive_count Int )( zero_count Int )( field_state_0 ( Array Int Int ) )( field_transitions_0 ( Array Int Int ) )( field_error_0 ( Array Int Int ) )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( sm_0 Int )( positive_count_0 Int )( zero_count_0 Int )( i_1 Int )( field_state_1 ( Array Int Int ) )( field_transitions_1 ( Array Int Int ) )( field_error_1 ( Array Int Int ) )( positive_count_1 Int )( zero_count_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_state field_state )
				( = field_transitions field_transitions )
				( = field_error field_error )
				( = input input )
				( = n n )
				( = i i )
				( = sm sm )
				( = positive_count positive_count )
				( = zero_count zero_count )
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
		( pre-f field_state field_transitions field_error input n i sm positive_count zero_count field_state_0 field_transitions_0 field_error_0 input_0 n_0 i_0 sm_0 positive_count_0 zero_count_0 i_1 field_state_1 field_transitions_1 field_error_1 positive_count_1 zero_count_1 i_2  )
		( inv-f field_state field_transitions field_error input n i sm positive_count zero_count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_state field_transitions field_error input n i sm positive_count zero_count )
			( trans-f field_state field_transitions field_error input n i sm positive_count zero_count field_state! field_transitions! field_error! input! n! i! sm! positive_count! zero_count! field_state_0 field_transitions_0 field_error_0 input_0 n_0 i_0 sm_0 positive_count_0 zero_count_0 i_1 field_state_1 field_transitions_1 field_error_1 positive_count_1 zero_count_1 i_2 )
		)
		( inv-f field_state! field_transitions! field_error! input! n! i! sm! positive_count! zero_count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_state field_transitions field_error input n i sm positive_count zero_count  )
		( post-f field_state field_transitions field_error input n i sm positive_count zero_count field_state_0 field_transitions_0 field_error_0 input_0 n_0 i_0 sm_0 positive_count_0 zero_count_0 i_1 field_state_1 field_transitions_1 field_error_1 positive_count_1 zero_count_1 i_2 )
	)
))