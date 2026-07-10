(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const A Real )
( declare-const A! Real )
( declare-const B Real )
( declare-const B! Real )
( declare-const X Real )
( declare-const X! Real )
( declare-const i Int )
( declare-const i! Int )

( declare-const A_0 Real )
( declare-const B_0 Real )
( declare-const X_0 Real )
( declare-const i_0 Int )
( declare-const A_1 Real )
( declare-const B_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( A Real )( B Real )( X Real )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( A Real )( B Real )( X Real )( i Int )( A_0 Real )( B_0 Real )( X_0 Real )( i_0 Int )( A_1 Real )( B_1 Real )( i_1 Int ) ) Bool
	( and
		( = A_1 0.0 )
		( = B_1 0.0 )
		( and ( >= X_0 ( - 20.0 ) ) ( <= X_0 20.0 ) )
		( = i_1 0 )
		( = A A_1 )
		( = B B_1 )
		( = X X_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( A Real )( B Real )( X Real )( i Int )( A! Real )( B! Real )( X! Real )( i! Int )( A_0 Real )( B_0 Real )( X_0 Real )( i_0 Int )( A_1 Real )( B_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = A! A )
			( = B! B )
			( = X! X )
			( = i! i )
		)
		( and
			( < i 3600000 )
			( = X! B )
			( = B! ( - B ( * ( - ( - ( * 2.0 B ) A ) X ) (/ 499999989 100000000000) ) ) )
			( = A! X )
			( = i! ( + i 1 ) )
		)
	)
)

( define-fun post-f ( ( A Real )( B Real )( X Real )( i Int )( A_0 Real )( B_0 Real )( X_0 Real )( i_0 Int )( A_1 Real )( B_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = A A )
				( = B B )
				( = X X )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i 3600000 ) )
				( not ( and ( >= A ( - 100.0 ) ) ( <= A 100.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f A B X i A_0 B_0 X_0 i_0 A_1 B_1 i_1  )
		( inv-f A B X i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f A B X i )
			( trans-f A B X i A! B! X! i! A_0 B_0 X_0 i_0 A_1 B_1 i_1 )
		)
		( inv-f A! B! X! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f A B X i  )
		( post-f A B X i A_0 B_0 X_0 i_0 A_1 B_1 i_1 )
	)
))