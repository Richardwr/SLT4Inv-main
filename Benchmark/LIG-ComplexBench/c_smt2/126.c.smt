(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const sum_0 Int )
( declare-const i_1 Int )
( declare-const top_1 Int )
( declare-const sum_1 Int )

( define-fun inv-f( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( sum Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( top_1 Int )( sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = top_1 n_0 )
		( = sum_1 0 )
		( = stack stack_0 )
		( = top top_1 )
		( = n n_0 )
		( = i i_1 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( sum Int )( stack! ( Array Int Int ) )( top! Int )( n! Int )( i! Int )( sum! Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( top_1 Int )( sum_1 Int ) ) Bool
	( or
		( and
			( = stack! stack )
			( = top! top )
			( = n! n )
			( = i! i )
			( = sum! sum )
		)
		( and
			( > top 0 )
			( = stack! ( store stack i 1 ) )
			( = i! ( + i 1 ) )
			( = top! ( - top 1 ) )
			( = sum! ( + sum ( select stack top ) ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( sum Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( sum_0 Int )( i_1 Int )( top_1 Int )( sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = stack stack )
				( = top top )
				( = n n )
				( = i i )
				( = sum sum )
			)
		)
		( not
			( and
				( not ( > top 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f stack top n i sum stack_0 top_0 n_0 i_0 sum_0 i_1 top_1 sum_1  )
		( inv-f stack top n i sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack top n i sum )
			( trans-f stack top n i sum stack! top! n! i! sum! stack_0 top_0 n_0 i_0 sum_0 i_1 top_1 sum_1 )
		)
		( inv-f stack! top! n! i! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack top n i sum  )
		( post-f stack top n i sum stack_0 top_0 n_0 i_0 sum_0 i_1 top_1 sum_1 )
	)
))