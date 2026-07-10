(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const threshold Int )
( declare-const threshold! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const count Int )
( declare-const count! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const threshold_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const count_0 Int )
( declare-const threshold_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( n Int )( i Int )( threshold Int )( a ( Array Int Int ) )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( threshold Int )( a ( Array Int Int ) )( count Int )( n_0 Int )( i_0 Int )( threshold_0 Int )( a_0 ( Array Int Int ) )( count_0 Int )( threshold_1 Int )( i_1 Int )( i_2 Int )( count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = threshold_1 10 )
		( = i_1 0 )
		( = i_2 0 )
		( = count_1 0 )
		( = n n_0 )
		( = i i_2 )
		( = threshold threshold_1 )
		( = a a_0 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( threshold Int )( a ( Array Int Int ) )( count Int )( n! Int )( i! Int )( threshold! Int )( a! ( Array Int Int ) )( count! Int )( n_0 Int )( i_0 Int )( threshold_0 Int )( a_0 ( Array Int Int ) )( count_0 Int )( threshold_1 Int )( i_1 Int )( i_2 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = threshold! threshold )
			( = a! a )
			( = count! count )
		)
		( and
			( < i n )
			( > ( select a i ) threshold )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = count! ( + count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = threshold! threshold )
		)
		( and
			( < i n )
			( not ( > ( select a i ) threshold ) )
			( = n! n )
			( = i! i )
			( = threshold! threshold )
			( = a! a )
			( = count! count )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( threshold Int )( a ( Array Int Int ) )( count Int )( n_0 Int )( i_0 Int )( threshold_0 Int )( a_0 ( Array Int Int ) )( count_0 Int )( threshold_1 Int )( i_1 Int )( i_2 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = threshold threshold )
				( = a a )
				( = count count )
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
		( pre-f n i threshold a count n_0 i_0 threshold_0 a_0 count_0 threshold_1 i_1 i_2 count_1  )
		( inv-f n i threshold a count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i threshold a count )
			( trans-f n i threshold a count n! i! threshold! a! count! n_0 i_0 threshold_0 a_0 count_0 threshold_1 i_1 i_2 count_1 )
		)
		( inv-f n! i! threshold! a! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i threshold a count  )
		( post-f n i threshold a count n_0 i_0 threshold_0 a_0 count_0 threshold_1 i_1 i_2 count_1 )
	)
))