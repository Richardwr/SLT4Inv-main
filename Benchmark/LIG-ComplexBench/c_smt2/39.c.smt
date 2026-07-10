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

( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const n_0 Int )
( declare-const i_1 Int )
( declare-const k_1 Int )

( define-fun inv-f( ( i Int )( j Int )( k Int )( n Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( j Int )( k Int )( n Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( i_1 Int )( k_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = k_1 0 )
		( > n_0 0 )
		( > j_0 0 )
		( = i i_1 )
		( = j j_0 )
		( = k k_1 )
		( = n n_0 )
	)
)

( define-fun trans-f ( ( i Int )( j Int )( k Int )( n Int )( i! Int )( j! Int )( k! Int )( n! Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( i_1 Int )( k_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = j! j )
			( = k! k )
			( = n! n )
		)
		( and
			( < i n )
			( = k! ( + k 1 ) )
			( = i! ( + i j ) )
			( = j! j )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( i Int )( j Int )( k Int )( n Int )( i_0 Int )( j_0 Int )( k_0 Int )( n_0 Int )( i_1 Int )( k_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = j j )
				( = k k )
				( = n n )
			)
		)
		( not
			( and
				( not ( < i n ) )
				( not ( <= k n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i j k n i_0 j_0 k_0 n_0 i_1 k_1  )
		( inv-f i j k n )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i j k n )
			( trans-f i j k n i! j! k! n! i_0 j_0 k_0 n_0 i_1 k_1 )
		)
		( inv-f i! j! k! n! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i j k n  )
		( post-f i j k n i_0 j_0 k_0 n_0 i_1 k_1 )
	)
))