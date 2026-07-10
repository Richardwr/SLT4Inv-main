(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const SIZE Int )
( declare-const SIZE! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const key Int )
( declare-const key! Int )
( declare-const v ( Array Int Int ) )
( declare-const v! ( Array Int Int ) )

( declare-const SIZE_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const key_0 Int )
( declare-const v_0 ( Array Int Int ) )
( declare-const j_1 Int )
( declare-const k_1 Int )

( define-fun inv-f( ( SIZE Int )( i Int )( j Int )( k Int )( key Int )( v ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( SIZE Int )( i Int )( j Int )( k Int )( key Int )( v ( Array Int Int ) )( SIZE_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( key_0 Int )( v_0 ( Array Int Int ) )( j_1 Int )( k_1 Int ) ) Bool
	( and
		( = j_1 1 )
		( = k_1 1 )
		( = SIZE SIZE_0 )
		( = i i_0 )
		( = j j_1 )
		( = k k_1 )
		( = key key_0 )
		( = v v_0 )
	)
)

( define-fun trans-f ( ( SIZE Int )( i Int )( j Int )( k Int )( key Int )( v ( Array Int Int ) )( SIZE! Int )( i! Int )( j! Int )( k! Int )( key! Int )( v! ( Array Int Int ) )( SIZE_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( key_0 Int )( v_0 ( Array Int Int ) )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( and
			( = SIZE! SIZE )
			( = i! i )
			( = j! j )
			( = k! k )
			( = key! key )
			( = v! v )
		)
		( and
			( < k SIZE )
			( < i 2 )
			( = key! ( select v j ) )
			( = i! ( - j 1 ) )
			( = v! ( store v ( + i 1 ) ( select v i ) ) )
			( = i! ( - i 1 ) )
			( = v! ( store v ( + i 1 ) key ) )
			( = j! ( + j 1 ) )
			( = k! ( + k 1 ) )
			( = SIZE! SIZE )
		)
		( and
			( < k SIZE )
			( not ( < i 2 ) )
			( = SIZE! SIZE )
			( = i! i )
			( = j! j )
			( = k! k )
			( = key! key )
			( = v! v )
		)
	)
)

( define-fun post-f ( ( SIZE Int )( i Int )( j Int )( k Int )( key Int )( v ( Array Int Int ) )( SIZE_0 Int )( i_0 Int )( j_0 Int )( k_0 Int )( key_0 Int )( v_0 ( Array Int Int ) )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( not
			( and
				( = SIZE SIZE )
				( = i i )
				( = j j )
				( = k k )
				( = key key )
				( = v v )
			)
		)
		( not
			( and
				( not ( < k SIZE ) )
				( not ( <= ( select v ( - k 1 ) ) ( select v k ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f SIZE i j k key v SIZE_0 i_0 j_0 k_0 key_0 v_0 j_1 k_1  )
		( inv-f SIZE i j k key v )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f SIZE i j k key v )
			( trans-f SIZE i j k key v SIZE! i! j! k! key! v! SIZE_0 i_0 j_0 k_0 key_0 v_0 j_1 k_1 )
		)
		( inv-f SIZE! i! j! k! key! v! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f SIZE i j k key v  )
		( post-f SIZE i j k key v SIZE_0 i_0 j_0 k_0 key_0 v_0 j_1 k_1 )
	)
))