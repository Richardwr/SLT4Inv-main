(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const ret Int )
( declare-const ret! Int )
( declare-const offset Int )
( declare-const offset! Int )
( declare-const tmp_cnt Int )
( declare-const tmp_cnt! Int )
( declare-const tel_data Int )
( declare-const tel_data! Int )
( declare-const klen Int )
( declare-const klen! Int )
( declare-const x ( Array Int Int ) )
( declare-const x! ( Array Int Int ) )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const ret_0 Int )
( declare-const offset_0 Int )
( declare-const tmp_cnt_0 Int )
( declare-const tel_data_0 Int )
( declare-const klen_0 Int )
( declare-const x_0 ( Array Int Int ) )
( declare-const ret_1 Int )
( declare-const offset_1 Int )
( declare-const j_1 Int )

( define-fun inv-f( ( i Int )( j Int )( ret Int )( offset Int )( tmp_cnt Int )( tel_data Int )( klen Int )( x ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( ret Int )( offset Int )( tmp_cnt Int )( tel_data Int )( klen Int )( x ( Array Int Int ) )( i_0 Int )( j_0 Int )( ret_0 Int )( offset_0 Int )( tmp_cnt_0 Int )( tel_data_0 Int )( klen_0 Int )( x_0 ( Array Int Int ) )( ret_1 Int )( offset_1 Int )( j_1 Int ) ) Bool
	( and
		( = ret_1 0 )
		( >= tmp_cnt_0 0 )
		( = offset_1 0 )
		( = j_1 0 )
		( = i i_0 )
		( = j j_1 )
		( = ret ret_1 )
		( = offset offset_1 )
		( = tmp_cnt tmp_cnt_0 )
		( = tel_data tel_data_0 )
		( = klen klen_0 )
		( = x x_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( ret Int )( offset Int )( tmp_cnt Int )( tel_data Int )( klen Int )( x ( Array Int Int ) )( i! Int )( j! Int )( ret! Int )( offset! Int )( tmp_cnt! Int )( tel_data! Int )( klen! Int )( x! ( Array Int Int ) )( i_0 Int )( j_0 Int )( ret_0 Int )( offset_0 Int )( tmp_cnt_0 Int )( tel_data_0 Int )( klen_0 Int )( x_0 ( Array Int Int ) )( ret_1 Int )( offset_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = ret! ret )
			( = offset! offset )
			( = tmp_cnt! tmp_cnt )
			( = tel_data! tel_data )
			( = klen! klen )
			( = x! x )
		)
		( and
			( not ( = ( select x j ) 0 ) )
			( > klen 0 )
			( = ret! true )
			( = j! ( + j 1 ) )
			( = ret! true )
			( = klen! true )
			( = x! ( store x i 0 ) )
			( = x! ( store x i ( - 1 ) ) )
			( = offset! ( + offset 1 ) )
			( = i! i )
			( = tmp_cnt! tmp_cnt )
			( = tel_data! tel_data )
		)
		( and
			( not ( = ( select x j ) 0 ) )
			( not ( > klen 0 ) )
			( = i! i )
			( = j! j )
			( = ret! ret )
			( = offset! offset )
			( = tmp_cnt! tmp_cnt )
			( = tel_data! tel_data )
			( = klen! klen )
			( = x! x )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( ret Int )( offset Int )( tmp_cnt Int )( tel_data Int )( klen Int )( x ( Array Int Int ) )( i_0 Int )( j_0 Int )( ret_0 Int )( offset_0 Int )( tmp_cnt_0 Int )( tel_data_0 Int )( klen_0 Int )( x_0 ( Array Int Int ) )( ret_1 Int )( offset_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = ret ret )
				( = offset offset )
				( = tmp_cnt tmp_cnt )
				( = tel_data tel_data )
				( = klen klen )
				( = x x )
			)
		)
		( not
			( and
				( not ( not ( = ( select x j ) 0 ) ) )
				( not ( and ( >= offset 0 ) ( <= offset 1000 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j ret offset tmp_cnt tel_data klen x i_0 j_0 ret_0 offset_0 tmp_cnt_0 tel_data_0 klen_0 x_0 ret_1 offset_1 j_1  )
		( inv-f i j ret offset tmp_cnt tel_data klen x )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j ret offset tmp_cnt tel_data klen x )
			( trans-f i j ret offset tmp_cnt tel_data klen x i! j! ret! offset! tmp_cnt! tel_data! klen! x! i_0 j_0 ret_0 offset_0 tmp_cnt_0 tel_data_0 klen_0 x_0 ret_1 offset_1 j_1 )
		)
		( inv-f i! j! ret! offset! tmp_cnt! tel_data! klen! x! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j ret offset tmp_cnt tel_data klen x  )
		( post-f i j ret offset tmp_cnt tel_data klen x i_0 j_0 ret_0 offset_0 tmp_cnt_0 tel_data_0 klen_0 x_0 ret_1 offset_1 j_1 )
	)
))