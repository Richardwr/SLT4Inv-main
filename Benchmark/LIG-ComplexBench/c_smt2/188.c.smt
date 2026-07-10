(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a Int )
( declare-const a! Int )
( declare-const b Int )
( declare-const b! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const r Int )
( declare-const r! Int )

( declare-const a_0 Int )
( declare-const b_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const r_0 Int )
( declare-const x_1 Int )
( declare-const y_1 Int )

( define-fun inv-f( ( a Int )( b Int )( x Int )( y Int )( r Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a Int )( b Int )( x Int )( y Int )( r Int )( a_0 Int )( b_0 Int )( x_0 Int )( y_0 Int )( r_0 Int )( x_1 Int )( y_1 Int ) ) Bool
	( and
		( > a_0 0 )
		( > b_0 0 )
		( = x_1 a_0 )
		( = y_1 b_0 )
		( = a a_0 )
		( = b b_0 )
		( = x x_1 )
		( = y y_1 )
		( = r r_0 )
	)
)

( define-fun trans-f ( ( a Int )( b Int )( x Int )( y Int )( r Int )( a! Int )( b! Int )( x! Int )( y! Int )( r! Int )( a_0 Int )( b_0 Int )( x_0 Int )( y_0 Int )( r_0 Int )( x_1 Int )( y_1 Int ) ) Bool
	( or
		( and
			( = a! a )
			( = b! b )
			( = x! x )
			( = y! y )
			( = r! r )
		)
		( and
			( not ( = y 0 ) )
			( = r! ( mod x y ) )
			( = x! y )
			( = y! r )
			( = a! a )
			( = b! b )
		)
	)
)

( define-fun post-f ( ( a Int )( b Int )( x Int )( y Int )( r Int )( a_0 Int )( b_0 Int )( x_0 Int )( y_0 Int )( r_0 Int )( x_1 Int )( y_1 Int ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = b b )
				( = x x )
				( = y y )
				( = r r )
			)
		)
		( not
			( and
				( not ( not ( = y 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f a b x y r a_0 b_0 x_0 y_0 r_0 x_1 y_1  )
		( inv-f a b x y r )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a b x y r )
			( trans-f a b x y r a! b! x! y! r! a_0 b_0 x_0 y_0 r_0 x_1 y_1 )
		)
		( inv-f a! b! x! y! r! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a b x y r  )
		( post-f a b x y r a_0 b_0 x_0 y_0 r_0 x_1 y_1 )
	)
))