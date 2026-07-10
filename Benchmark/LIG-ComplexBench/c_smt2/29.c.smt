(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( i_0 Int )( j_0 Int )( i_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = i i_1 )
		( = j j_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( i! Int )( j! Int )( i_0 Int )( j_0 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
		)
		( and
			( < j 3 )
			( = j! 0 )
			( = i! ( + i 1 ) )
			( = j! ( + j 2 ) )
			( = i! ( + ( - i ( div j 2 ) ) 1 ) )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( i_0 Int )( j_0 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
			)
		)
		( not
			( and
				( not ( < j 3 ) )
				( not ( <= ( * 2 i ) ( + j 6 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j i_0 j_0 i_1  )
		( inv-f i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j )
			( trans-f i j i! j! i_0 j_0 i_1 )
		)
		( inv-f i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j  )
		( post-f i j i_0 j_0 i_1 )
	)
))