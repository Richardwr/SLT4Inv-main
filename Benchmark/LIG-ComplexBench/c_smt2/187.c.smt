(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const fact Int )
( declare-const fact! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const fact_0 Int )

( define-fun inv-f( ( n Int )( i Int )( fact Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( n_0 Int )( i_0 Int )( i_1 Int )( fact_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 20 )
		( = i_1 1 )
		( = fact_0 1 )
		( = n n_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( fact Int )( n! Int )( i! Int )( fact! Int )( n_0 Int )( i_0 Int )( i_1 Int )( fact_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = fact! fact )
		)
		( and
			( <= i n )
			( = fact! ( * fact i ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( fact Int )( n_0 Int )( i_0 Int )( i_1 Int )( fact_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = fact fact )
			)
		)
		( not
			( and
				( not ( <= i n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n i fact n_0 i_0 i_1 fact_0  )
		( inv-f n i fact )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i fact )
			( trans-f n i fact n! i! fact! n_0 i_0 i_1 fact_0 )
		)
		( inv-f n! i! fact! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i fact  )
		( post-f n i fact n_0 i_0 i_1 fact_0 )
	)
))