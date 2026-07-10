(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_left_count ( Array Int Int ) )
( declare-const field_left_count! ( Array Int Int ) )
( declare-const field_right_count ( Array Int Int ) )
( declare-const field_right_count! ( Array Int Int ) )
( declare-const field_valid ( Array Int Int ) )
( declare-const field_valid! ( Array Int Int ) )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const left ( Array Int Int ) )
( declare-const left! ( Array Int Int ) )
( declare-const right ( Array Int Int ) )
( declare-const right! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const pivot Int )
( declare-const pivot! Int )
( declare-const result Int )
( declare-const result! Int )

( declare-const field_left_count_0 ( Array Int Int ) )
( declare-const field_right_count_0 ( Array Int Int ) )
( declare-const field_valid_0 ( Array Int Int ) )
( declare-const a_0 ( Array Int Int ) )
( declare-const left_0 ( Array Int Int ) )
( declare-const right_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const pivot_0 Int )
( declare-const result_0 Int )
( declare-const pivot_1 Int )
( declare-const i_1 Int )
( declare-const field_left_count_1 ( Array Int Int ) )
( declare-const field_right_count_1 ( Array Int Int ) )
( declare-const field_valid_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const i_3 Int )
( declare-const i_4 Int )

( define-fun inv-f( ( field_left_count ( Array Int Int ) )( field_right_count ( Array Int Int ) )( field_valid ( Array Int Int ) )( a ( Array Int Int ) )( left ( Array Int Int ) )( right ( Array Int Int ) )( n Int )( i Int )( pivot Int )( result Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_left_count ( Array Int Int ) )( field_right_count ( Array Int Int ) )( field_valid ( Array Int Int ) )( a ( Array Int Int ) )( left ( Array Int Int ) )( right ( Array Int Int ) )( n Int )( i Int )( pivot Int )( result Int )( field_left_count_0 ( Array Int Int ) )( field_right_count_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( left_0 ( Array Int Int ) )( right_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( pivot_0 Int )( result_0 Int )( pivot_1 Int )( i_1 Int )( field_left_count_1 ( Array Int Int ) )( field_right_count_1 ( Array Int Int ) )( field_valid_1 ( Array Int Int ) )( i_2 Int )( i_3 Int )( i_4 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = pivot_1 500 )
		( = i_1 0 )
		( = field_left_count_1 ( store field_left_count_0 result_0 0 ) )
		( = field_right_count_1 ( store field_right_count_0 result_0 0 ) )
		( = field_valid_1 ( store field_valid_0 result_0 1 ) )
		( = i_2 0 )
		( = i_3 0 )
		( = i_4 0 )
		( = field_left_count field_left_count_1 )
		( = field_right_count field_right_count_1 )
		( = field_valid field_valid_1 )
		( = a a_0 )
		( = left left_0 )
		( = right right_0 )
		( = n n_0 )
		( = i i_4 )
		( = pivot pivot_1 )
		( = result result_0 )
	)
)

( define-fun trans-f ( ( field_left_count ( Array Int Int ) )( field_right_count ( Array Int Int ) )( field_valid ( Array Int Int ) )( a ( Array Int Int ) )( left ( Array Int Int ) )( right ( Array Int Int ) )( n Int )( i Int )( pivot Int )( result Int )( field_left_count! ( Array Int Int ) )( field_right_count! ( Array Int Int ) )( field_valid! ( Array Int Int ) )( a! ( Array Int Int ) )( left! ( Array Int Int ) )( right! ( Array Int Int ) )( n! Int )( i! Int )( pivot! Int )( result! Int )( field_left_count_0 ( Array Int Int ) )( field_right_count_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( left_0 ( Array Int Int ) )( right_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( pivot_0 Int )( result_0 Int )( pivot_1 Int )( i_1 Int )( field_left_count_1 ( Array Int Int ) )( field_right_count_1 ( Array Int Int ) )( field_valid_1 ( Array Int Int ) )( i_2 Int )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( and
			( = field_left_count! field_left_count )
			( = field_right_count! field_right_count )
			( = field_valid! field_valid )
			( = a! a )
			( = left! left )
			( = right! right )
			( = n! n )
			( = i! i )
			( = pivot! pivot )
			( = result! result )
		)
		( and
			( < i ( select field_right_count result ) )
			( <= ( select right i ) pivot )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = left! ( store left ( select field_left_count result ) ( select a i ) ) )
			( = field_left_count! ( store field_left_count result ( + ( select field_left_count result ) 1 ) ) )
			( = right! ( store right ( select field_right_count result ) ( select a i ) ) )
			( = field_right_count! ( store field_right_count result ( + ( select field_right_count result ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = field_valid! ( store field_valid result 0 ) )
			( = i! ( + i 1 ) )
			( = field_valid! ( store field_valid result 0 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = pivot! pivot )
			( = result! result )
		)
		( and
			( < i ( select field_right_count result ) )
			( not ( <= ( select right i ) pivot ) )
			( = field_left_count! field_left_count )
			( = field_right_count! field_right_count )
			( = field_valid! field_valid )
			( = a! a )
			( = left! left )
			( = right! right )
			( = n! n )
			( = i! i )
			( = pivot! pivot )
			( = result! result )
		)
	)
)

( define-fun post-f ( ( field_left_count ( Array Int Int ) )( field_right_count ( Array Int Int ) )( field_valid ( Array Int Int ) )( a ( Array Int Int ) )( left ( Array Int Int ) )( right ( Array Int Int ) )( n Int )( i Int )( pivot Int )( result Int )( field_left_count_0 ( Array Int Int ) )( field_right_count_0 ( Array Int Int ) )( field_valid_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( left_0 ( Array Int Int ) )( right_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( pivot_0 Int )( result_0 Int )( pivot_1 Int )( i_1 Int )( field_left_count_1 ( Array Int Int ) )( field_right_count_1 ( Array Int Int ) )( field_valid_1 ( Array Int Int ) )( i_2 Int )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( not
			( and
				( = field_left_count field_left_count )
				( = field_right_count field_right_count )
				( = field_valid field_valid )
				( = a a )
				( = left left )
				( = right right )
				( = n n )
				( = i i )
				( = pivot pivot )
				( = result result )
			)
		)
		( not
			( and
				( not ( < i ( select field_right_count result ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_left_count field_right_count field_valid a left right n i pivot result field_left_count_0 field_right_count_0 field_valid_0 a_0 left_0 right_0 n_0 i_0 pivot_0 result_0 pivot_1 i_1 field_left_count_1 field_right_count_1 field_valid_1 i_2 i_3 i_4  )
		( inv-f field_left_count field_right_count field_valid a left right n i pivot result )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_left_count field_right_count field_valid a left right n i pivot result )
			( trans-f field_left_count field_right_count field_valid a left right n i pivot result field_left_count! field_right_count! field_valid! a! left! right! n! i! pivot! result! field_left_count_0 field_right_count_0 field_valid_0 a_0 left_0 right_0 n_0 i_0 pivot_0 result_0 pivot_1 i_1 field_left_count_1 field_right_count_1 field_valid_1 i_2 i_3 i_4 )
		)
		( inv-f field_left_count! field_right_count! field_valid! a! left! right! n! i! pivot! result! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_left_count field_right_count field_valid a left right n i pivot result  )
		( post-f field_left_count field_right_count field_valid a left right n i pivot result field_left_count_0 field_right_count_0 field_valid_0 a_0 left_0 right_0 n_0 i_0 pivot_0 result_0 pivot_1 i_1 field_left_count_1 field_right_count_1 field_valid_1 i_2 i_3 i_4 )
	)
))