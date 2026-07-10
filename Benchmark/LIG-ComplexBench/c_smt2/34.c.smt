(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const LARGE_INT Int )
( declare-const LARGE_INT! Int )

( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const LARGE_INT_0 Int )
( declare-const x_1 Int )

( define-fun inv-f( ( x Int )( y Int )( LARGE_INT Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x Int )( y Int )( LARGE_INT Int )( x_0 Int )( y_0 Int )( LARGE_INT_0 Int )( x_1 Int ) ) Bool
	( and
		( = x_1 ( - 50 ) )
		( = x x_1 )
		( = y y_0 )
		( = LARGE_INT LARGE_INT_0 )
	)
)

( define-fun trans-f ( ( x Int )( y Int )( LARGE_INT Int )( x! Int )( y! Int )( LARGE_INT! Int )( x_0 Int )( y_0 Int )( LARGE_INT_0 Int )( x_1 Int ) ) Bool
	( or
		( and
			( = x! x )
			( = y! y )
			( = LARGE_INT! LARGE_INT )
		)
		( and
			( < x 0 )
			( = x! ( + x y ) )
			( = y! ( + y 1 ) )
			( = LARGE_INT! LARGE_INT )
		)
	)
)

( define-fun post-f ( ( x Int )( y Int )( LARGE_INT Int )( x_0 Int )( y_0 Int )( LARGE_INT_0 Int )( x_1 Int ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = y y )
				( = LARGE_INT LARGE_INT )
			)
		)
		( not
			( and
				( not ( < x 0 ) )
				( not ( > y 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x y LARGE_INT x_0 y_0 LARGE_INT_0 x_1  )
		( inv-f x y LARGE_INT )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x y LARGE_INT )
			( trans-f x y LARGE_INT x! y! LARGE_INT! x_0 y_0 LARGE_INT_0 x_1 )
		)
		( inv-f x! y! LARGE_INT! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x y LARGE_INT  )
		( post-f x y LARGE_INT x_0 y_0 LARGE_INT_0 x_1 )
	)
))