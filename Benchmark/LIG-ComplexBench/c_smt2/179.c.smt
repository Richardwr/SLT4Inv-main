(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const parent Int )
( declare-const parent! Int )
( declare-const depth ( Array Int Int ) )
( declare-const depth! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const parent_0 Int )
( declare-const depth_0 ( Array Int Int ) )
( declare-const depth_1 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( n Int )( i Int )( parent Int )( depth ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( parent Int )( depth ( Array Int Int ) )( n_0 Int )( i_0 Int )( parent_0 Int )( depth_0 ( Array Int Int ) )( depth_1 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = depth_1 ( store depth_0 0 0 ) )
		( = i_1 1 )
		( = i_2 0 )
		( = n n_0 )
		( = i i_2 )
		( = parent parent_0 )
		( = depth depth_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( parent Int )( depth ( Array Int Int ) )( n! Int )( i! Int )( parent! Int )( depth! ( Array Int Int ) )( n_0 Int )( i_0 Int )( parent_0 Int )( depth_0 ( Array Int Int ) )( depth_1 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = parent! parent )
			( = depth! depth )
		)
		( and
			( < i n )
			( = parent! ( div ( - i 1 ) 2 ) )
			( = depth! ( store depth i ( + ( select depth parent ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( parent Int )( depth ( Array Int Int ) )( n_0 Int )( i_0 Int )( parent_0 Int )( depth_0 ( Array Int Int ) )( depth_1 ( Array Int Int ) )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = parent parent )
				( = depth depth )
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
		( pre-f n i parent depth n_0 i_0 parent_0 depth_0 depth_1 i_1 i_2  )
		( inv-f n i parent depth )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i parent depth )
			( trans-f n i parent depth n! i! parent! depth! n_0 i_0 parent_0 depth_0 depth_1 i_1 i_2 )
		)
		( inv-f n! i! parent! depth! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i parent depth  )
		( post-f n i parent depth n_0 i_0 parent_0 depth_0 depth_1 i_1 i_2 )
	)
))