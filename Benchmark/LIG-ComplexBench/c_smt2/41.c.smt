(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const SIZE Int )
( declare-const SIZE! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const array ( Array Int Int ) )
( declare-const array! ( Array Int Int ) )
( declare-const menor Int )
( declare-const menor! Int )

( declare-const SIZE_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const array_0 ( Array Int Int ) )
( declare-const menor_0 Int )
( declare-const SIZE_1 Int )
( declare-const j_1 Int )

( define-fun inv-f( ( SIZE Int )( j Int )( k Int )( array ( Array Int Int ) )( menor Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( SIZE Int )( j Int )( k Int )( array ( Array Int Int ) )( menor Int )( SIZE_0 Int )( j_0 Int )( k_0 Int )( array_0 ( Array Int Int ) )( menor_0 Int )( SIZE_1 Int )( j_1 Int ) ) Bool
	( and
		( = SIZE_1 1 )
		( = j_1 0 )
		( = SIZE SIZE_1 )
		( = j j_1 )
		( = k k_0 )
		( = array array_0 )
		( = menor menor_0 )
	)
)

( define-fun trans-f ( ( SIZE Int )( j Int )( k Int )( array ( Array Int Int ) )( menor Int )( SIZE! Int )( j! Int )( k! Int )( array! ( Array Int Int ) )( menor! Int )( SIZE_0 Int )( j_0 Int )( k_0 Int )( array_0 ( Array Int Int ) )( menor_0 Int )( SIZE_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = SIZE! SIZE )
			( = j! j )
			( = k! k )
			( = array! array )
			( = menor! menor )
		)
		( and
			( < j SIZE )
			( <= ( select array j ) menor )
			( = array! ( store array j k ) )
			( = menor! ( select array j ) )
			( = j! ( + j 1 ) )
			( = SIZE! SIZE )
			( = k! k )
		)
		( and
			( < j SIZE )
			( not ( <= ( select array j ) menor ) )
			( = SIZE! SIZE )
			( = j! j )
			( = k! k )
			( = array! array )
			( = menor! menor )
		)
	)
)

( define-fun post-f ( ( SIZE Int )( j Int )( k Int )( array ( Array Int Int ) )( menor Int )( SIZE_0 Int )( j_0 Int )( k_0 Int )( array_0 ( Array Int Int ) )( menor_0 Int )( SIZE_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = SIZE SIZE )
				( = j j )
				( = k k )
				( = array array )
				( = menor menor )
			)
		)
		( not
			( and
				( not ( < j SIZE ) )
				( not ( >= ( select array 0 ) menor ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f SIZE j k array menor SIZE_0 j_0 k_0 array_0 menor_0 SIZE_1 j_1  )
		( inv-f SIZE j k array menor )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f SIZE j k array menor )
			( trans-f SIZE j k array menor SIZE! j! k! array! menor! SIZE_0 j_0 k_0 array_0 menor_0 SIZE_1 j_1 )
		)
		( inv-f SIZE! j! k! array! menor! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f SIZE j k array menor  )
		( post-f SIZE j k array menor SIZE_0 j_0 k_0 array_0 menor_0 SIZE_1 j_1 )
	)
))