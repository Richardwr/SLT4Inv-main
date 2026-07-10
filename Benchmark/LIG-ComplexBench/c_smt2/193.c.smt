(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_bucket ( Array Int Int ) )
( declare-const field_bucket! ( Array Int Int ) )
( declare-const field_total ( Array Int Int ) )
( declare-const field_total! ( Array Int Int ) )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const b Int )
( declare-const b! Int )
( declare-const h Int )
( declare-const h! Int )

( declare-const field_bucket_0 ( Array Int Int ) )
( declare-const field_total_0 ( Array Int Int ) )
( declare-const a_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const b_0 Int )
( declare-const h_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_bucket ( Array Int Int ) )( field_total ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( i Int )( b Int )( h Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_bucket ( Array Int Int ) )( field_total ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( i Int )( b Int )( h Int )( field_bucket_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( b_0 Int )( h_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = field_bucket field_bucket_0 )
		( = field_total field_total_0 )
		( = a a_0 )
		( = n n_0 )
		( = i i_3 )
		( = b b_0 )
		( = h h_0 )
	)
)

( define-fun trans-f ( ( field_bucket ( Array Int Int ) )( field_total ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( i Int )( b Int )( h Int )( field_bucket! ( Array Int Int ) )( field_total! ( Array Int Int ) )( a! ( Array Int Int ) )( n! Int )( i! Int )( b! Int )( h! Int )( field_bucket_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( b_0 Int )( h_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_bucket! field_bucket )
			( = field_total! field_total )
			( = a! a )
			( = n! n )
			( = i! i )
			( = b! b )
			( = h! h )
		)
		( and
			( < i 10 )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = b! true )
			( = None! ( store None b ( + ( select ( select field_bucket h ) b ) 1 ) ) )
			( = field_total! ( store field_total h ( + ( select field_total h ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = field_bucket! field_bucket )
			( = n! n )
			( = h! h )
		)
	)
)

( define-fun post-f ( ( field_bucket ( Array Int Int ) )( field_total ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( i Int )( b Int )( h Int )( field_bucket_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( b_0 Int )( h_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_bucket field_bucket )
				( = field_total field_total )
				( = a a )
				( = n n )
				( = i i )
				( = b b )
				( = h h )
			)
		)
		( not
			( and
				( not ( < i 10 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_bucket field_total a n i b h field_bucket_0 field_total_0 a_0 n_0 i_0 b_0 h_0 i_1 i_2 i_3  )
		( inv-f field_bucket field_total a n i b h )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_bucket field_total a n i b h )
			( trans-f field_bucket field_total a n i b h field_bucket! field_total! a! n! i! b! h! field_bucket_0 field_total_0 a_0 n_0 i_0 b_0 h_0 i_1 i_2 i_3 )
		)
		( inv-f field_bucket! field_total! a! n! i! b! h! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_bucket field_total a n i b h  )
		( post-f field_bucket field_total a n i b h field_bucket_0 field_total_0 a_0 n_0 i_0 b_0 h_0 i_1 i_2 i_3 )
	)
))