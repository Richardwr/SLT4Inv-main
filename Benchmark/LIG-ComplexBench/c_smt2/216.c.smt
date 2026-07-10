(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_sum ( Array Int Int ) )
( declare-const field_sum! ( Array Int Int ) )
( declare-const field_max ( Array Int Int ) )
( declare-const field_max! ( Array Int Int ) )
( declare-const field_min ( Array Int Int ) )
( declare-const field_min! ( Array Int Int ) )
( declare-const field_count ( Array Int Int ) )
( declare-const field_count! ( Array Int Int ) )
( declare-const field_ok ( Array Int Int ) )
( declare-const field_ok! ( Array Int Int ) )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const b ( Array Int Int ) )
( declare-const b! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const st Int )
( declare-const st! Int )

( declare-const field_sum_0 ( Array Int Int ) )
( declare-const field_max_0 ( Array Int Int ) )
( declare-const field_min_0 ( Array Int Int ) )
( declare-const field_count_0 ( Array Int Int ) )
( declare-const field_ok_0 ( Array Int Int ) )
( declare-const a_0 ( Array Int Int ) )
( declare-const b_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const st_0 Int )
( declare-const i_1 Int )
( declare-const field_sum_1 ( Array Int Int ) )
( declare-const field_max_1 ( Array Int Int ) )
( declare-const field_min_1 ( Array Int Int ) )
( declare-const field_count_1 ( Array Int Int ) )
( declare-const field_ok_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_sum ( Array Int Int ) )( field_max ( Array Int Int ) )( field_min ( Array Int Int ) )( field_count ( Array Int Int ) )( field_ok ( Array Int Int ) )( a ( Array Int Int ) )( b ( Array Int Int ) )( n Int )( i Int )( st Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_sum ( Array Int Int ) )( field_max ( Array Int Int ) )( field_min ( Array Int Int ) )( field_count ( Array Int Int ) )( field_ok ( Array Int Int ) )( a ( Array Int Int ) )( b ( Array Int Int ) )( n Int )( i Int )( st Int )( field_sum_0 ( Array Int Int ) )( field_max_0 ( Array Int Int ) )( field_min_0 ( Array Int Int ) )( field_count_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( st_0 Int )( i_1 Int )( field_sum_1 ( Array Int Int ) )( field_max_1 ( Array Int Int ) )( field_min_1 ( Array Int Int ) )( field_count_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = field_sum_1 ( store field_sum_0 st_0 0 ) )
		( = field_max_1 ( store field_max_0 st_0 ( select a_0 0 ) ) )
		( = field_min_1 ( store field_min_0 st_0 ( select a_0 0 ) ) )
		( = field_count_1 ( store field_count_0 st_0 0 ) )
		( = field_ok_1 ( store field_ok_0 st_0 1 ) )
		( = i_2 0 )
		( = i_3 0 )
		( = field_sum field_sum_1 )
		( = field_max field_max_1 )
		( = field_min field_min_1 )
		( = field_count field_count_1 )
		( = field_ok field_ok_1 )
		( = a a_0 )
		( = b b_0 )
		( = n n_0 )
		( = i i_3 )
		( = st st_0 )
	)
)

( define-fun trans-f ( ( field_sum ( Array Int Int ) )( field_max ( Array Int Int ) )( field_min ( Array Int Int ) )( field_count ( Array Int Int ) )( field_ok ( Array Int Int ) )( a ( Array Int Int ) )( b ( Array Int Int ) )( n Int )( i Int )( st Int )( field_sum! ( Array Int Int ) )( field_max! ( Array Int Int ) )( field_min! ( Array Int Int ) )( field_count! ( Array Int Int ) )( field_ok! ( Array Int Int ) )( a! ( Array Int Int ) )( b! ( Array Int Int ) )( n! Int )( i! Int )( st! Int )( field_sum_0 ( Array Int Int ) )( field_max_0 ( Array Int Int ) )( field_min_0 ( Array Int Int ) )( field_count_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( st_0 Int )( i_1 Int )( field_sum_1 ( Array Int Int ) )( field_max_1 ( Array Int Int ) )( field_min_1 ( Array Int Int ) )( field_count_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_sum! field_sum )
			( = field_max! field_max )
			( = field_min! field_min )
			( = field_count! field_count )
			( = field_ok! field_ok )
			( = a! a )
			( = b! b )
			( = n! n )
			( = i! i )
			( = st! st )
		)
		( and
			( < i n )
			( < ( select b i ) ( select a i ) )
			( = a! ( store a i i ) )
			( = b! ( store b i 0 ) )
			( = i! ( + i 1 ) )
			( = b! ( store b i true ) )
			( = field_sum! ( store field_sum st ( + ( select field_sum st ) ( select b i ) ) ) )
			( = field_max! ( store field_max st true ) )
			( = field_min! ( store field_min st true ) )
			( = field_count! ( store field_count st ( + ( select field_count st ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = field_ok! ( store field_ok st 0 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = st! st )
		)
		( and
			( < i n )
			( not ( < ( select b i ) ( select a i ) ) )
			( = field_sum! field_sum )
			( = field_max! field_max )
			( = field_min! field_min )
			( = field_count! field_count )
			( = field_ok! field_ok )
			( = a! a )
			( = b! b )
			( = n! n )
			( = i! i )
			( = st! st )
		)
	)
)

( define-fun post-f ( ( field_sum ( Array Int Int ) )( field_max ( Array Int Int ) )( field_min ( Array Int Int ) )( field_count ( Array Int Int ) )( field_ok ( Array Int Int ) )( a ( Array Int Int ) )( b ( Array Int Int ) )( n Int )( i Int )( st Int )( field_sum_0 ( Array Int Int ) )( field_max_0 ( Array Int Int ) )( field_min_0 ( Array Int Int ) )( field_count_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( st_0 Int )( i_1 Int )( field_sum_1 ( Array Int Int ) )( field_max_1 ( Array Int Int ) )( field_min_1 ( Array Int Int ) )( field_count_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_sum field_sum )
				( = field_max field_max )
				( = field_min field_min )
				( = field_count field_count )
				( = field_ok field_ok )
				( = a a )
				( = b b )
				( = n n )
				( = i i )
				( = st st )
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
		( pre-f field_sum field_max field_min field_count field_ok a b n i st field_sum_0 field_max_0 field_min_0 field_count_0 field_ok_0 a_0 b_0 n_0 i_0 st_0 i_1 field_sum_1 field_max_1 field_min_1 field_count_1 field_ok_1 i_2 i_3  )
		( inv-f field_sum field_max field_min field_count field_ok a b n i st )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_sum field_max field_min field_count field_ok a b n i st )
			( trans-f field_sum field_max field_min field_count field_ok a b n i st field_sum! field_max! field_min! field_count! field_ok! a! b! n! i! st! field_sum_0 field_max_0 field_min_0 field_count_0 field_ok_0 a_0 b_0 n_0 i_0 st_0 i_1 field_sum_1 field_max_1 field_min_1 field_count_1 field_ok_1 i_2 i_3 )
		)
		( inv-f field_sum! field_max! field_min! field_count! field_ok! a! b! n! i! st! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_sum field_max field_min field_count field_ok a b n i st  )
		( post-f field_sum field_max field_min field_count field_ok a b n i st field_sum_0 field_max_0 field_min_0 field_count_0 field_ok_0 a_0 b_0 n_0 i_0 st_0 i_1 field_sum_1 field_max_1 field_min_1 field_count_1 field_ok_1 i_2 i_3 )
	)
))