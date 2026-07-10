(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const even_count Int )
( declare-const even_count! Int )
( declare-const odd_count Int )
( declare-const odd_count! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const even_count_0 Int )
( declare-const odd_count_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const even_count_1 Int )
( declare-const odd_count_1 Int )

( define-fun inv-f( ( n Int )( i Int )( even_count Int )( odd_count Int )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( even_count Int )( odd_count Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( even_count_0 Int )( odd_count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( even_count_1 Int )( odd_count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = even_count_1 0 )
		( = odd_count_1 0 )
		( = n n_0 )
		( = i i_2 )
		( = even_count even_count_1 )
		( = odd_count odd_count_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( even_count Int )( odd_count Int )( a ( Array Int Int ) )( n! Int )( i! Int )( even_count! Int )( odd_count! Int )( a! ( Array Int Int ) )( n_0 Int )( i_0 Int )( even_count_0 Int )( odd_count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( even_count_1 Int )( odd_count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = even_count! even_count )
			( = odd_count! odd_count )
			( = a! a )
		)
		( and
			( < i n )
			( = ( mod ( select a i ) 2 ) 0 )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = even_count! ( + even_count 1 ) )
			( = odd_count! ( + odd_count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( = ( mod ( select a i ) 2 ) 0 ) )
			( = n! n )
			( = i! i )
			( = even_count! even_count )
			( = odd_count! odd_count )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( even_count Int )( odd_count Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( even_count_0 Int )( odd_count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( even_count_1 Int )( odd_count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = even_count even_count )
				( = odd_count odd_count )
				( = a a )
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
		( pre-f n i even_count odd_count a n_0 i_0 even_count_0 odd_count_0 a_0 i_1 i_2 even_count_1 odd_count_1  )
		( inv-f n i even_count odd_count a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i even_count odd_count a )
			( trans-f n i even_count odd_count a n! i! even_count! odd_count! a! n_0 i_0 even_count_0 odd_count_0 a_0 i_1 i_2 even_count_1 odd_count_1 )
		)
		( inv-f n! i! even_count! odd_count! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i even_count odd_count a  )
		( post-f n i even_count odd_count a n_0 i_0 even_count_0 odd_count_0 a_0 i_1 i_2 even_count_1 odd_count_1 )
	)
))