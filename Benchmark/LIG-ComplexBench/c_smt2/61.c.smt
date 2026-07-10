(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x1 Int )
( declare-const x1! Int )
( declare-const x2 Int )
( declare-const x2! Int )
( declare-const x3 Int )
( declare-const x3! Int )
( declare-const d1 Int )
( declare-const d1! Int )
( declare-const d2 Int )
( declare-const d2! Int )
( declare-const d3 Int )
( declare-const d3! Int )

( declare-const x1_0 Int )
( declare-const x2_0 Int )
( declare-const x3_0 Int )
( declare-const d1_0 Int )
( declare-const d2_0 Int )
( declare-const d3_0 Int )

( define-fun inv-f( ( x1 Int )( x2 Int )( x3 Int )( d1 Int )( d2 Int )( d3 Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x1 Int )( x2 Int )( x3 Int )( d1 Int )( d2 Int )( d3 Int )( x1_0 Int )( x2_0 Int )( x3_0 Int )( d1_0 Int )( d2_0 Int )( d3_0 Int ) ) Bool
	( and
		( = x1 x1_0 )
		( = x2 x2_0 )
		( = x3 x3_0 )
		( = d1 d1_0 )
		( = d2 d2_0 )
		( = d3 d3_0 )
	)
)

( define-fun trans-f ( ( x1 Int )( x2 Int )( x3 Int )( d1 Int )( d2 Int )( d3 Int )( x1! Int )( x2! Int )( x3! Int )( d1! Int )( d2! Int )( d3! Int )( x1_0 Int )( x2_0 Int )( x3_0 Int )( d1_0 Int )( d2_0 Int )( d3_0 Int ) ) Bool
	( or
		( and
			( = x1! x1 )
			( = x2! x2 )
			( = x3! x3 )
			( = d1! d1 )
			( = d2! d2 )
			( = d3! d3 )
		)
		( and
			( and ( and ( > x1 0 ) ( > x2 0 ) ) ( > x3 0 ) )
			c2
			( = x1! ( - x1 d1 ) )
			( = x2! ( - x2 d2 ) )
			( = x3! ( - x3 d3 ) )
			( = d1! d1 )
			( = d2! d2 )
			( = d3! d3 )
		)
		( and
			( and ( and ( > x1 0 ) ( > x2 0 ) ) ( > x3 0 ) )
			( not c2 )
			( = x1! x1 )
			( = x2! x2 )
			( = x3! x3 )
			( = d1! d1 )
			( = d2! d2 )
			( = d3! d3 )
		)
	)
)

( define-fun post-f ( ( x1 Int )( x2 Int )( x3 Int )( d1 Int )( d2 Int )( d3 Int )( x1_0 Int )( x2_0 Int )( x3_0 Int )( d1_0 Int )( d2_0 Int )( d3_0 Int ) ) Bool
	( or
		( not
			( and
				( = x1 x1 )
				( = x2 x2 )
				( = x3 x3 )
				( = d1 d1 )
				( = d2 d2 )
				( = d3 d3 )
			)
		)
		( not
			( and
				( not ( and ( and ( > x1 0 ) ( > x2 0 ) ) ( > x3 0 ) ) )
				( not ( and ( and ( = x1 0 ) ( = x2 0 ) ) ( = x3 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x1 x2 x3 d1 d2 d3 x1_0 x2_0 x3_0 d1_0 d2_0 d3_0  )
		( inv-f x1 x2 x3 d1 d2 d3 )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x1 x2 x3 d1 d2 d3 )
			( trans-f x1 x2 x3 d1 d2 d3 x1! x2! x3! d1! d2! d3! x1_0 x2_0 x3_0 d1_0 d2_0 d3_0 )
		)
		( inv-f x1! x2! x3! d1! d2! d3! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x1 x2 x3 d1 d2 d3  )
		( post-f x1 x2 x3 d1 d2 d3 x1_0 x2_0 x3_0 d1_0 d2_0 d3_0 )
	)
))