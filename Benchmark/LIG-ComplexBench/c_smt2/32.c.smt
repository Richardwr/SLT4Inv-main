(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const i_1 Int )
( declare-const k_1 Int )
( declare-const j_1 Int )

( define-fun inv-f( ( i Int )( j Int )( k Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( k Int )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( k_1 Int )( j_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = k_1 9 )
		( = j_1 ( - 100 ) )
		( = i i_1 )
		( = j j_1 )
		( = k k_1 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( k Int )( i! Int )( j! Int )( k! Int )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( k_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = k! k )
		)
		( and
			( <= k 3 )
			( = i! ( + i 1 ) )
			( = j! ( + i j ) )
			( = k! 4 )
			( = k! ( + k 1 ) )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( k Int )( i_0 Int )( j_0 Int )( k_0 Int )( i_1 Int )( k_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = k k )
			)
		)
		( not
			( and
				( not ( <= k 3 ) )
				( not ( = k 4 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j k i_0 j_0 k_0 i_1 k_1 j_1  )
		( inv-f i j k )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j k )
			( trans-f i j k i! j! k! i_0 j_0 k_0 i_1 k_1 j_1 )
		)
		( inv-f i! j! k! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j k  )
		( post-f i j k i_0 j_0 k_0 i_1 k_1 j_1 )
	)
))