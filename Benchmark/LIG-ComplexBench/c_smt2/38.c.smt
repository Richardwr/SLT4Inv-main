(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const n_0 Int )
( declare-const x_0 Int )
( declare-const i_0 Int )

( define-fun inv-f( ( n Int )( x Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( x Int )( i Int )( n_0 Int )( x_0 Int )( i_0 Int ) ) Bool
	( and
		( and ( <= 0 n_0 ) ( <= n_0 1000 ) )
		( = n n_0 )
		( = x x_0 )
		( = i i_0 )
	)
)

( define-fun trans-f ( ( n Int )( x Int )( i Int )( n! Int )( x! Int )( i! Int )( n_0 Int )( x_0 Int )( i_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = x! x )
			( = i! i )
		)
		( and
			( < i n )
			( = x! ( store x i 0 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( x Int )( i Int )( n_0 Int )( x_0 Int )( i_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = x x )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( = ( select x i ) 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n x i n_0 x_0 i_0  )
		( inv-f n x i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n x i )
			( trans-f n x i n! x! i! n_0 x_0 i_0 )
		)
		( inv-f n! x! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n x i  )
		( post-f n x i n_0 x_0 i_0 )
	)
))