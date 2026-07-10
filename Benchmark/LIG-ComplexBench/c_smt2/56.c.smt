(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const sn Int )
( declare-const sn! Int )
( declare-const a Int )
( declare-const a! Int )

( declare-const i_0 Int )
( declare-const sn_0 Int )
( declare-const a_0 Int )
( declare-const sn_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( sn Int )( a Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( sn Int )( a Int )( i_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( and
		( = sn_1 0 )
		( = i_1 1 )
		( = i i_1 )
		( = sn sn_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( i Int )( sn Int )( a Int )( i! Int )( sn! Int )( a! Int )( i_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = sn! sn )
			( = a! a )
		)
		( and
			( <= i 20 )
			( < i 10 )
			( = sn! ( + sn a ) )
			( = i! ( + i 1 ) )
			( = a! a )
		)
		( and
			( <= i 20 )
			( not ( < i 10 ) )
			( = i! i )
			( = sn! sn )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( i Int )( sn Int )( a Int )( i_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = sn sn )
				( = a a )
			)
		)
		( not
			( and
				( not ( <= i 20 ) )
				( not ( = sn ( * 10 a ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i sn a i_0 sn_0 a_0 sn_1 i_1  )
		( inv-f i sn a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i sn a )
			( trans-f i sn a i! sn! a! i_0 sn_0 a_0 sn_1 i_1 )
		)
		( inv-f i! sn! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i sn a  )
		( post-f i sn a i_0 sn_0 a_0 sn_1 i_1 )
	)
))