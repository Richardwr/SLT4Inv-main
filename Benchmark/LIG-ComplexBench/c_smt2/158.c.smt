(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const s ( Array Int Int ) )
( declare-const s! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const s_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const s_1 ( Array Int Int ) )
( declare-const left_1 Int )
( declare-const right_1 Int )

( define-fun inv-f( ( s ( Array Int Int ) )( n Int )( left Int )( right Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( s ( Array Int Int ) )( n Int )( left Int )( right Int )( i Int )( s_0 ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( left_1 Int )( right_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = s_1 ( store s_0 n_0 true ) )
		( = left_1 0 )
		( = right_1 ( - n_0 1 ) )
		( = s s_1 )
		( = n n_0 )
		( = left left_1 )
		( = right right_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( s ( Array Int Int ) )( n Int )( left Int )( right Int )( i Int )( s! ( Array Int Int ) )( n! Int )( left! Int )( right! Int )( i! Int )( s_0 ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( left_1 Int )( right_1 Int ) ) Bool
	( or
		( and
			( = s! s )
			( = n! n )
			( = left! left )
			( = right! right )
			( = i! i )
		)
		( and
			( < left right )
			( = s! ( store s i true ) )
			( = i! ( + i 1 ) )
			( = tmp! ( select s left ) )
			( = s! ( store s left ( select s right ) ) )
			( = s! ( store s right tmp ) )
			( = left! ( + left 1 ) )
			( = right! ( - right 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( s ( Array Int Int ) )( n Int )( left Int )( right Int )( i Int )( s_0 ( Array Int Int ) )( n_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( left_1 Int )( right_1 Int ) ) Bool
	( or
		( not
			( and
				( = s s )
				( = n n )
				( = left left )
				( = right right )
				( = i i )
			)
		)
		( not
			( and
				( not ( < left right ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f s n left right i s_0 n_0 left_0 right_0 i_0 i_1 s_1 left_1 right_1  )
		( inv-f s n left right i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f s n left right i )
			( trans-f s n left right i s! n! left! right! i! s_0 n_0 left_0 right_0 i_0 i_1 s_1 left_1 right_1 )
		)
		( inv-f s! n! left! right! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f s n left right i  )
		( post-f s n left right i s_0 n_0 left_0 right_0 i_0 i_1 s_1 left_1 right_1 )
	)
))