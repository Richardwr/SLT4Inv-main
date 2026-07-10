(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x0 Real )
( declare-const x0! Real )
( declare-const x1 Real )
( declare-const x1! Real )
( declare-const x2 Real )
( declare-const x2! Real )
( declare-const i Int )
( declare-const i! Int )

( declare-const x0_0 Real )
( declare-const x1_0 Real )
( declare-const x2_0 Real )
( declare-const i_0 Int )
( declare-const x0_1 Real )
( declare-const x1_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( x0 Real )( x1 Real )( x2 Real )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x0 Real )( x1 Real )( x2 Real )( i Int )( x0_0 Real )( x1_0 Real )( x2_0 Real )( i_0 Int )( x0_1 Real )( x1_1 Real )( i_1 Int ) ) Bool
	( and
		( = x0_1 ( / 11.0 2.0 ) )
		( = x1_1 ( / 61.0 11.0 ) )
		( = i_1 0 )
		( = x0 x0_1 )
		( = x1 x1_1 )
		( = x2 x2_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( x0 Real )( x1 Real )( x2 Real )( i Int )( x0! Real )( x1! Real )( x2! Real )( i! Int )( x0_0 Real )( x1_0 Real )( x2_0 Real )( i_0 Int )( x0_1 Real )( x1_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = x0! x0 )
			( = x1! x1 )
			( = x2! x2 )
			( = i! i )
		)
		( and
			( < i 100 )
			( = x2! ( - 111.0 ( / ( - 1130.0 ( / 3000.0 x0 ) ) x1 ) ) )
			( = x0! x1 )
			( = x1! x2 )
			( = i! ( + i 1 ) )
		)
	)
)

( define-fun post-f ( ( x0 Real )( x1 Real )( x2 Real )( i Int )( x0_0 Real )( x1_0 Real )( x2_0 Real )( i_0 Int )( x0_1 Real )( x1_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = x0 x0 )
				( = x1 x1 )
				( = x2 x2 )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i 100 ) )
				( not ( and ( >= x0 99.0 ) ( <= x0 101.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x0 x1 x2 i x0_0 x1_0 x2_0 i_0 x0_1 x1_1 i_1  )
		( inv-f x0 x1 x2 i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x0 x1 x2 i )
			( trans-f x0 x1 x2 i x0! x1! x2! i! x0_0 x1_0 x2_0 i_0 x0_1 x1_1 i_1 )
		)
		( inv-f x0! x1! x2! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x0 x1 x2 i  )
		( post-f x0 x1 x2 i x0_0 x1_0 x2_0 i_0 x0_1 x1_1 i_1 )
	)
))