(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_val ( Array Int Int ) )
( declare-const field_val! ( Array Int Int ) )
( declare-const field_next ( Array Int Int ) )
( declare-const field_next! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )

( declare-const field_val_0 ( Array Int Int ) )
( declare-const field_next_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const top_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( field_val ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( i Int )( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_val ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( i Int )( n Int )( field_val_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( and
		( and ( >= n_0 0 ) ( <= n_0 100 ) )
		( = top_1 0 )
		( = i_1 0 )
		( = field_val field_val_0 )
		( = field_next field_next_0 )
		( = top top_1 )
		( = i i_1 )
		( = n n_0 )
	)
)

( define-fun trans-f ( ( field_val ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( i Int )( n Int )( field_val! ( Array Int Int ) )( field_next! ( Array Int Int ) )( top! Int )( i! Int )( n! Int )( field_val_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = field_val! field_val )
			( = field_next! field_next )
			( = top! top )
			( = i! i )
			( = n! n )
		)
		( and
			( not ( = top 0 ) )
			( = top! true )
			( = i! ( + i 1 ) )
			( = top! true )
			( = field_val! field_val )
			( = field_next! field_next )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_val ( Array Int Int ) )( field_next ( Array Int Int ) )( top Int )( i Int )( n Int )( field_val_0 ( Array Int Int ) )( field_next_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = field_val field_val )
				( = field_next field_next )
				( = top top )
				( = i i )
				( = n n )
			)
		)
		( not
			( and
				( not ( not ( = top 0 ) ) )
				( not ( = top 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_val field_next top i n field_val_0 field_next_0 top_0 i_0 n_0 top_1 i_1  )
		( inv-f field_val field_next top i n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_val field_next top i n )
			( trans-f field_val field_next top i n field_val! field_next! top! i! n! field_val_0 field_next_0 top_0 i_0 n_0 top_1 i_1 )
		)
		( inv-f field_val! field_next! top! i! n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_val field_next top i n  )
		( post-f field_val field_next top i n field_val_0 field_next_0 top_0 i_0 n_0 top_1 i_1 )
	)
))