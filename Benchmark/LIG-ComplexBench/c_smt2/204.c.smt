(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_value ( Array Int Int ) )
( declare-const field_value! ( Array Int Int ) )
( declare-const field_prefix_sum ( Array Int Int ) )
( declare-const field_prefix_sum! ( Array Int Int ) )
( declare-const field_prefix_square_sum ( Array Int Int ) )
( declare-const field_prefix_square_sum! ( Array Int Int ) )
( declare-const field_prefix_cube_sum ( Array Int Int ) )
( declare-const field_prefix_cube_sum! ( Array Int Int ) )
( declare-const stats ( Array Int Int ) )
( declare-const stats! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const s1 Int )
( declare-const s1! Int )
( declare-const s2 Int )
( declare-const s2! Int )
( declare-const s3 Int )
( declare-const s3! Int )

( declare-const field_value_0 ( Array Int Int ) )
( declare-const field_prefix_sum_0 ( Array Int Int ) )
( declare-const field_prefix_square_sum_0 ( Array Int Int ) )
( declare-const field_prefix_cube_sum_0 ( Array Int Int ) )
( declare-const stats_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const s1_0 Int )
( declare-const s2_0 Int )
( declare-const s3_0 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_square_sum ( Array Int Int ) )( field_prefix_cube_sum ( Array Int Int ) )( stats ( Array Int Int ) )( n Int )( i Int )( s1 Int )( s2 Int )( s3 Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_square_sum ( Array Int Int ) )( field_prefix_cube_sum ( Array Int Int ) )( stats ( Array Int Int ) )( n Int )( i Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_square_sum_0 ( Array Int Int ) )( field_prefix_cube_sum_0 ( Array Int Int ) )( stats_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( s1_0 Int )( s2_0 Int )( s3_0 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = s1_0 0 )
		( = s2_0 0 )
		( = s3_0 0 )
		( = i_3 0 )
		( = field_value field_value_0 )
		( = field_prefix_sum field_prefix_sum_0 )
		( = field_prefix_square_sum field_prefix_square_sum_0 )
		( = field_prefix_cube_sum field_prefix_cube_sum_0 )
		( = stats stats_0 )
		( = n n_0 )
		( = i i_3 )
	)
)

( define-fun trans-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_square_sum ( Array Int Int ) )( field_prefix_cube_sum ( Array Int Int ) )( stats ( Array Int Int ) )( n Int )( i Int )( s1 Int )( s2 Int )( s3 Int )( field_value! ( Array Int Int ) )( field_prefix_sum! ( Array Int Int ) )( field_prefix_square_sum! ( Array Int Int ) )( field_prefix_cube_sum! ( Array Int Int ) )( stats! ( Array Int Int ) )( n! Int )( i! Int )( s1! Int )( s2! Int )( s3! Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_square_sum_0 ( Array Int Int ) )( field_prefix_cube_sum_0 ( Array Int Int ) )( stats_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( s1_0 Int )( s2_0 Int )( s3_0 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_value! field_value )
			( = field_prefix_sum! field_prefix_sum )
			( = field_prefix_square_sum! field_prefix_square_sum )
			( = field_prefix_cube_sum! field_prefix_cube_sum )
			( = stats! stats )
			( = n! n )
			( = i! i )
			( = s1! s1 )
			( = s2! s2 )
			( = s3! s3 )
		)
		( and
			( < i n )
			( = field_value! ( store field_value ( select stats i ) i ) )
			( = field_prefix_sum! ( store field_prefix_sum ( select stats i ) 0 ) )
			( = field_prefix_square_sum! ( store field_prefix_square_sum ( select stats i ) 0 ) )
			( = field_prefix_cube_sum! ( store field_prefix_cube_sum ( select stats i ) 0 ) )
			( = i! ( + i 1 ) )
			( = s1! ( + s1 ( select field_value ( select stats i ) ) ) )
			( = s2! ( + s2 true ) )
			( = s3! ( + s3 true ) )
			( = field_prefix_sum! ( store field_prefix_sum ( select stats i ) s1 ) )
			( = field_prefix_square_sum! ( store field_prefix_square_sum ( select stats i ) s2 ) )
			( = field_prefix_cube_sum! ( store field_prefix_cube_sum ( select stats i ) s3 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = stats! stats )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_value ( Array Int Int ) )( field_prefix_sum ( Array Int Int ) )( field_prefix_square_sum ( Array Int Int ) )( field_prefix_cube_sum ( Array Int Int ) )( stats ( Array Int Int ) )( n Int )( i Int )( s1 Int )( s2 Int )( s3 Int )( field_value_0 ( Array Int Int ) )( field_prefix_sum_0 ( Array Int Int ) )( field_prefix_square_sum_0 ( Array Int Int ) )( field_prefix_cube_sum_0 ( Array Int Int ) )( stats_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( s1_0 Int )( s2_0 Int )( s3_0 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_value field_value )
				( = field_prefix_sum field_prefix_sum )
				( = field_prefix_square_sum field_prefix_square_sum )
				( = field_prefix_cube_sum field_prefix_cube_sum )
				( = stats stats )
				( = n n )
				( = i i )
				( = s1 s1 )
				( = s2 s2 )
				( = s3 s3 )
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
		( pre-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3 field_value_0 field_prefix_sum_0 field_prefix_square_sum_0 field_prefix_cube_sum_0 stats_0 n_0 i_0 i_1 i_2 s1_0 s2_0 s3_0 i_3  )
		( inv-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3 )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3 )
			( trans-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3 field_value! field_prefix_sum! field_prefix_square_sum! field_prefix_cube_sum! stats! n! i! s1! s2! s3! field_value_0 field_prefix_sum_0 field_prefix_square_sum_0 field_prefix_cube_sum_0 stats_0 n_0 i_0 i_1 i_2 s1_0 s2_0 s3_0 i_3 )
		)
		( inv-f field_value! field_prefix_sum! field_prefix_square_sum! field_prefix_cube_sum! stats! n! i! s1! s2! s3! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3  )
		( post-f field_value field_prefix_sum field_prefix_square_sum field_prefix_cube_sum stats n i s1 s2 s3 field_value_0 field_prefix_sum_0 field_prefix_square_sum_0 field_prefix_cube_sum_0 stats_0 n_0 i_0 i_1 i_2 s1_0 s2_0 s3_0 i_3 )
	)
))