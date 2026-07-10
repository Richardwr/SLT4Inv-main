(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const parent ( Array Int Int ) )
( declare-const parent! ( Array Int Int ) )
( declare-const ok Int )
( declare-const ok! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const parent_0 ( Array Int Int ) )
( declare-const parent_1 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const ok_0 Int )

( define-fun inv-f( ( n Int )( i Int )( parent ( Array Int Int ) )( ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( parent ( Array Int Int ) )( n_0 Int )( i_0 Int )( parent_0 ( Array Int Int ) )( parent_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = parent_1 ( store parent_0 0 ( - 1 ) ) )
		( = i_1 1 )
		( = i_2 1 )
		( = ok_0 1 )
		( = n n_0 )
		( = i i_2 )
		( = parent parent_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( parent ( Array Int Int ) )( ok Int )( n! Int )( i! Int )( parent! ( Array Int Int ) )( ok! Int )( n_0 Int )( i_0 Int )( parent_0 ( Array Int Int ) )( parent_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = parent! parent )
			( = ok! ok )
		)
		( and
			( < i n )
			( or ( < ( select parent i ) 0 ) ( >= ( select parent i ) i ) )
			( = parent! ( store parent i ( div ( - i 1 ) 2 ) ) )
			( = i! ( + i 1 ) )
			( = ok! 0 )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( or ( < ( select parent i ) 0 ) ( >= ( select parent i ) i ) ) )
			( = n! n )
			( = i! i )
			( = parent! parent )
			( = ok! ok )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( parent ( Array Int Int ) )( ok Int )( n_0 Int )( i_0 Int )( parent_0 ( Array Int Int ) )( parent_1 ( Array Int Int ) )( i_1 Int )( i_2 Int )( ok_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = parent parent )
				( = ok ok )
			)
		)
		( not
			( and
				( not ( < i n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i parent ok n_0 i_0 parent_0 parent_1 i_1 i_2 ok_0  )
		( inv-f n i parent ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i parent ok )
			( trans-f n i parent ok n! i! parent! ok! n_0 i_0 parent_0 parent_1 i_1 i_2 ok_0 )
		)
		( inv-f n! i! parent! ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i parent ok  )
		( post-f n i parent ok n_0 i_0 parent_0 parent_1 i_1 i_2 ok_0 )
	)
))