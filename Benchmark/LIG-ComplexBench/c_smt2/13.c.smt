(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const N Int )
( declare-const N! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )

( declare-const i_0 Int )
( declare-const N_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const N_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( i Int )( N Int )( a ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( N Int )( a ( Array Int Int ) )( i_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( = N_1 100000 )
		( = i_1 0 )
		( = i_2 0 )
		( = i i_2 )
		( = N N_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( i Int )( N Int )( a ( Array Int Int ) )( i! Int )( N! Int )( a! ( Array Int Int ) )( i_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = N! N )
			( = a! a )
		)
		( and
			( <= i ( * 3 N ) )
			( = a! ( store a ( * 3 i ) 0 ) )
			( = a! ( store a ( + ( * 3 i ) 1 ) 0 ) )
			( = a! ( store a ( + ( * 3 i ) 2 ) 0 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = N! N )
		)
	)
)

( define-fun post-f ( ( i Int )( N Int )( a ( Array Int Int ) )( i_0 Int )( N_0 Int )( a_0 ( Array Int Int ) )( N_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = N N )
				( = a a )
			)
		)
		( not
			( and
				( not ( <= i ( * 3 N ) ) )
				( not ( >= ( select a i ) 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i N a i_0 N_0 a_0 N_1 i_1 i_2  )
		( inv-f i N a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i N a )
			( trans-f i N a i! N! a! i_0 N_0 a_0 N_1 i_1 i_2 )
		)
		( inv-f i! N! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i N a  )
		( post-f i N a i_0 N_0 a_0 N_1 i_1 i_2 )
	)
))