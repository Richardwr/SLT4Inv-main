(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const head Int )
( declare-const head! Int )
( declare-const curr Int )
( declare-const curr! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const head_0 Int )
( declare-const curr_0 Int )
( declare-const count_0 Int )
( declare-const count_1 Int )
( declare-const curr_1 Int )

( define-fun inv-f( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( curr Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( curr Int )( count Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( curr_0 Int )( count_0 Int )( count_1 Int )( curr_1 Int ) ) Bool
	( and
		( not ( = head_0 0 ) )
		( = count_1 0 )
		( = curr_1 head_0 )
		( >= count_1 0 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = head head_0 )
		( = curr curr_1 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( curr Int )( count Int )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( head! Int )( curr! Int )( count! Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( curr_0 Int )( count_0 Int )( count_1 Int )( curr_1 Int ) ) Bool
	( or
		( and
			( = field_data! field_data )
			( = field_next! field_next )
			( = head! head )
			( = curr! curr )
			( = count! count )
		)
		( and
			( not ( = curr 0 ) )
			( = count! ( + count 1 ) )
			( = curr! ( select field_next curr ) )
			( = field_data! field_data )
			( = field_next! field_next )
			( = head! head )
		)
	)
)

( define-fun post-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( curr Int )( count Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( curr_0 Int )( count_0 Int )( count_1 Int )( curr_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_data field_data )
				( = field_next field_next )
				( = head head )
				( = curr curr )
				( = count count )
			)
		)
		( not
			( and
				( not ( not ( = curr 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_data field_next head curr count field_data_0 field_next_0 head_0 curr_0 count_0 count_1 curr_1  )
		( inv-f field_data field_next head curr count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_data field_next head curr count )
			( trans-f field_data field_next head curr count field_data! field_next! head! curr! count! field_data_0 field_next_0 head_0 curr_0 count_0 count_1 curr_1 )
		)
		( inv-f field_data! field_next! head! curr! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_data field_next head curr count  )
		( post-f field_data field_next head curr count field_data_0 field_next_0 head_0 curr_0 count_0 count_1 curr_1 )
	)
))