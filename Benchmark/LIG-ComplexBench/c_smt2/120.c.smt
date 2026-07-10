(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const x Real )
( declare-const x! Real )

( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const x_0 Real )
( declare-const i_1 Int )
( declare-const x_1 Real )

( define-fun inv-f( ( i Int )( n Int )( x Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( n Int )( x Real )( i_0 Int )( n_0 Int )( x_0 Real )( i_1 Int )( x_1 Real ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = x_1 100.0 )
		( = i i_1 )
		( = n n_0 )
		( = x x_1 )
	)
)

( define-fun trans-f ( ( i Int )( n Int )( x Real )( i! Int )( n! Int )( x! Real )( i_0 Int )( n_0 Int )( x_0 Real )( i_1 Int )( x_1 Real ) ) Bool
	( or
		( and
			( = i! i )
			( = n! n )
			( = x! x )
		)
		( and
			( < i n )
			( = x! ( - x (/ 10000000000000001 100000000000000000) ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( i Int )( n Int )( x Real )( i_0 Int )( n_0 Int )( x_0 Real )( i_1 Int )( x_1 Real ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = n n )
				( = x x )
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
		( pre-f i n x i_0 n_0 x_0 i_1 x_1  )
		( inv-f i n x )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i n x )
			( trans-f i n x i! n! x! i_0 n_0 x_0 i_1 x_1 )
		)
		( inv-f i! n! x! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i n x  )
		( post-f i n x i_0 n_0 x_0 i_1 x_1 )
	)
))