(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const input ( Array Int Int ) )
( declare-const input! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const top Int )
( declare-const top! Int )
( declare-const valid Int )
( declare-const valid! Int )

( declare-const input_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const top_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const top_1 Int )
( declare-const valid_0 Int )

( define-fun inv-f( ( input ( Array Int Int ) )( n Int )( i Int )( top Int )( valid Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( input ( Array Int Int ) )( n Int )( i Int )( top Int )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( i_1 Int )( i_2 Int )( top_1 Int )( valid_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = top_1 0 )
		( = valid_0 1 )
		( = input input_0 )
		( = n n_0 )
		( = i i_2 )
		( = top top_1 )
	)
)

( define-fun trans-f ( ( input ( Array Int Int ) )( n Int )( i Int )( top Int )( valid Int )( input! ( Array Int Int ) )( n! Int )( i! Int )( top! Int )( valid! Int )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( i_1 Int )( i_2 Int )( top_1 Int )( valid_0 Int ) ) Bool
	( or
		( and
			( = input! input )
			( = n! n )
			( = i! i )
			( = top! top )
			( = valid! valid )
		)
		( and
			( < i n )
			( = top 0 )
			( = input! ( store input i true ) )
			( = i! ( + i 1 ) )
			( = top! ( + top 1 ) )
			( = valid! 0 )
			( = top! ( - top 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( = top 0 ) )
			( = input! input )
			( = n! n )
			( = i! i )
			( = top! top )
			( = valid! valid )
		)
	)
)

( define-fun post-f ( ( input ( Array Int Int ) )( n Int )( i Int )( top Int )( valid Int )( input_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( top_0 Int )( i_1 Int )( i_2 Int )( top_1 Int )( valid_0 Int ) ) Bool
	( or
		( not
			( and
				( = input input )
				( = n n )
				( = i i )
				( = top top )
				( = valid valid )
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
		( pre-f input n i top valid input_0 n_0 i_0 top_0 i_1 i_2 top_1 valid_0  )
		( inv-f input n i top valid )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f input n i top valid )
			( trans-f input n i top valid input! n! i! top! valid! input_0 n_0 i_0 top_0 i_1 i_2 top_1 valid_0 )
		)
		( inv-f input! n! i! top! valid! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f input n i top valid  )
		( post-f input n i top valid input_0 n_0 i_0 top_0 i_1 i_2 top_1 valid_0 )
	)
))