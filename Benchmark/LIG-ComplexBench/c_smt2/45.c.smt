(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const n Int )
( declare-const n! Int )

( declare-const i_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const n_0 Int )
( declare-const i_1 Int )
( declare-const x_1 Int )
( declare-const y_1 Int )

( define-fun inv-f( ( i Int )( x Int )( y Int )( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( x Int )( y Int )( n Int )( i_0 Int )( x_0 Int )( y_0 Int )( n_0 Int )( i_1 Int )( x_1 Int )( y_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = x_1 1 )
		( = y_1 0 )
		( > n_0 0 )
		( = i i_1 )
		( = x x_1 )
		( = y y_1 )
		( = n n_0 )
	)
)

( define-fun trans-f ( ( i Int )( x Int )( y Int )( n Int )( i! Int )( x! Int )( y! Int )( n! Int )( i_0 Int )( x_0 Int )( y_0 Int )( n_0 Int )( i_1 Int )( x_1 Int )( y_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = x! x )
			( = y! y )
			( = n! n )
		)
		( and
			( < i n )
			( = x! ( div x 2 ) )
			( = y! ( + x y ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( i Int )( x Int )( y Int )( n Int )( i_0 Int )( x_0 Int )( y_0 Int )( n_0 Int )( i_1 Int )( x_1 Int )( y_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = x x )
				( = y y )
				( = n n )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( < y 1 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i x y n i_0 x_0 y_0 n_0 i_1 x_1 y_1  )
		( inv-f i x y n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i x y n )
			( trans-f i x y n i! x! y! n! i_0 x_0 y_0 n_0 i_1 x_1 y_1 )
		)
		( inv-f i! x! y! n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i x y n  )
		( post-f i x y n i_0 x_0 y_0 n_0 i_1 x_1 y_1 )
	)
))