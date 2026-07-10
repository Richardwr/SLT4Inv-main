(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const cur Int )
( declare-const cur! Int )
( declare-const prev Int )
( declare-const prev! Int )
( declare-const tmp Int )
( declare-const tmp! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const cur_0 Int )
( declare-const prev_0 Int )
( declare-const tmp_0 Int )
( declare-const count_0 Int )
( declare-const prev_1 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( cur Int )( prev Int )( tmp Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( cur Int )( prev Int )( tmp Int )( count Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( cur_0 Int )( prev_0 Int )( tmp_0 Int )( count_0 Int )( prev_1 Int )( count_1 Int ) ) Bool
	( and
		( not ( = cur_0 0 ) )
		( = prev_1 0 )
		( = count_1 0 )
		( >= count_1 1 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = cur cur_0 )
		( = prev prev_1 )
		( = tmp tmp_0 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( cur Int )( prev Int )( tmp Int )( count Int )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( cur! Int )( prev! Int )( tmp! Int )( count! Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( cur_0 Int )( prev_0 Int )( tmp_0 Int )( count_0 Int )( prev_1 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = field_data! field_data )
			( = field_next! field_next )
			( = cur! cur )
			( = prev! prev )
			( = tmp! tmp )
			( = count! count )
		)
		( and
			( not ( = cur 0 ) )
			( = tmp! ( select field_next cur ) )
			( = field_next! ( store field_next cur prev ) )
			( = prev! cur )
			( = cur! tmp )
			( = count! ( + count 1 ) )
			( = field_data! field_data )
		)
	)
)

( define-fun post-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( cur Int )( prev Int )( tmp Int )( count Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( cur_0 Int )( prev_0 Int )( tmp_0 Int )( count_0 Int )( prev_1 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_data field_data )
				( = field_next field_next )
				( = cur cur )
				( = prev prev )
				( = tmp tmp )
				( = count count )
			)
		)
		( not
			( and
				( not ( not ( = cur 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_data field_next cur prev tmp count field_data_0 field_next_0 cur_0 prev_0 tmp_0 count_0 prev_1 count_1  )
		( inv-f field_data field_next cur prev tmp count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_data field_next cur prev tmp count )
			( trans-f field_data field_next cur prev tmp count field_data! field_next! cur! prev! tmp! count! field_data_0 field_next_0 cur_0 prev_0 tmp_0 count_0 prev_1 count_1 )
		)
		( inv-f field_data! field_next! cur! prev! tmp! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_data field_next cur prev tmp count  )
		( post-f field_data field_next cur prev tmp count field_data_0 field_next_0 cur_0 prev_0 tmp_0 count_0 prev_1 count_1 )
	)
))