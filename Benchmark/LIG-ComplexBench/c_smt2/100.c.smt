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
( declare-const value Int )
( declare-const value! Int )
( declare-const underflow Int )
( declare-const underflow! Int )

( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const value_0 Int )
( declare-const i_1 Int )
( declare-const top_1 Int )
( declare-const underflow_0 Int )

( define-fun inv-f( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( value Int )( underflow Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( value Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( top_1 Int )( underflow_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = top_1 n_0 )
		( = underflow_0 0 )
		( = stack stack_0 )
		( = top top_1 )
		( = n n_0 )
		( = i i_1 )
		( = value value_0 )
	)
)

( define-fun trans-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( value Int )( underflow Int )( stack! ( Array Int Int ) )( top! Int )( n! Int )( i! Int )( value! Int )( underflow! Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( top_1 Int )( underflow_0 Int ) ) Bool
	( or
		( and
			( = stack! stack )
			( = top! top )
			( = n! n )
			( = i! i )
			( = value! value )
			( = underflow! underflow )
		)
		( and
			( > top 0 )
			( = stack! ( store stack i i ) )
			( = i! ( + i 1 ) )
			( = top! ( - top 1 ) )
			( = value! ( select stack top ) )
			( = n! n )
			( = underflow! underflow )
		)
	)
)

( define-fun post-f ( ( stack ( Array Int Int ) )( top Int )( n Int )( i Int )( value Int )( underflow Int )( stack_0 ( Array Int Int ) )( top_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( top_1 Int )( underflow_0 Int ) ) Bool
	( or
		( not
			( and
				( = stack stack )
				( = top top )
				( = n n )
				( = i i )
				( = value value )
				( = underflow underflow )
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
		( pre-f stack top n i value underflow stack_0 top_0 n_0 i_0 value_0 i_1 top_1 underflow_0  )
		( inv-f stack top n i value underflow )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack top n i value underflow )
			( trans-f stack top n i value underflow stack! top! n! i! value! underflow! stack_0 top_0 n_0 i_0 value_0 i_1 top_1 underflow_0 )
		)
		( inv-f stack! top! n! i! value! underflow! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack top n i value underflow  )
		( post-f stack top n i value underflow stack_0 top_0 n_0 i_0 value_0 i_1 top_1 underflow_0 )
	)
))