(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const count Int )
( declare-const count! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const all_nonnegative Int )
( declare-const all_nonnegative! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const count_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const count_1 Int )
( declare-const all_nonnegative_0 Int )

( define-fun inv-f( ( n Int )( i Int )( count Int )( a ( Array Int Int ) )( all_nonnegative Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( count Int )( a ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( count_1 Int )( all_nonnegative_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = count_1 0 )
		( = all_nonnegative_0 1 )
		( = n n_0 )
		( = i i_2 )
		( = count count_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( count Int )( a ( Array Int Int ) )( all_nonnegative Int )( n! Int )( i! Int )( count! Int )( a! ( Array Int Int ) )( all_nonnegative! Int )( n_0 Int )( i_0 Int )( count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( count_1 Int )( all_nonnegative_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = count! count )
			( = a! a )
			( = all_nonnegative! all_nonnegative )
		)
		( and
			( < i n )
			( < ( select a i ) 0 )
			( = a! ( store a i ( + i 1 ) ) )
			( = i! ( + i 1 ) )
			( = count! ( + count 1 ) )
			( = all_nonnegative! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < ( select a i ) 0 ) )
			( = n! n )
			( = i! i )
			( = count! count )
			( = a! a )
			( = all_nonnegative! all_nonnegative )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( count Int )( a ( Array Int Int ) )( all_nonnegative Int )( n_0 Int )( i_0 Int )( count_0 Int )( a_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( count_1 Int )( all_nonnegative_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = count count )
				( = a a )
				( = all_nonnegative all_nonnegative )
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
		( pre-f n i count a all_nonnegative n_0 i_0 count_0 a_0 i_1 i_2 count_1 all_nonnegative_0  )
		( inv-f n i count a all_nonnegative )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i count a all_nonnegative )
			( trans-f n i count a all_nonnegative n! i! count! a! all_nonnegative! n_0 i_0 count_0 a_0 i_1 i_2 count_1 all_nonnegative_0 )
		)
		( inv-f n! i! count! a! all_nonnegative! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i count a all_nonnegative  )
		( post-f n i count a all_nonnegative n_0 i_0 count_0 a_0 i_1 i_2 count_1 all_nonnegative_0 )
	)
))