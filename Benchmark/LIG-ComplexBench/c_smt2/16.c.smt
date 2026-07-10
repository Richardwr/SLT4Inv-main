(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const x Real )
( declare-const x! Real )

( declare-const i_0 Int )
( declare-const x_0 Real )
( declare-const x_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( x Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( x Real )( i_0 Int )( x_0 Real )( x_1 Real )( i_1 Int ) ) Bool
	( and
		( = x_1 0 )
		( and ( >= x_1 ( - 100.0 ) ) ( <= x_1 100.0 ) )
		( = i_1 0 )
		( = i i_1 )
		( = x x_1 )
	)
)

( define-fun trans-f ( ( i Int )( x Real )( i! Int )( x! Real )( i_0 Int )( x_0 Real )( x_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = x! x )
		)
		( and
			( < i 3000000 )
			( = x! ( / x (/ 30999999 10000000) ) )
			( = x! ( * x (/ 30999999 10000000) ) )
			( = i! ( + i 1 ) )
		)
	)
)

( define-fun post-f ( ( i Int )( x Real )( i_0 Int )( x_0 Real )( x_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = x x )
			)
		)
		( not
			( and
				( not ( < i 3000000 ) )
				( not ( and ( >= x ( - 1000.0 ) ) ( <= x 1000.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i x i_0 x_0 x_1 i_1  )
		( inv-f i x )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i x )
			( trans-f i x i! x! i_0 x_0 x_1 i_1 )
		)
		( inv-f i! x! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i x  )
		( post-f i x i_0 x_0 x_1 i_1 )
	)
))