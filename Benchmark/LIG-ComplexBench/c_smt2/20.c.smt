(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const E0 Real )
( declare-const E0! Real )
( declare-const E1 Real )
( declare-const E1! Real )
( declare-const S Real )
( declare-const S! Real )
( declare-const i Int )
( declare-const i! Int )

( declare-const E0_0 Real )
( declare-const E1_0 Real )
( declare-const S_0 Real )
( declare-const i_0 Int )
( declare-const E1_1 Real )
( declare-const S_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( E0 Real )( E1 Real )( S Real )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( E0 Real )( E1 Real )( S Real )( i Int )( E0_0 Real )( E1_0 Real )( S_0 Real )( i_0 Int )( E1_1 Real )( S_1 Real )( i_1 Int ) ) Bool
	( and
		( = E1_1 0 )
		( = S_1 0 )
		( and ( >= E0_0 ( - 1.0 ) ) ( <= E0_0 1.0 ) )
		( = i_1 0 )
		( = E0 E0_0 )
		( = E1 E1_1 )
		( = S S_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( E0 Real )( E1 Real )( S Real )( i Int )( E0! Real )( E1! Real )( S! Real )( i! Int )( E0_0 Real )( E1_0 Real )( S_0 Real )( i_0 Int )( E1_1 Real )( S_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = E0! E0 )
			( = E1! E1 )
			( = S! S )
			( = i! i )
		)
		( and
			( <= i 1000000 )
			( = S! ( - ( + ( * (/ 99899999999999999 100000000000000000) S ) E0 ) E1 ) )
			( = E1! E0 )
			( = i! ( + i 1 ) )
			( = E0! E0 )
		)
	)
)

( define-fun post-f ( ( E0 Real )( E1 Real )( S Real )( i Int )( E0_0 Real )( E1_0 Real )( S_0 Real )( i_0 Int )( E1_1 Real )( S_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = E0 E0 )
				( = E1 E1 )
				( = S S )
				( = i i )
			)
		)
		( not
			( and
				( not ( <= i 1000000 ) )
				( not ( and ( >= S ( - 10000.0 ) ) ( <= S 10000.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f E0 E1 S i E0_0 E1_0 S_0 i_0 E1_1 S_1 i_1  )
		( inv-f E0 E1 S i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f E0 E1 S i )
			( trans-f E0 E1 S i E0! E1! S! i! E0_0 E1_0 S_0 i_0 E1_1 S_1 i_1 )
		)
		( inv-f E0! E1! S! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f E0 E1 S i  )
		( post-f E0 E1 S i E0_0 E1_0 S_0 i_0 E1_1 S_1 i_1 )
	)
))