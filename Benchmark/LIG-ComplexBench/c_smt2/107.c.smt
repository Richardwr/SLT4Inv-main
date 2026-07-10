(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const tree ( Array Int Int ) )
( declare-const tree! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const heap_ok Int )
( declare-const heap_ok! Int )

( declare-const tree_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const heap_ok_0 Int )

( define-fun inv-f( ( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( heap_ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( heap_ok_0 Int ) ) Bool
	( and
		( >= n_0 1 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = heap_ok_0 1 )
		( = tree tree_0 )
		( = n n_0 )
		( = i i_2 )
		( = left left_0 )
		( = right right_0 )
	)
)

( define-fun trans-f ( ( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( heap_ok Int )( tree! ( Array Int Int ) )( n! Int )( i! Int )( left! Int )( right! Int )( heap_ok! Int )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( heap_ok_0 Int ) ) Bool
	( or
		( and
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = heap_ok! heap_ok )
		)
		( and
			( < i n )
			( and ( < right n ) ( < ( select tree i ) ( select tree right ) ) )
			( = tree! ( store tree i ( - n i ) ) )
			( = i! ( + i 1 ) )
			( = left! ( + ( * 2 i ) 1 ) )
			( = right! ( + ( * 2 i ) 2 ) )
			( = heap_ok! 0 )
			( = heap_ok! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( and ( < right n ) ( < ( select tree i ) ( select tree right ) ) ) )
			( = tree! tree )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = heap_ok! heap_ok )
		)
	)
)

( define-fun post-f ( ( tree ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( heap_ok Int )( tree_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( heap_ok_0 Int ) ) Bool
	( or
		( not
			( and
				( = tree tree )
				( = n n )
				( = i i )
				( = left left )
				( = right right )
				( = heap_ok heap_ok )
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
		( pre-f tree n i left right heap_ok tree_0 n_0 i_0 left_0 right_0 i_1 i_2 heap_ok_0  )
		( inv-f tree n i left right heap_ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f tree n i left right heap_ok )
			( trans-f tree n i left right heap_ok tree! n! i! left! right! heap_ok! tree_0 n_0 i_0 left_0 right_0 i_1 i_2 heap_ok_0 )
		)
		( inv-f tree! n! i! left! right! heap_ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f tree n i left right heap_ok  )
		( post-f tree n i left right heap_ok tree_0 n_0 i_0 left_0 right_0 i_1 i_2 heap_ok_0 )
	)
))