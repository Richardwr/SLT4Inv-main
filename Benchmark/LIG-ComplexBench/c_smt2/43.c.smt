(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )

( declare-const n_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const y_1 Int )

( define-fun inv-f( ( n Int )( x Int )( y Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( x Int )( y Int )( n_0 Int )( x_0 Int )( y_0 Int )( y_1 Int ) ) Bool
	( and
		( = y_1 0 )
		( = n n_0 )
		( = x x_0 )
		( = y y_1 )
	)
)

( define-fun trans-f ( ( n Int )( x Int )( y Int )( n! Int )( x! Int )( y! Int )( n_0 Int )( x_0 Int )( y_0 Int )( y_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = x! x )
			( = y! y )
		)
		( and
			( > x 0 )
			( = x! ( - x 1 ) )
			( = y! ( + y 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( x Int )( y Int )( n_0 Int )( x_0 Int )( y_0 Int )( y_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = x x )
				( = y y )
			)
		)
		( not
			( and
				( not ( > x 0 ) )
				( not ( = y n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n x y n_0 x_0 y_0 y_1  )
		( inv-f n x y )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n x y )
			( trans-f n x y n! x! y! n_0 x_0 y_0 y_1 )
		)
		( inv-f n! x! y! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n x y  )
		( post-f n x y n_0 x_0 y_0 y_1 )
	)
))