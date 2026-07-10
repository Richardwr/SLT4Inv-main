(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const len Int )
( declare-const len! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const a_0 ( Array Int Int ) )
( declare-const len_0 Int )
( declare-const i_0 Int )
( declare-const len_1 Int )

( define-fun inv-f( ( a ( Array Int Int ) )( len Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a ( Array Int Int ) )( len Int )( i Int )( a_0 ( Array Int Int ) )( len_0 Int )( i_0 Int )( len_1 Int ) ) Bool
	( and
		( = len_1 0 )
		( = a a_0 )
		( = len len_1 )
		( = i i_0 )
	)
)

( define-fun trans-f ( ( a ( Array Int Int ) )( len Int )( i Int )( a! ( Array Int Int ) )( len! Int )( i! Int )( a_0 ( Array Int Int ) )( len_0 Int )( i_0 Int )( len_1 Int ) ) Bool
	( or
		( and
			( = a! a )
			( = len! len )
			( = i! i )
		)
		( and
			( = len 4 )
			( = len! 0 )
			( = a! ( store a len 0 ) )
			( = len! ( + len 1 ) )
			( = i! i )
		)
		( and
			( not ( = len 4 ) )
			( = a! a )
			( = len! len )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( a ( Array Int Int ) )( len Int )( i Int )( a_0 ( Array Int Int ) )( len_0 Int )( i_0 Int )( len_1 Int ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = len len )
				( = i i )
			)
		)
		( not
			( and
				( not ( and ( >= len 0 ) ( < len 5 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f a len i a_0 len_0 i_0 len_1  )
		( inv-f a len i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a len i )
			( trans-f a len i a! len! i! a_0 len_0 i_0 len_1 )
		)
		( inv-f a! len! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a len i  )
		( post-f a len i a_0 len_0 i_0 len_1 )
	)
))