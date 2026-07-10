(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const LIMIT Int )
( declare-const LIMIT! Int )

( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const LIMIT_0 Int )

( define-fun inv-f( ( x Int )( y Int )( LIMIT Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x Int )( y Int )( LIMIT Int )( x_0 Int )( y_0 Int )( LIMIT_0 Int ) ) Bool
	( and
		( <= y_0 LIMIT_0 )
		( = x x_0 )
		( = y y_0 )
		( = LIMIT LIMIT_0 )
	)
)

( define-fun trans-f ( ( x Int )( y Int )( LIMIT Int )( x! Int )( y! Int )( LIMIT! Int )( x_0 Int )( y_0 Int )( LIMIT_0 Int ) ) Bool
	( or
		( and
			( = x! x )
			( = y! y )
			( = LIMIT! LIMIT )
		)
		( and
			( < x 100 )
			( = x! ( + x y ) )
			( = y! y )
			( = LIMIT! LIMIT )
		)
	)
)

( define-fun post-f ( ( x Int )( y Int )( LIMIT Int )( x_0 Int )( y_0 Int )( LIMIT_0 Int ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = y y )
				( = LIMIT LIMIT )
			)
		)
		( not
			( and
				( not ( < x 100 ) )
				( > y 0 )
				( not ( or ( <= y 0 ) ( and ( > y 0 ) ( >= x 100 ) ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x y LIMIT x_0 y_0 LIMIT_0  )
		( inv-f x y LIMIT )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x y LIMIT )
			( trans-f x y LIMIT x! y! LIMIT! x_0 y_0 LIMIT_0 )
		)
		( inv-f x! y! LIMIT! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x y LIMIT  )
		( post-f x y LIMIT x_0 y_0 LIMIT_0 )
	)
))