(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const z Int )
( declare-const z! Int )
( declare-const w Int )
( declare-const w! Int )

( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const z_0 Int )
( declare-const w_0 Int )
( declare-const x_1 Int )
( declare-const y_1 Int )
( declare-const z_1 Int )
( declare-const w_1 Int )

( define-fun inv-f( ( x Int )( y Int )( z Int )( w Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x Int )( y Int )( z Int )( w Int )( x_0 Int )( y_0 Int )( z_0 Int )( w_0 Int )( x_1 Int )( y_1 Int )( z_1 Int )( w_1 Int ) ) Bool
	( and
		( = x_1 ( = y_0 ( = z_0 ( = w_0 0 ) ) ) )
		( = y_1 ( = z_0 ( = w_0 0 ) ) )
		( = z_1 ( = w_0 0 ) )
		( = w_1 0 )
		( = x x_1 )
		( = y y_1 )
		( = z z_1 )
		( = w w_1 )
	)
)

( define-fun trans-f ( ( x Int )( y Int )( z Int )( w Int )( x! Int )( y! Int )( z! Int )( w! Int )( x_0 Int )( y_0 Int )( z_0 Int )( w_0 Int )( x_1 Int )( y_1 Int )( z_1 Int )( w_1 Int ) ) Bool
	( or
		( and
			( = x! x )
			( = y! y )
			( = z! z )
			( = w! w )
		)
		( and
			( < y 10000 )
			( and ( > y ( * 10 w ) ) ( >= z ( * 100 x ) ) )
			( = x! ( + x 1 ) )
			( = y! ( + y 100 ) )
			( = x! ( + x 1 ) )
			( = y! ( + y 1 ) )
			( = y! ( - y ) )
			( = w! ( + w 1 ) )
			( = z! ( + z 10 ) )
		)
		( and
			( < y 10000 )
			( not ( and ( > y ( * 10 w ) ) ( >= z ( * 100 x ) ) ) )
			( = x! x )
			( = y! y )
			( = z! z )
			( = w! w )
		)
	)
)

( define-fun post-f ( ( x Int )( y Int )( z Int )( w Int )( x_0 Int )( y_0 Int )( z_0 Int )( w_0 Int )( x_1 Int )( y_1 Int )( z_1 Int )( w_1 Int ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = y y )
				( = z z )
				( = w w )
			)
		)
		( not
			( and
				( not ( < y 10000 ) )
				( not ( and ( >= x 4 ) ( <= y 2 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x y z w x_0 y_0 z_0 w_0 x_1 y_1 z_1 w_1  )
		( inv-f x y z w )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x y z w )
			( trans-f x y z w x! y! z! w! x_0 y_0 z_0 w_0 x_1 y_1 z_1 w_1 )
		)
		( inv-f x! y! z! w! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x y z w  )
		( post-f x y z w x_0 y_0 z_0 w_0 x_1 y_1 z_1 w_1 )
	)
))