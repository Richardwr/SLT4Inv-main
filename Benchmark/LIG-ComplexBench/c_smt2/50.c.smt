(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const SIZE Int )
( declare-const SIZE! Int )
( declare-const MAX Int )
( declare-const MAX! Int )
( declare-const a Int )
( declare-const a! Int )

( declare-const n_0 Int )
( declare-const SIZE_0 Int )
( declare-const MAX_0 Int )
( declare-const a_0 Int )
( declare-const SIZE_1 Int )

( define-fun inv-f( ( n Int )( SIZE Int )( MAX Int )( a Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( SIZE Int )( MAX Int )( a Int )( n_0 Int )( SIZE_0 Int )( MAX_0 Int )( a_0 Int )( SIZE_1 Int ) ) Bool
	( and
		( = SIZE_1 ( + ( div n_0 8 ) 1 ) )
		( = n n_0 )
		( = SIZE SIZE_1 )
		( = MAX MAX_0 )
		( = a a_0 )
	)
)

( define-fun trans-f ( ( n Int )( SIZE Int )( MAX Int )( a Int )( n! Int )( SIZE! Int )( MAX! Int )( a! Int )( n_0 Int )( SIZE_0 Int )( MAX_0 Int )( a_0 Int )( SIZE_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = SIZE! SIZE )
			( = MAX! MAX )
			( = a! a )
		)
		( and
			( = n! n )
			( = SIZE! SIZE )
			( = MAX! MAX )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( n Int )( SIZE Int )( MAX Int )( a Int )( n_0 Int )( SIZE_0 Int )( MAX_0 Int )( a_0 Int )( SIZE_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = SIZE SIZE )
				( = MAX MAX )
				( = a a )
			)
		)
		( not
			( and
				( and ( > SIZE 1 ) ( < SIZE MAX ) )
				( not ( = true 1 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n SIZE MAX a n_0 SIZE_0 MAX_0 a_0 SIZE_1  )
		( inv-f n SIZE MAX a )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n SIZE MAX a )
			( trans-f n SIZE MAX a n! SIZE! MAX! a! n_0 SIZE_0 MAX_0 a_0 SIZE_1 )
		)
		( inv-f n! SIZE! MAX! a! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n SIZE MAX a  )
		( post-f n SIZE MAX a n_0 SIZE_0 MAX_0 a_0 SIZE_1 )
	)
))