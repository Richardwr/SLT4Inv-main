(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_init ( Array Int Int ) )
( declare-const field_init! ( Array Int Int ) )
( declare-const field_consec ( Array Int Int ) )
( declare-const field_consec! ( Array Int Int ) )
( declare-const field_safety ( Array Int Int ) )
( declare-const field_safety! ( Array Int Int ) )
( declare-const field_valid ( Array Int Int ) )
( declare-const field_valid! ( Array Int Int ) )
( declare-const field_score ( Array Int Int ) )
( declare-const field_score! ( Array Int Int ) )
( declare-const vc ( Array Int Int ) )
( declare-const vc! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const valid_count Int )
( declare-const valid_count! Int )
( declare-const score_sum Int )
( declare-const score_sum! Int )
( declare-const all_valid Int )
( declare-const all_valid! Int )

( declare-const field_init_0 ( Array Int Int ) )
( declare-const field_consec_0 ( Array Int Int ) )
( declare-const field_safety_0 ( Array Int Int ) )
( declare-const field_valid_0 ( Array Int Int ) )
( declare-const field_score_0 ( Array Int Int ) )
( declare-const vc_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const valid_count_0 Int )
( declare-const score_sum_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const valid_count_1 Int )
( declare-const score_sum_1 Int )
( declare-const all_valid_0 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_init ( Array Int Int ) )( field_consec ( Array Int Int ) )( field_safety ( Array Int Int ) )( field_valid ( Array Int Int ) )( field_score ( Array Int Int ) )( vc ( Array Int Int ) )( n Int )( i Int )( valid_count Int )( score_sum Int )( all_valid Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_init ( Array Int Int ) )( field_consec ( Array Int Int ) )( field_safety ( Array Int Int ) )( field_valid ( Array Int Int ) )( field_score ( Array Int Int ) )( vc ( Array Int Int ) )( n Int )( i Int )( valid_count Int )( score_sum Int )( field_init_0 ( Array Int Int ) )( field_consec_0 ( Array Int Int ) )( field_safety_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( field_score_0 ( Array Int Int ) )( vc_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( valid_count_0 Int )( score_sum_0 Int )( i_1 Int )( i_2 Int )( valid_count_1 Int )( score_sum_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = valid_count_1 0 )
		( = score_sum_1 0 )
		( = all_valid_0 1 )
		( = i_3 0 )
		( = field_init field_init_0 )
		( = field_consec field_consec_0 )
		( = field_safety field_safety_0 )
		( = field_valid field_valid_0 )
		( = field_score field_score_0 )
		( = vc vc_0 )
		( = n n_0 )
		( = i i_3 )
		( = valid_count valid_count_1 )
		( = score_sum score_sum_1 )
	)
)

( define-fun trans-f ( ( field_init ( Array Int Int ) )( field_consec ( Array Int Int ) )( field_safety ( Array Int Int ) )( field_valid ( Array Int Int ) )( field_score ( Array Int Int ) )( vc ( Array Int Int ) )( n Int )( i Int )( valid_count Int )( score_sum Int )( all_valid Int )( field_init! ( Array Int Int ) )( field_consec! ( Array Int Int ) )( field_safety! ( Array Int Int ) )( field_valid! ( Array Int Int ) )( field_score! ( Array Int Int ) )( vc! ( Array Int Int ) )( n! Int )( i! Int )( valid_count! Int )( score_sum! Int )( all_valid! Int )( field_init_0 ( Array Int Int ) )( field_consec_0 ( Array Int Int ) )( field_safety_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( field_score_0 ( Array Int Int ) )( vc_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( valid_count_0 Int )( score_sum_0 Int )( i_1 Int )( i_2 Int )( valid_count_1 Int )( score_sum_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_init! field_init )
			( = field_consec! field_consec )
			( = field_safety! field_safety )
			( = field_valid! field_valid )
			( = field_score! field_score )
			( = vc! vc )
			( = n! n )
			( = i! i )
			( = valid_count! valid_count )
			( = score_sum! score_sum )
			( = all_valid! all_valid )
		)
		( and
			( < i n )
			( select field_valid ( select vc i ) )
			( = field_init! ( store field_init ( select vc i ) 1 ) )
			( = field_consec! ( store field_consec ( select vc i ) 1 ) )
			( = field_safety! ( store field_safety ( select vc i ) 1 ) )
			( = field_valid! ( store field_valid ( select vc i ) 0 ) )
			( = field_score! ( store field_score ( select vc i ) 0 ) )
			( = i! ( + i 1 ) )
			( = field_score! ( store field_score ( select vc i ) true ) )
			( = field_valid! ( store field_valid ( select vc i ) ( and ( and ( select field_init ( select vc i ) ) ( select field_consec ( select vc i ) ) ) ( select field_safety ( select vc i ) ) ) ) )
			( = valid_count! ( + valid_count 1 ) )
			( = all_valid! 0 )
			( = score_sum! ( + score_sum ( select field_score ( select vc i ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = vc! vc )
			( = n! n )
		)
		( and
			( < i n )
			( not ( select field_valid ( select vc i ) ) )
			( = field_init! field_init )
			( = field_consec! field_consec )
			( = field_safety! field_safety )
			( = field_valid! field_valid )
			( = field_score! field_score )
			( = vc! vc )
			( = n! n )
			( = i! i )
			( = valid_count! valid_count )
			( = score_sum! score_sum )
			( = all_valid! all_valid )
		)
	)
)

( define-fun post-f ( ( field_init ( Array Int Int ) )( field_consec ( Array Int Int ) )( field_safety ( Array Int Int ) )( field_valid ( Array Int Int ) )( field_score ( Array Int Int ) )( vc ( Array Int Int ) )( n Int )( i Int )( valid_count Int )( score_sum Int )( all_valid Int )( field_init_0 ( Array Int Int ) )( field_consec_0 ( Array Int Int ) )( field_safety_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( field_score_0 ( Array Int Int ) )( vc_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( valid_count_0 Int )( score_sum_0 Int )( i_1 Int )( i_2 Int )( valid_count_1 Int )( score_sum_1 Int )( all_valid_0 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_init field_init )
				( = field_consec field_consec )
				( = field_safety field_safety )
				( = field_valid field_valid )
				( = field_score field_score )
				( = vc vc )
				( = n n )
				( = i i )
				( = valid_count valid_count )
				( = score_sum score_sum )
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
		( pre-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid field_init_0 field_consec_0 field_safety_0 field_valid_0 field_score_0 vc_0 n_0 i_0 valid_count_0 score_sum_0 i_1 i_2 valid_count_1 score_sum_1 all_valid_0 i_3  )
		( inv-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid )
			( trans-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid field_init! field_consec! field_safety! field_valid! field_score! vc! n! i! valid_count! score_sum! all_valid! field_init_0 field_consec_0 field_safety_0 field_valid_0 field_score_0 vc_0 n_0 i_0 valid_count_0 score_sum_0 i_1 i_2 valid_count_1 score_sum_1 all_valid_0 i_3 )
		)
		( inv-f field_init! field_consec! field_safety! field_valid! field_score! vc! n! i! valid_count! score_sum! all_valid! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid  )
		( post-f field_init field_consec field_safety field_valid field_score vc n i valid_count score_sum all_valid field_init_0 field_consec_0 field_safety_0 field_valid_0 field_score_0 vc_0 n_0 i_0 valid_count_0 score_sum_0 i_1 i_2 valid_count_1 score_sum_1 all_valid_0 i_3 )
	)
))