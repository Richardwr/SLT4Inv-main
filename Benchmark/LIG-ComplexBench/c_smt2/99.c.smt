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
( declare-const overflow Int )
( declare-const overflow! Int )

( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const top_1 Int )
( declare-const i_1 Int )
( declare-const overflow_0 Int )

( define-fun inv-f( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( overflow Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( top_1 Int )( i_1 Int )( overflow_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = top_1 0 )
		( = i_1 0 )
		( = overflow_0 0 )
		( = stack stack_0 )
		( = top top_1 )
		( = n n_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( overflow Int )( stack! ( Array Int Int ) )( top! Int )( n! Int )( i! Int )( overflow! Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( top_1 Int )( i_1 Int )( overflow_0 Int ) ) Bool
	( or
		( and
			( = stack! stack )
			( = top! top )
			( = n! n )
			( = i! i )
			( = overflow! overflow )
		)
		( and
			( < i n )
			( < top 1000 )
			( = stack! ( store stack top i ) )
			( = top! ( + top 1 ) )
			( = overflow! 1 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < top 1000 ) )
			( = stack! stack )
			( = top! top )
			( = n! n )
			( = i! i )
			( = overflow! overflow )
		)
	)
)

( define-fun post-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( overflow Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( top_1 Int )( i_1 Int )( overflow_0 Int ) ) Bool
	( or
		( not
			( and
				( = stack stack )
				( = top top )
				( = n n )
				( = i i )
				( = overflow overflow )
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
		( pre-f stack top n i overflow stack_0 top_0 n_0 i_0 top_1 i_1 overflow_0  )
		( inv-f stack top n i overflow )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack top n i overflow )
			( trans-f stack top n i overflow stack! top! n! i! overflow! stack_0 top_0 n_0 i_0 top_1 i_1 overflow_0 )
		)
		( inv-f stack! top! n! i! overflow! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack top n i overflow  )
		( post-f stack top n i overflow stack_0 top_0 n_0 i_0 top_1 i_1 overflow_0 )
	)
))