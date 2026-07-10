(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const head Int )
( declare-const head! Int )
( declare-const cur Int )
( declare-const cur! Int )
( declare-const len Int )
( declare-const len! Int )

( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const head_0 Int )
( declare-const cur_0 Int )
( declare-const len_0 Int )
( declare-const len_1 Int )
( declare-const cur_1 Int )

( define-fun inv-f( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( cur Int )( len Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( cur Int )( len Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( cur_0 Int )( len_0 Int )( len_1 Int )( cur_1 Int ) ) Bool
	( and
		( not ( = head_0 0 ) )
		( = len_1 0 )
		( = cur_1 head_0 )
		( >= len_1 1 )
		( = field_data field_data_0 )
		( = field_next field_next_0 )
		( = head head_0 )
		( = cur cur_1 )
		( = len len_1 )
	)
)

( define-fun trans-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( cur Int )( len Int )( field_data! ( Array Int Int ) )( field_next! ( Array Int Int ) )( head! Int )( cur! Int )( len! Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( cur_0 Int )( len_0 Int )( len_1 Int )( cur_1 Int ) ) Bool
	( or
		( and
			( = field_data! field_data )
			( = field_next! field_next )
			( = head! head )
			( = cur! cur )
			( = len! len )
		)
		( and
			( not ( = cur 0 ) )
			( = len! ( + len 1 ) )
			( = cur! ( select field_next cur ) )
			( = field_data! field_data )
			( = field_next! field_next )
			( = head! head )
		)
	)
)

( define-fun post-f ( ( field_data ( Array Int Int ) )( field_next ( Array Int Int ) )( head Int )( cur Int )( len Int )( field_data_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( head_0 Int )( cur_0 Int )( len_0 Int )( len_1 Int )( cur_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_data field_data )
				( = field_next field_next )
				( = head head )
				( = cur cur )
				( = len len )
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
		( pre-f field_data field_next head cur len field_data_0 field_next_0 head_0 cur_0 len_0 len_1 cur_1  )
		( inv-f field_data field_next head cur len )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_data field_next head cur len )
			( trans-f field_data field_next head cur len field_data! field_next! head! cur! len! field_data_0 field_next_0 head_0 cur_0 len_0 len_1 cur_1 )
		)
		( inv-f field_data! field_next! head! cur! len! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_data field_next head cur len  )
		( post-f field_data field_next head cur len field_data_0 field_next_0 head_0 cur_0 len_0 len_1 cur_1 )
	)
))