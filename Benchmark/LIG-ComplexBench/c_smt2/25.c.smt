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
( declare-const j_1 Int )

( define-fun inv-f( ( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = j_1 0 )
		( = i i_1 )
		( = j j_1 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( i! Int )( j! Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
		)
		( and
			( < j 10 )
			( > i 9 )
			( = i! ( + i 1 ) )
			( = j! ( + j 1 ) )
			( = i! 0 )
		)
		( and
			( < j 10 )
			( not ( > i 9 ) )
			( = i! i )
			( = j! j )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
			)
		)
		( not
			( and
				( not ( < j 10 ) )
				( not ( = j 10 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j i_0 j_0 i_1 j_1  )
		( inv-f i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j )
			( trans-f i j i! j! i_0 j_0 i_1 j_1 )
		)
		( inv-f i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j  )
		( post-f i j i_0 j_0 i_1 j_1 )
	)
))