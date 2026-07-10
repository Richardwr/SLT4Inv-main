(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const idx Int )
( declare-const idx! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const n_0 Int )
( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const idx_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const count_0 Int )
( declare-const top_1 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( n Int )( stack ( Array Int Int ) )( top Int )( idx Int )( left Int )( right Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( stack ( Array Int Int ) )( top Int )( idx Int )( left Int )( right Int )( count Int )( n_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( count_0 Int )( top_1 Int )( count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = top_1 0 )
		( = count_1 0 )
		( = n n_0 )
		( = stack stack_0 )
		( = top top_1 )
		( = idx idx_0 )
		( = left left_0 )
		( = right right_0 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( n Int )( stack ( Array Int Int ) )( top Int )( idx Int )( left Int )( right Int )( count Int )( n! Int )( stack! ( Array Int Int ) )( top! Int )( idx! Int )( left! Int )( right! Int )( count! Int )( n_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( count_0 Int )( top_1 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = stack! stack )
			( = top! top )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = count! count )
		)
		( and
			( > top 0 )
			( < right n )
			( = top! ( - top 1 ) )
			( = idx! ( select stack top ) )
			( = count! ( + count 1 ) )
			( = left! ( + ( * 2 idx ) 1 ) )
			( = right! ( + ( * 2 idx ) 2 ) )
			( = stack! ( store stack top left ) )
			( = top! ( + top 1 ) )
			( = stack! ( store stack top right ) )
			( = top! ( + top 1 ) )
			( = n! n )
		)
		( and
			( > top 0 )
			( not ( < right n ) )
			( = n! n )
			( = stack! stack )
			( = top! top )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = count! count )
		)
	)
)

( define-fun post-f ( ( n Int )( stack ( Array Int Int ) )( top Int )( idx Int )( left Int )( right Int )( count Int )( n_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( count_0 Int )( top_1 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = stack stack )
				( = top top )
				( = idx idx )
				( = left left )
				( = right right )
				( = count count )
			)
		)
		( not
			( and
				( not ( > top 0 ) )
				( > n 0 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n stack top idx left right count n_0 stack_0 top_0 idx_0 left_0 right_0 count_0 top_1 count_1  )
		( inv-f n stack top idx left right count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n stack top idx left right count )
			( trans-f n stack top idx left right count n! stack! top! idx! left! right! count! n_0 stack_0 top_0 idx_0 left_0 right_0 count_0 top_1 count_1 )
		)
		( inv-f n! stack! top! idx! left! right! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n stack top idx left right count  )
		( post-f n stack top idx left right count n_0 stack_0 top_0 idx_0 left_0 right_0 count_0 top_1 count_1 )
	)
))