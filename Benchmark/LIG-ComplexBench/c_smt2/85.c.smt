(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )

( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const top_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( stack ( Array Int Int ) )( top Int )( i Int )( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack ( Array Int Int ) )( top Int )( i Int )( n Int )( stack_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( and
		( and ( >= n_0 0 ) ( <= n_0 100 ) )
		( = top_1 ( - 1 ) )
		( = i_1 0 )
		( = top_1 ( - 1 ) )
		( = stack stack_0 )
		( = top top_1 )
		( = i i_1 )
		( = n n_0 )
	)
)

( define-fun trans-f ( ( stack ( Array Int Int ) )( top Int )( i Int )( n Int )( stack! ( Array Int Int ) )( top! Int )( i! Int )( n! Int )( stack_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = stack! stack )
			( = top! top )
			( = i! i )
			( = n! n )
		)
		( and
			( >= top 0 )
			( < top 99 )
			( = stack! ( store stack ( + top 1 ) i ) )
			( = top! ( + top 1 ) )
			( = i! ( + i 1 ) )
			( = top! ( - top 1 ) )
			( = n! n )
		)
		( and
			( >= top 0 )
			( not ( < top 99 ) )
			( = stack! stack )
			( = top! top )
			( = i! i )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( stack ( Array Int Int ) )( top Int )( i Int )( n Int )( stack_0 ( Array Int Int ) )( top_0 Int )( i_0 Int )( n_0 Int )( top_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = stack stack )
				( = top top )
				( = i i )
				( = n n )
			)
		)
		( not
			( and
				( not ( >= top 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f stack top i n stack_0 top_0 i_0 n_0 top_1 i_1  )
		( inv-f stack top i n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack top i n )
			( trans-f stack top i n stack! top! i! n! stack_0 top_0 i_0 n_0 top_1 i_1 )
		)
		( inv-f stack! top! i! n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack top i n  )
		( post-f stack top i n stack_0 top_0 i_0 n_0 top_1 i_1 )
	)
))