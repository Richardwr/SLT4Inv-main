(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const fib ( Array Int Int ) )
( declare-const fib! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const fib_0 ( Array Int Int ) )
( declare-const fib_1 ( Array Int Int ) )
( declare-const fib_2 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( n Int )( i Int )( fib ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( fib ( Array Int Int ) )( n_0 Int )( i_0 Int )( fib_0 ( Array Int Int ) )( fib_1 ( Array Int Int ) )( fib_2 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( >= n_0 2 )
		( <= n_0 1000 )
		( = fib_1 ( store fib_0 0 0 ) )
		( = fib_2 ( store fib_1 1 1 ) )
		( = i_1 2 )
		( = i_2 2 )
		( = n n_0 )
		( = i i_2 )
		( = fib fib_2 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( fib ( Array Int Int ) )( n! Int )( i! Int )( fib! ( Array Int Int ) )( n_0 Int )( i_0 Int )( fib_0 ( Array Int Int ) )( fib_1 ( Array Int Int ) )( fib_2 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = fib! fib )
		)
		( and
			( < i n )
			( = fib! ( store fib i ( + ( select fib ( - i 1 ) ) ( select fib ( - i 2 ) ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( fib ( Array Int Int ) )( n_0 Int )( i_0 Int )( fib_0 ( Array Int Int ) )( fib_1 ( Array Int Int ) )( fib_2 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = fib fib )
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
		( pre-f n i fib n_0 i_0 fib_0 fib_1 fib_2 i_1 i_2  )
		( inv-f n i fib )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i fib )
			( trans-f n i fib n! i! fib! n_0 i_0 fib_0 fib_1 fib_2 i_1 i_2 )
		)
		( inv-f n! i! fib! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i fib  )
		( post-f n i fib n_0 i_0 fib_0 fib_1 fib_2 i_1 i_2 )
	)
))