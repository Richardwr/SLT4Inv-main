(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x Int )
( declare-const x! Int )
( declare-const z Int )
( declare-const z! Int )

( declare-const x_0 Int )
( declare-const z_0 Int )

( define-fun inv-f( ( x Int )( z Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x Int )( z Int )( x_0 Int )( z_0 Int ) ) Bool
	( and
		( = x x_0 )
		( = z z_0 )
	)
)

( define-fun trans-f ( ( x Int )( z Int )( x! Int )( z! Int )( x_0 Int )( z_0 Int ) ) Bool
	( or
		( and
			( = x! x )
			( = z! z )
		)
		( and
			( and ( < x 100 ) ( > z 100 ) )
			tmp
			( = x! ( + x 1 ) )
			( = x! ( - x 1 ) )
			( = z! ( - z 1 ) )
		)
		( and
			( and ( < x 100 ) ( > z 100 ) )
			( not tmp )
			( = x! x )
			( = z! z )
		)
	)
)

( define-fun post-f ( ( x Int )( z Int )( x_0 Int )( z_0 Int ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = z z )
			)
		)
		( not
			( and
				( not ( and ( < x 100 ) ( > z 100 ) ) )
				( not ( or ( >= x 100 ) ( <= z 100 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x z x_0 z_0  )
		( inv-f x z )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x z )
			( trans-f x z x! z! x_0 z_0 )
		)
		( inv-f x! z! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x z  )
		( post-f x z x_0 z_0 )
	)
))