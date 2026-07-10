(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const x Real )
( declare-const x! Real )
( declare-const eps Real )
( declare-const eps! Real )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const x_0 Real )
( declare-const eps_0 Real )
( declare-const x_1 Real )
( declare-const eps_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( n Int )( i Int )( x Real )( eps Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( x Real )( eps Real )( n_0 Int )( i_0 Int )( x_0 Real )( eps_0 Real )( x_1 Real )( eps_1 Real )( i_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = x_1 0.0 )
		( = eps_1 (/ 1 1000) )
		( = i_1 0 )
		( = n n_0 )
		( = i i_1 )
		( = x x_1 )
		( = eps eps_1 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( x Real )( eps Real )( n! Int )( i! Int )( x! Real )( eps! Real )( n_0 Int )( i_0 Int )( x_0 Real )( eps_0 Real )( x_1 Real )( eps_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = x! x )
			( = eps! eps )
		)
		( and
			( < i n )
			( = x! ( + x eps ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = eps! eps )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( x Real )( eps Real )( n_0 Int )( i_0 Int )( x_0 Real )( eps_0 Real )( x_1 Real )( eps_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = x x )
				( = eps eps )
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
		( pre-f n i x eps n_0 i_0 x_0 eps_0 x_1 eps_1 i_1  )
		( inv-f n i x eps )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i x eps )
			( trans-f n i x eps n! i! x! eps! n_0 i_0 x_0 eps_0 x_1 eps_1 i_1 )
		)
		( inv-f n! i! x! eps! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i x eps  )
		( post-f n i x eps n_0 i_0 x_0 eps_0 x_1 eps_1 i_1 )
	)
))