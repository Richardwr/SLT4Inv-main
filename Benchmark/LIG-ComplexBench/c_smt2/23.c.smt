(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x Real )
( declare-const x! Real )
( declare-const y Real )
( declare-const y! Real )
( declare-const z Real )
( declare-const z! Real )

( declare-const x_0 Real )
( declare-const y_0 Real )
( declare-const z_0 Real )
( declare-const x_1 Real )
( declare-const y_1 Real )
( declare-const z_1 Real )

( define-fun inv-f( ( x Real )( y Real )( z Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x Real )( y Real )( z Real )( x_0 Real )( y_0 Real )( z_0 Real )( x_1 Real )( y_1 Real )( z_1 Real ) ) Bool
	( and
		( = x_1 1.0 )
		( = y_1 10000000.0 )
		( = z_1 42.0 )
		( = x x_1 )
		( = y y_1 )
		( = z z_1 )
	)
)

( define-fun trans-f ( ( x Real )( y Real )( z Real )( x! Real )( y! Real )( z! Real )( x_0 Real )( y_0 Real )( z_0 Real )( x_1 Real )( y_1 Real )( z_1 Real ) ) Bool
	( or
		( and
			( = x! x )
			( = y! y )
			( = z! z )
		)
		( and
			( < x y )
			( = x! ( + x 1.0 ) )
			( = y! ( - y 1.0 ) )
			( = z! ( + z 1.0 ) )
		)
	)
)

( define-fun post-f ( ( x Real )( y Real )( z Real )( x_0 Real )( y_0 Real )( z_0 Real )( x_1 Real )( y_1 Real )( z_1 Real ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = y y )
				( = z z )
			)
		)
		( not
			( and
				( not ( < x y ) )
				( not ( and ( >= z 0.0 ) ( <= z 100000000.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x y z x_0 y_0 z_0 x_1 y_1 z_1  )
		( inv-f x y z )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x y z )
			( trans-f x y z x! y! z! x_0 y_0 z_0 x_1 y_1 z_1 )
		)
		( inv-f x! y! z! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x y z  )
		( post-f x y z x_0 y_0 z_0 x_1 y_1 z_1 )
	)
))