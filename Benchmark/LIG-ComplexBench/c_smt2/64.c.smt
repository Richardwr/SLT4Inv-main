(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const N Int )
( declare-const N! Int )
( declare-const a1 ( Array Int Int ) )
( declare-const a1! ( Array Int Int ) )
( declare-const a2 ( Array Int Int ) )
( declare-const a2! ( Array Int Int ) )
( declare-const a3 ( Array Int Int ) )
( declare-const a3! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const z Int )
( declare-const z! Int )
( declare-const x Int )
( declare-const x! Int )

( declare-const N_0 Int )
( declare-const a1_0 ( Array Int Int ) )
( declare-const a2_0 ( Array Int Int ) )
( declare-const a3_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const z_0 Int )
( declare-const x_0 Int )
( declare-const z_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )
( declare-const x_1 Int )

( define-fun inv-f( ( N Int )( a1 ( Array Int Int ) )( a2 ( Array Int Int ) )( a3 ( Array Int Int ) )( i Int )( z Int )( x Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( N Int )( a1 ( Array Int Int ) )( a2 ( Array Int Int ) )( a3 ( Array Int Int ) )( i Int )( z Int )( x Int )( N_0 Int )( a1_0 ( Array Int Int ) )( a2_0 ( Array Int Int ) )( a3_0 ( Array Int Int ) )( i_0 Int )( z_0 Int )( x_0 Int )( z_1 Int )( i_1 Int )( i_2 Int )( i_3 Int )( x_1 Int ) ) Bool
	( and
		( = z_1 150000 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = x_1 0 )
		( = N N_0 )
		( = a1 a1_0 )
		( = a2 a2_0 )
		( = a3 a3_0 )
		( = i i_3 )
		( = z z_1 )
		( = x x_1 )
	)
)

( define-fun trans-f ( ( N Int )( a1 ( Array Int Int ) )( a2 ( Array Int Int ) )( a3 ( Array Int Int ) )( i Int )( z Int )( x Int )( N! Int )( a1! ( Array Int Int ) )( a2! ( Array Int Int ) )( a3! ( Array Int Int ) )( i! Int )( z! Int )( x! Int )( N_0 Int )( a1_0 ( Array Int Int ) )( a2_0 ( Array Int Int ) )( a3_0 ( Array Int Int ) )( i_0 Int )( z_0 Int )( x_0 Int )( z_1 Int )( i_1 Int )( i_2 Int )( i_3 Int )( x_1 Int ) ) Bool
	( or
		( and
			( = N! N )
			( = a1! a1 )
			( = a2! a2 )
			( = a3! a3 )
			( = i! i )
			( = z! z )
			( = x! x )
		)
		( and
			( < x N )
			( not ( = i z ) )
			( = a1! ( store a1 i true ) )
			( = a2! ( store a2 i true ) )
			( = a3! ( store a3 i true ) )
			( = i! ( + i 1 ) )
			( = a2! ( store a2 i ( select a1 i ) ) )
			( = i! ( + i 1 ) )
			( = a3! ( store a3 i ( select a2 i ) ) )
			( = a3! ( store a3 i ( select a1 i ) ) )
			( = i! ( + i 1 ) )
			( = x! ( + x 1 ) )
			( = N! N )
			( = z! z )
		)
		( and
			( < x N )
			( not ( not ( = i z ) ) )
			( = N! N )
			( = a1! a1 )
			( = a2! a2 )
			( = a3! a3 )
			( = i! i )
			( = z! z )
			( = x! x )
		)
	)
)

( define-fun post-f ( ( N Int )( a1 ( Array Int Int ) )( a2 ( Array Int Int ) )( a3 ( Array Int Int ) )( i Int )( z Int )( x Int )( N_0 Int )( a1_0 ( Array Int Int ) )( a2_0 ( Array Int Int ) )( a3_0 ( Array Int Int ) )( i_0 Int )( z_0 Int )( x_0 Int )( z_1 Int )( i_1 Int )( i_2 Int )( i_3 Int )( x_1 Int ) ) Bool
	( or
		( not
			( and
				( = N N )
				( = a1 a1 )
				( = a2 a2 )
				( = a3 a3 )
				( = i i )
				( = z z )
				( = x x )
			)
		)
		( not
			( and
				( not ( < x N ) )
				( not ( = ( select a1 x ) ( select a3 x ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f N a1 a2 a3 i z x N_0 a1_0 a2_0 a3_0 i_0 z_0 x_0 z_1 i_1 i_2 i_3 x_1  )
		( inv-f N a1 a2 a3 i z x )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f N a1 a2 a3 i z x )
			( trans-f N a1 a2 a3 i z x N! a1! a2! a3! i! z! x! N_0 a1_0 a2_0 a3_0 i_0 z_0 x_0 z_1 i_1 i_2 i_3 x_1 )
		)
		( inv-f N! a1! a2! a3! i! z! x! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f N a1 a2 a3 i z x  )
		( post-f N a1 a2 a3 i z x N_0 a1_0 a2_0 a3_0 i_0 z_0 x_0 z_1 i_1 i_2 i_3 x_1 )
	)
))