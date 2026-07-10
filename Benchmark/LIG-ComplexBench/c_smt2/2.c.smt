(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const N Int )
( declare-const N! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const b ( Array Int Int ) )
( declare-const b! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const sum Int )
( declare-const sum! Int )

( declare-const N_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const b_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const sum_0 Int )
( declare-const sum_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i Int )( sum Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i Int )( sum Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( i_0 Int )( sum_0 Int )( sum_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( = sum_1 0 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = N N_0 )
		( = a a_0 )
		( = b b_0 )
		( = i i_3 )
		( = sum sum_1 )
	)
)

( define-fun trans-f ( ( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i Int )( sum Int )( N! Int )( a! ( Array Int Int ) )( b! ( Array Int Int ) )( i! Int )( sum! Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( i_0 Int )( sum_0 Int )( sum_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = N! N )
			( = a! a )
			( = b! b )
			( = i! i )
			( = sum! sum )
		)
		( and
			( < i N )
			( = a! ( store a i i ) )
			( = i! ( + i 1 ) )
			( = b! ( store b ( - ( - N i ) 1 ) i ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( - ( select a i ) ( select b ( - ( - N i ) 1 ) ) ) ) )
			( = i! ( + i 1 ) )
			( = N! N )
		)
	)
)

( define-fun post-f ( ( N Int )( a ( Array Int Int ) )( b ( Array Int Int ) )( i Int )( sum Int )( N_0 Int )( a_0 ( Array Int Int ) )( b_0 ( Array Int Int ) )( i_0 Int )( sum_0 Int )( sum_1 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = N N )
				( = a a )
				( = b b )
				( = i i )
				( = sum sum )
			)
		)
		( not
			( and
				( not ( < i N ) )
				( not ( = sum 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f N a b i sum N_0 a_0 b_0 i_0 sum_0 sum_1 i_1 i_2 i_3  )
		( inv-f N a b i sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f N a b i sum )
			( trans-f N a b i sum N! a! b! i! sum! N_0 a_0 b_0 i_0 sum_0 sum_1 i_1 i_2 i_3 )
		)
		( inv-f N! a! b! i! sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f N a b i sum  )
		( post-f N a b i sum N_0 a_0 b_0 i_0 sum_0 sum_1 i_1 i_2 i_3 )
	)
))