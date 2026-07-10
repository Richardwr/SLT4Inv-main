(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )

( declare-const n_0 Int )

( define-fun inv-f( ( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( n_0 Int ) ) Bool
	( and
		( = n n_0 )
	)
)

( define-fun trans-f ( ( n Int )( n! Int )( n_0 Int ) ) Bool
	( or
		( and
			( = n! n )
		)
		( and
			( < n 60 )
			( = n! ( + n 1 ) )
			( = n! 0 )
		)
		( and
			( not ( < n 60 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( n_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
			)
		)
		( not
			( and
				( not ( and ( >= n 0 ) ( <= n 60 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n n_0  )
		( inv-f n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n )
			( trans-f n n! n_0 )
		)
		( inv-f n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n  )
		( post-f n n_0 )
	)
))