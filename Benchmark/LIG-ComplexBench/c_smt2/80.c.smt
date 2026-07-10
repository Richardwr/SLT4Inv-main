(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const key Int )
( declare-const key! Int )
( declare-const found Int )
( declare-const found! Int )

( declare-const a_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const n_0 Int )
( declare-const key_0 Int )
( declare-const found_0 Int )
( declare-const found_1 Int )
( declare-const i_1 Int )

( define-fun inv-f( ( a ( Array Int Int ) )( i Int )( n Int )( key Int )( found Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( a ( Array Int Int ) )( i Int )( n Int )( key Int )( found Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( key_0 Int )( found_0 Int )( found_1 Int )( i_1 Int ) ) Bool
	( and
		( and ( >= n_0 0 ) ( <= n_0 100 ) )
		( = found_1 0 )
		( = i_1 0 )
		( or ( = found_1 0 ) ( = found_1 1 ) )
		( = a a_0 )
		( = i i_1 )
		( = n n_0 )
		( = key key_0 )
		( = found found_1 )
	)
)

( define-fun trans-f ( ( a ( Array Int Int ) )( i Int )( n Int )( key Int )( found Int )( a! ( Array Int Int ) )( i! Int )( n! Int )( key! Int )( found! Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( key_0 Int )( found_0 Int )( found_1 Int )( i_1 Int ) ) Bool
	( or
		( and
			( = a! a )
			( = i! i )
			( = n! n )
			( = key! key )
			( = found! found )
		)
		( and
			( < i n )
			( = ( select a i ) key )
			( = found! 1 )
			( = i! ( + i 1 ) )
			( = a! a )
			( = n! n )
			( = key! key )
		)
		( and
			( < i n )
			( not ( = ( select a i ) key ) )
			( = a! a )
			( = i! i )
			( = n! n )
			( = key! key )
			( = found! found )
		)
	)
)

( define-fun post-f ( ( a ( Array Int Int ) )( i Int )( n Int )( key Int )( found Int )( a_0 ( Array Int Int ) )( i_0 Int )( n_0 Int )( key_0 Int )( found_0 Int )( found_1 Int )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = a a )
				( = i i )
				( = n n )
				( = key key )
				( = found found )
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
		( pre-f a i n key found a_0 i_0 n_0 key_0 found_0 found_1 i_1  )
		( inv-f a i n key found )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f a i n key found )
			( trans-f a i n key found a! i! n! key! found! a_0 i_0 n_0 key_0 found_0 found_1 i_1 )
		)
		( inv-f a! i! n! key! found! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f a i n key found  )
		( post-f a i n key found a_0 i_0 n_0 key_0 found_0 found_1 i_1 )
	)
))