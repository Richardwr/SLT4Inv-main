(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const S Int )
( declare-const S! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )

( declare-const S_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( S Int )( a ( Array Int Int ) )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( S Int )( a ( Array Int Int ) )( S_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( > S_0 1 )
		( = i_0 0 )
		( = i_1 0 )
		( = i_2 0 )
		( = S S_0 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( S Int )( a ( Array Int Int ) )( i Int )( S! Int )( a! ( Array Int Int ) )( i! Int )( S_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = S! S )
			( = a! a )
			( = i! i )
		)
		( and
			( < i S )
			( = a! ( store a i ( * ( - i 1 ) ( + i 1 ) ) ) )
			( = i! ( + i 1 ) )
			( = a! ( store a i ( - ( select a i ) ( * i i ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = S! S )
		)
	)
)

( define-fun post-f ( ( S Int )( a ( Array Int Int ) )( i Int )( S_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = S S )
				( = a a )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i S ) )
				( not ( = ( select a i ) ( - 1 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f S a i S_0 a_0 i_0 i_1 i_2  )
		( inv-f S a i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f S a i )
			( trans-f S a i S! a! i! S_0 a_0 i_0 i_1 i_2 )
		)
		( inv-f S! a! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f S a i  )
		( post-f S a i S_0 a_0 i_0 i_1 i_2 )
	)
))