(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const heap ( Array Int Int ) )
( declare-const heap! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const ok Int )
( declare-const ok! Int )

( declare-const heap_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const ok_0 Int )

( define-fun inv-f( ( heap ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( and
		( >= n_0 1 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = ok_0 1 )
		( = heap heap_0 )
		( = n n_0 )
		( = i i_2 )
		( = left left_0 )
		( = right right_0 )
	)
)

( define-fun trans-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( ok Int )( heap! ( Array Int Int ) )( n! Int )( i! Int )( left! Int )( right! Int )( ok! Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( or
		( and
			( = heap! heap )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = ok! ok )
		)
		( and
			( < i n )
			( and ( < right n ) ( < ( select heap i ) ( select heap right ) ) )
			( = heap! ( store heap i ( - n i ) ) )
			( = i! ( + i 1 ) )
			( = left! ( + ( * 2 i ) 1 ) )
			( = right! ( + ( * 2 i ) 2 ) )
			( = ok! 0 )
			( = ok! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( and ( < right n ) ( < ( select heap i ) ( select heap right ) ) ) )
			( = heap! heap )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = ok! ok )
		)
	)
)

( define-fun post-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( left Int )( right Int )( ok Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( or
		( not
			( and
				( = heap heap )
				( = n n )
				( = i i )
				( = left left )
				( = right right )
				( = ok ok )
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
		( pre-f heap n i left right ok heap_0 n_0 i_0 left_0 right_0 i_1 i_2 ok_0  )
		( inv-f heap n i left right ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f heap n i left right ok )
			( trans-f heap n i left right ok heap! n! i! left! right! ok! heap_0 n_0 i_0 left_0 right_0 i_1 i_2 ok_0 )
		)
		( inv-f heap! n! i! left! right! ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f heap n i left right ok  )
		( post-f heap n i left right ok heap_0 n_0 i_0 left_0 right_0 i_1 i_2 ok_0 )
	)
))