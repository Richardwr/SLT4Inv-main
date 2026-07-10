(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const S Int )
( declare-const S! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const acopy ( Array Int Int ) )
( declare-const acopy! ( Array Int Int ) )

( declare-const S_0 Int )
( declare-const i_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const acopy_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( S Int )( i Int )( a ( Array Int Int ) )( acopy ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( S Int )( i Int )( a ( Array Int Int ) )( acopy ( Array Int Int ) )( S_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( acopy_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( > S_0 1 )
		( < S_0 1073741823 )
		( = i_1 0 )
		( = i_2 0 )
		( = S S_0 )
		( = i i_2 )
		( = a a_0 )
		( = acopy acopy_0 )
	)
)

( define-fun trans-f ( ( S Int )( i Int )( a ( Array Int Int ) )( acopy ( Array Int Int ) )( S! Int )( i! Int )( a! ( Array Int Int ) )( acopy! ( Array Int Int ) )( S_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( acopy_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = S! S )
			( = i! i )
			( = a! a )
			( = acopy! acopy )
		)
		( and
			( < i ( * 2 S ) )
			( = acopy! ( store acopy ( - ( * 2 S ) ( + i 1 ) ) ( select a ( - ( * 2 S ) ( + i 1 ) ) ) ) )
			( = acopy! ( store acopy i ( select a i ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = S! S )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( S Int )( i Int )( a ( Array Int Int ) )( acopy ( Array Int Int ) )( S_0 Int )( i_0 Int )( a_0 ( Array Int Int ) )( acopy_0 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = S S )
				( = i i )
				( = a a )
				( = acopy acopy )
			)
		)
		( not
			( and
				( not ( < i ( * 2 S ) ) )
				( not ( = ( select acopy i ) ( select a i ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f S i a acopy S_0 i_0 a_0 acopy_0 i_1 i_2  )
		( inv-f S i a acopy )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f S i a acopy )
			( trans-f S i a acopy S! i! a! acopy! S_0 i_0 a_0 acopy_0 i_1 i_2 )
		)
		( inv-f S! i! a! acopy! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f S i a acopy  )
		( post-f S i a acopy S_0 i_0 a_0 acopy_0 i_1 i_2 )
	)
))