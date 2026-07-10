(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const heap ( Array Int Int ) )
( declare-const heap! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const max Int )
( declare-const max! Int )

( declare-const heap_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const max_0 Int )
( declare-const i_1 Int )
( declare-const max_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( heap ( Array Int Int ) )( n Int )( i Int )( max Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( max Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( max_0 Int )( i_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = max_1 ( select heap_0 0 ) )
		( = i_2 1 )
		( = heap heap_0 )
		( = n n_0 )
		( = i i_2 )
		( = max max_1 )
	)
)

( define-fun trans-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( max Int )( heap! ( Array Int Int ) )( n! Int )( i! Int )( max! Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( max_0 Int )( i_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = heap! heap )
			( = n! n )
			( = i! i )
			( = max! max )
		)
		( and
			( < i n )
			( > ( select heap i ) max )
			( = heap! ( store heap i ( - n i ) ) )
			( = i! ( + i 1 ) )
			( = max! ( select heap i ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( > ( select heap i ) max ) )
			( = heap! heap )
			( = n! n )
			( = i! i )
			( = max! max )
		)
	)
)

( define-fun post-f ( ( heap ( Array Int Int ) )( n Int )( i Int )( max Int )( heap_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( max_0 Int )( i_1 Int )( max_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = heap heap )
				( = n n )
				( = i i )
				( = max max )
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
		( pre-f heap n i max heap_0 n_0 i_0 max_0 i_1 max_1 i_2  )
		( inv-f heap n i max )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f heap n i max )
			( trans-f heap n i max heap! n! i! max! heap_0 n_0 i_0 max_0 i_1 max_1 i_2 )
		)
		( inv-f heap! n! i! max! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f heap n i max  )
		( post-f heap n i max heap_0 n_0 i_0 max_0 i_1 max_1 i_2 )
	)
))