(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const N Int )
( declare-const N! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const b ( Array Int Int ) )
( declare-const b! ( Array Int Int ) )
( declare-const c ( Array Int Int ) )
( declare-const c! ( Array Int Int ) )

( declare-const i_0 Int )
( declare-const N_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const b_0 ( Array Int Int ) )
( declare-const c_0 ( Array Int Int ) )
( declare-const N_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( i Int )( N Int )( x Int )( y Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( c ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( N Int )( x Int )( y Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( c ( Array Int Int ) )( i_0 Int )( N_0 Int )( x_0 Int )( y_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( c_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( = N_1 100000 )
		( and ( < y_0 100000 ) ( > y_0 ( - 100000 ) ) )
		( and ( < x_0 100000 ) ( > x_0 ( - 100000 ) ) )
		( > x_0 y_0 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 1 )
		( = i i_3 )
		( = N N_1 )
		( = x x_0 )
		( = y y_0 )
		( = a a_0 )
		( = b b_0 )
		( = c c_0 )
	)
)

( define-fun trans-f ( ( i Int )( N Int )( x Int )( y Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( c ( Array Int Int ) )( i! Int )( N! Int )( x! Int )( y! Int )( a! ( Array Int Int ) )( b! ( Array Int Int ) )( c! ( Array Int Int ) )( i_0 Int )( N_0 Int )( x_0 Int )( y_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( c_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = N! N )
			( = x! x )
			( = y! y )
			( = a! a )
			( = b! b )
			( = c! c )
		)
		( and
			( < i N )
			( = a! ( store a i x ) )
			( = b! ( store b i y ) )
			( = i! ( + i 1 ) )
			( = c! ( store c i ( - ( select a i ) ( select b i ) ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = N! N )
			( = x! x )
			( = y! y )
		)
	)
)

( define-fun post-f ( ( i Int )( N Int )( x Int )( y Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( c ( Array Int Int ) )( i_0 Int )( N_0 Int )( x_0 Int )( y_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( c_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = N N )
				( = x x )
				( = y y )
				( = a a )
				( = b b )
				( = c c )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( > ( select c i ) 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i N x y a b c i_0 N_0 x_0 y_0 a_0 b_0 c_0 N_1 i_1 i_2 i_3  )
		( inv-f i N x y a b c )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i N x y a b c )
			( trans-f i N x y a b c i! N! x! y! a! b! c! i_0 N_0 x_0 y_0 a_0 b_0 c_0 N_1 i_1 i_2 i_3 )
		)
		( inv-f i! N! x! y! a! b! c! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i N x y a b c  )
		( post-f i N x y a b c i_0 N_0 x_0 y_0 a_0 b_0 c_0 N_1 i_1 i_2 i_3 )
	)
))