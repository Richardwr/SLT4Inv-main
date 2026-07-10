(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const x ( Array Int Int ) )
( declare-const x! ( Array Int Int ) )
( declare-const y ( Array Int Int ) )
( declare-const y! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )

( declare-const x_0 ( Array Int Int ) )
( declare-const y_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const i_1 Int )
( declare-const y_1 ( Array Int Int ) )

( define-fun inv-f( ( x ( Array Int Int ) )( y ( Array Int Int ) )( i Int )( j Int )( k Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( x ( Array Int Int ) )( y ( Array Int Int ) )( i Int )( j Int )( k Int )( x_0 ( Array Int Int ) )( y_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( y_1 ( Array Int Int ) ) ) Bool
	( and
		( = i_1 0 )
		( = y_1 ( store y_0 i_1 0 ) )
		( = x x_0 )
		( = y y_1 )
		( = i i_1 )
		( = j j_0 )
		( = k k_0 )
	)
)

( define-fun trans-f ( ( x ( Array Int Int ) )( y ( Array Int Int ) )( i Int )( j Int )( k Int )( x! ( Array Int Int ) )( y! ( Array Int Int ) )( i! Int )( j! Int )( k! Int )( x_0 ( Array Int Int ) )( y_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( y_1 ( Array Int Int ) ) ) Bool
	( or
		( and
			( = x! x )
			( = y! y )
			( = i! i )
			( = j! j )
			( = k! k )
		)
		( and
			( not ( = ( select x i ) 0 ) )
			( = y! ( store y i ( select x i ) ) )
			( = i! ( + i 1 ) )
			( = x! x )
			( = j! j )
			( = k! k )
		)
	)
)

( define-fun post-f ( ( x ( Array Int Int ) )( y ( Array Int Int ) )( i Int )( j Int )( k Int )( x_0 ( Array Int Int ) )( y_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( y_1 ( Array Int Int ) ) ) Bool
	( or
		( not
			( and
				( = x x )
				( = y y )
				( = i i )
				( = j j )
				( = k k )
			)
		)
		( not
			( and
				( not ( not ( = ( select x i ) 0 ) ) )
				( and ( >= k 0 ) ( < k i ) )
				( not ( not ( = ( select y i ) 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f x y i j k x_0 y_0 i_0 j_0 k_0 i_1 y_1  )
		( inv-f x y i j k )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f x y i j k )
			( trans-f x y i j k x! y! i! j! k! x_0 y_0 i_0 j_0 k_0 i_1 y_1 )
		)
		( inv-f x! y! i! j! k! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f x y i j k  )
		( post-f x y i j k x_0 y_0 i_0 j_0 k_0 i_1 y_1 )
	)
))