(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const n_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const i_1 Int )
( declare-const x_1 Int )
( declare-const y_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( i Int )( j Int )( k Int )( n Int )( x Int )( y Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( k Int )( n Int )( x Int )( y Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( x_1 Int )( y_1 Int )( i_2 Int ) ) Bool
	( and
		( = i_1 0 )
		( = x_1 0 )
		( = y_1 0 )
		( > n_0 0 )
		( = i_2 0 )
		( = i i_2 )
		( = j j_0 )
		( = k k_0 )
		( = n n_0 )
		( = x x_1 )
		( = y y_1 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( k Int )( n Int )( x Int )( y Int )( i! Int )( j! Int )( k! Int )( n! Int )( x! Int )( y! Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( x_1 Int )( y_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = k! k )
			( = n! n )
			( = x! x )
			( = y! y )
		)
		( and
			( < i n )
			( = x! ( - x y ) )
			( = x! ( + x y ) )
			( = i! ( + i 1 ) )
			( = j! j )
			( = k! k )
			( = n! n )
			( = y! y )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( k Int )( n Int )( x Int )( y Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( x_1 Int )( y_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = k k )
				( = n n )
				( = x x )
				( = y y )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( = x 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j k n x y i_0 j_0 k_0 n_0 x_0 y_0 i_1 x_1 y_1 i_2  )
		( inv-f i j k n x y )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j k n x y )
			( trans-f i j k n x y i! j! k! n! x! y! i_0 j_0 k_0 n_0 x_0 y_0 i_1 x_1 y_1 i_2 )
		)
		( inv-f i! j! k! n! x! y! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j k n x y  )
		( post-f i j k n x y i_0 j_0 k_0 n_0 x_0 y_0 i_1 x_1 y_1 i_2 )
	)
))