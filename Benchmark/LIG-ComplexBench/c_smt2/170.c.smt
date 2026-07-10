(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const top Int )
( declare-const top! Int )
( declare-const max Int )
( declare-const max! Int )
( declare-const value Int )
( declare-const value! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const stack_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const top_0 Int )
( declare-const max_0 Int )
( declare-const value_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const top_1 Int )
( declare-const max_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( stack ( Array Int Int ) )( n Int )( top Int )( max Int )( value Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack ( Array Int Int ) )( n Int )( top Int )( max Int )( value Int )( i Int )( stack_0 ( Array Int Int ) )( n_0 Int )( top_0 Int )( max_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = top_1 n_0 )
		( = max_1 ( select stack_0 ( - n_0 1 ) ) )
		( = i_2 0 )
		( = stack stack_0 )
		( = n n_0 )
		( = top top_1 )
		( = max max_1 )
		( = value value_0 )
		( = i i_2 )
	)
)

( define-fun trans-f ( ( stack ( Array Int Int ) )( n Int )( top Int )( max Int )( value Int )( i Int )( stack! ( Array Int Int ) )( n! Int )( top! Int )( max! Int )( value! Int )( i! Int )( stack_0 ( Array Int Int ) )( n_0 Int )( top_0 Int )( max_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = stack! stack )
			( = n! n )
			( = top! top )
			( = max! max )
			( = value! value )
			( = i! i )
		)
		( and
			( < i n )
			( > value max )
			( = stack! ( store stack i i ) )
			( = i! ( + i 1 ) )
			( = top! ( - top 1 ) )
			( = value! ( select stack top ) )
			( = max! value )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( > value max ) )
			( = stack! stack )
			( = n! n )
			( = top! top )
			( = max! max )
			( = value! value )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( stack ( Array Int Int ) )( n Int )( top Int )( max Int )( value Int )( i Int )( stack_0 ( Array Int Int ) )( n_0 Int )( top_0 Int )( max_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = stack stack )
				( = n n )
				( = top top )
				( = max max )
				( = value value )
				( = i i )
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
		( pre-f stack n top max value i stack_0 n_0 top_0 max_0 value_0 i_0 i_1 top_1 max_1 i_2  )
		( inv-f stack n top max value i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack n top max value i )
			( trans-f stack n top max value i stack! n! top! max! value! i! stack_0 n_0 top_0 max_0 value_0 i_0 i_1 top_1 max_1 i_2 )
		)
		( inv-f stack! n! top! max! value! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack n top max value i  )
		( post-f stack n top max value i stack_0 n_0 top_0 max_0 value_0 i_0 i_1 top_1 max_1 i_2 )
	)
))