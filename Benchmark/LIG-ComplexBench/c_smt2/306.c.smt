(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( define-fun-rec pow2 ( ( n Int ) ) Int
	( ite ( <= n 0 ) 1 ( * 2 ( pow2 ( - n 1 ) ) ) )
)

( declare-const field_st ( Array Int Int ) )
( declare-const field_st! ( Array Int Int ) )
( declare-const field_built ( Array Int Int ) )
( declare-const field_built! ( Array Int Int ) )
( declare-const sp Int )
( declare-const sp! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const len Int )
( declare-const len! Int )

( declare-const field_st_0 ( Array Int Int ) )
( declare-const field_built_0 ( Array Int Int ) )
( declare-const sp_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const k_0 Int )
( declare-const len_0 Int )
( declare-const i_1 Int )
( declare-const field_built_1 ( Array Int Int ) )
( declare-const k_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( field_st ( Array Int Int ) )( field_built ( Array Int Int ) )( sp Int )( a ( Array Int Int ) )( n Int )( i Int )( k Int )( len Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_st ( Array Int Int ) )( field_built ( Array Int Int ) )( sp Int )( a ( Array Int Int ) )( n Int )( i Int )( k Int )( len Int )( field_st_0 ( Array Int Int ) )( field_built_0 ( Array Int Int ) )( sp_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( len_0 Int )( i_1 Int )( field_built_1 ( Array Int Int ) )( k_1 Int )( i_2 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 512 )
		( = i_1 0 )
		( = field_built_1 ( store field_built_0 sp_0 0 ) )
		( = k_1 1 )
		( = i_2 0 )
		( = field_st field_st_0 )
		( = field_built field_built_1 )
		( = sp sp_0 )
		( = a a_0 )
		( = n n_0 )
		( = i i_2 )
		( = k k_1 )
		( = len len_0 )
	)
)

( define-fun trans-f ( ( field_st ( Array Int Int ) )( field_built ( Array Int Int ) )( sp Int )( a ( Array Int Int ) )( n Int )( i Int )( k Int )( len Int )( field_st! ( Array Int Int ) )( field_built! ( Array Int Int ) )( sp! Int )( a! ( Array Int Int ) )( n! Int )( i! Int )( k! Int )( len! Int )( field_st_0 ( Array Int Int ) )( field_built_0 ( Array Int Int ) )( sp_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( len_0 Int )( i_1 Int )( field_built_1 ( Array Int Int ) )( k_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = field_st! field_st )
			( = field_built! field_built )
			( = sp! sp )
			( = a! a )
			( = n! n )
			( = i! i )
			( = k! k )
			( = len! len )
		)
		( and
			( < i n )
			( = a! ( store a i i ) )
			( = None! ( store None i ( select a i ) ) )
			( = i! ( + i 1 ) )
			( = len! ( * 1 ( pow2 k ) ) )
			( = i! 0 )
			( = None! ( store None i true ) )
			( = field_built! ( store field_built sp ( + ( select field_built sp ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = k! ( + k 1 ) )
			( = i! ( + i 1 ) )
			( = field_st! field_st )
			( = sp! sp )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_st ( Array Int Int ) )( field_built ( Array Int Int ) )( sp Int )( a ( Array Int Int ) )( n Int )( i Int )( k Int )( len Int )( field_st_0 ( Array Int Int ) )( field_built_0 ( Array Int Int ) )( sp_0 Int )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( k_0 Int )( len_0 Int )( i_1 Int )( field_built_1 ( Array Int Int ) )( k_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_st field_st )
				( = field_built field_built )
				( = sp sp )
				( = a a )
				( = n n )
				( = i i )
				( = k k )
				( = len len )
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
		( pre-f field_st field_built sp a n i k len field_st_0 field_built_0 sp_0 a_0 n_0 i_0 k_0 len_0 i_1 field_built_1 k_1 i_2  )
		( inv-f field_st field_built sp a n i k len )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_st field_built sp a n i k len )
			( trans-f field_st field_built sp a n i k len field_st! field_built! sp! a! n! i! k! len! field_st_0 field_built_0 sp_0 a_0 n_0 i_0 k_0 len_0 i_1 field_built_1 k_1 i_2 )
		)
		( inv-f field_st! field_built! sp! a! n! i! k! len! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_st field_built sp a n i k len  )
		( post-f field_st field_built sp a n i k len field_st_0 field_built_0 sp_0 a_0 n_0 i_0 k_0 len_0 i_1 field_built_1 k_1 i_2 )
	)
))