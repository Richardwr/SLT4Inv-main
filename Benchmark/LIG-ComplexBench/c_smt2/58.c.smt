(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const sn Int )
( declare-const sn! Int )
( declare-const a Int )
( declare-const a! Int )

( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const sn_0 Int )
( declare-const a_0 Int )
( declare-const sn_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( n Int )( sn Int )( a Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( n Int )( sn Int )( a Int )( i_0 Int )( n_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( and
		( = sn_1 0 )
		( = i_1 1 )
		( = i i_1 )
		( = n n_0 )
		( = sn sn_1 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( i Int )( n Int )( sn Int )( a Int )( i! Int )( n! Int )( sn! Int )( a! Int )( i_0 Int )( n_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = n! n )
			( = sn! sn )
			( = a! a )
		)
		( and
			( <= i n )
			( < i 10 )
			( = sn! ( + sn a ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = a! a )
		)
		( and
			( <= i n )
			( not ( < i 10 ) )
			( = i! i )
			( = n! n )
			( = sn! sn )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( i Int )( n Int )( sn Int )( a Int )( i_0 Int )( n_0 Int )( sn_0 Int )( a_0 Int )( sn_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = n n )
				( = sn sn )
				( = a a )
			)
		)
		( not
			( and
				( not ( <= i n ) )
				( not ( or ( = sn ( * n a ) ) ( = sn 0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i n sn a i_0 n_0 sn_0 a_0 sn_1 i_1  )
		( inv-f i n sn a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i n sn a )
			( trans-f i n sn a i! n! sn! a! i_0 n_0 sn_0 a_0 sn_1 i_1 )
		)
		( inv-f i! n! sn! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i n sn a  )
		( post-f i n sn a i_0 n_0 sn_0 a_0 sn_1 i_1 )
	)
))