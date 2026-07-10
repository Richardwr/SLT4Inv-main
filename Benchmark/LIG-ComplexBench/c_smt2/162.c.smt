(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const flag Int )
( declare-const flag! Int )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const flag_0 Int )

( define-fun inv-f( ( n Int )( i Int )( flag Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( n_0 Int )( i_0 Int )( i_1 Int )( flag_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = flag_0 0 )
		( = n n_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( flag Int )( n! Int )( i! Int )( flag! Int )( n_0 Int )( i_0 Int )( i_1 Int )( flag_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = flag! flag )
		)
		( and
			( < i n )
			( = flag! ( not flag ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( flag Int )( n_0 Int )( i_0 Int )( i_1 Int )( flag_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = flag flag )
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
		( pre-f n i flag n_0 i_0 i_1 flag_0  )
		( inv-f n i flag )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i flag )
			( trans-f n i flag n! i! flag! n_0 i_0 i_1 flag_0 )
		)
		( inv-f n! i! flag! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i flag  )
		( post-f n i flag n_0 i_0 i_1 flag_0 )
	)
))