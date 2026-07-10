(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_stock ( Array Int Int ) )
( declare-const field_stock! ( Array Int Int ) )
( declare-const field_sold ( Array Int Int ) )
( declare-const field_sold! ( Array Int Int ) )
( declare-const field_valid ( Array Int Int ) )
( declare-const field_valid! ( Array Int Int ) )
( declare-const items ( Array Int Int ) )
( declare-const items! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const days Int )
( declare-const days! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const d Int )
( declare-const d! Int )
( declare-const total_sold Int )
( declare-const total_sold! Int )
( declare-const all_valid Int )
( declare-const all_valid! Int )

( declare-const field_stock_0 ( Array Int Int ) )
( declare-const field_sold_0 ( Array Int Int ) )
( declare-const field_valid_0 ( Array Int Int ) )
( declare-const items_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const days_0 Int )
( declare-const i_0 Int )
( declare-const d_0 Int )
( declare-const total_sold_0 Int )
( declare-const i_1 Int )
( declare-const d_1 Int )
( declare-const i_2 Int )
( declare-const total_sold_1 Int )
( declare-const all_valid_0 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_stock ( Array Int Int ) )( field_sold ( Array Int Int ) )( field_valid ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( days Int )( i Int )( d Int )( total_sold Int )( all_valid Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_stock ( Array Int Int ) )( field_sold ( Array Int Int ) )( field_valid ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( days Int )( i Int )( d Int )( total_sold Int )( field_stock_0 ( Array Int Int ) )( field_sold_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( days_0 Int )( i_0 Int )( d_0 Int )( total_sold_0 Int )( i_1 Int )( d_1 Int )( i_2 Int )( total_sold_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 500 )
		( >= days_0 0 )
		( <= days_0 30 )
		( = i_1 0 )
		( = d_1 0 )
		( = i_2 0 )
		( = total_sold_1 0 )
		( = all_valid_0 1 )
		( = i_3 0 )
		( = field_stock field_stock_0 )
		( = field_sold field_sold_0 )
		( = field_valid field_valid_0 )
		( = items items_0 )
		( = n n_0 )
		( = days days_0 )
		( = i i_3 )
		( = d d_1 )
		( = total_sold total_sold_1 )
	)
)

( define-fun trans-f ( ( field_stock ( Array Int Int ) )( field_sold ( Array Int Int ) )( field_valid ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( days Int )( i Int )( d Int )( total_sold Int )( all_valid Int )( field_stock! ( Array Int Int ) )( field_sold! ( Array Int Int ) )( field_valid! ( Array Int Int ) )( items! ( Array Int Int ) )( n! Int )( days! Int )( i! Int )( d! Int )( total_sold! Int )( all_valid! Int )( field_stock_0 ( Array Int Int ) )( field_sold_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( days_0 Int )( i_0 Int )( d_0 Int )( total_sold_0 Int )( i_1 Int )( d_1 Int )( i_2 Int )( total_sold_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_stock! field_stock )
			( = field_sold! field_sold )
			( = field_valid! field_valid )
			( = items! items )
			( = n! n )
			( = days! days )
			( = i! i )
			( = d! d )
			( = total_sold! total_sold )
			( = all_valid! all_valid )
		)
		( and
			( < i n )
			( < ( select field_stock ( select items i ) ) 0 )
			( = field_stock! ( store field_stock ( select items i ) days ) )
			( = field_valid! ( store field_valid ( select items i ) 1 ) )
			( = None! ( store None d 1 ) )
			( = d! ( + d 1 ) )
			( = i! ( + i 1 ) )
			( = d! 0 )
			( = field_stock! ( store field_stock ( select items i ) true ) )
			( = total_sold! ( + total_sold ( select ( select field_sold ( select items i ) ) d ) ) )
			( = d! ( + d 1 ) )
			( = all_valid! 0 )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = field_sold! field_sold )
			( = items! items )
			( = n! n )
			( = days! days )
		)
		( and
			( < i n )
			( not ( < ( select field_stock ( select items i ) ) 0 ) )
			( = field_stock! field_stock )
			( = field_sold! field_sold )
			( = field_valid! field_valid )
			( = items! items )
			( = n! n )
			( = days! days )
			( = i! i )
			( = d! d )
			( = total_sold! total_sold )
			( = all_valid! all_valid )
		)
	)
)

( define-fun post-f ( ( field_stock ( Array Int Int ) )( field_sold ( Array Int Int ) )( field_valid ( Array Int Int ) )( items ( Array Int Int ) )( n Int )( days Int )( i Int )( d Int )( total_sold Int )( all_valid Int )( field_stock_0 ( Array Int Int ) )( field_sold_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( items_0 ( Array Int Int ) )( n_0 Int )( days_0 Int )( i_0 Int )( d_0 Int )( total_sold_0 Int )( i_1 Int )( d_1 Int )( i_2 Int )( total_sold_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_stock field_stock )
				( = field_sold field_sold )
				( = field_valid field_valid )
				( = items items )
				( = n n )
				( = days days )
				( = i i )
				( = d d )
				( = total_sold total_sold )
				( = all_valid all_valid )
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
		( pre-f field_stock field_sold field_valid items n days i d total_sold all_valid field_stock_0 field_sold_0 field_valid_0 items_0 n_0 days_0 i_0 d_0 total_sold_0 i_1 d_1 i_2 total_sold_1 all_valid_0 i_3  )
		( inv-f field_stock field_sold field_valid items n days i d total_sold all_valid )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_stock field_sold field_valid items n days i d total_sold all_valid )
			( trans-f field_stock field_sold field_valid items n days i d total_sold all_valid field_stock! field_sold! field_valid! items! n! days! i! d! total_sold! all_valid! field_stock_0 field_sold_0 field_valid_0 items_0 n_0 days_0 i_0 d_0 total_sold_0 i_1 d_1 i_2 total_sold_1 all_valid_0 i_3 )
		)
		( inv-f field_stock! field_sold! field_valid! items! n! days! i! d! total_sold! all_valid! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_stock field_sold field_valid items n days i d total_sold all_valid  )
		( post-f field_stock field_sold field_valid items n days i d total_sold all_valid field_stock_0 field_sold_0 field_valid_0 items_0 n_0 days_0 i_0 d_0 total_sold_0 i_1 d_1 i_2 total_sold_1 all_valid_0 i_3 )
	)
))