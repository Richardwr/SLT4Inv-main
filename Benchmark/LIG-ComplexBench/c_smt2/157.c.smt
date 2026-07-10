(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const src ( Array Int Int ) )
( declare-const src! ( Array Int Int ) )
( declare-const dst ( Array Int Int ) )
( declare-const dst! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const src_0 ( Array Int Int ) )
( declare-const dst_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const src_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const dst_1 ( Array Int Int ) )

( define-fun inv-f( ( src ( Array Int Int ) )( dst ( Array Int Int ) )( n Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( src ( Array Int Int ) )( dst ( Array Int Int ) )( n Int )( i Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( src_1 ( Array Int Int ) )( i_2 Int )( dst_1 ( Array Int Int ) ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = src_1 ( store src_0 n_0 true ) )
		( = i_2 0 )
		( = dst_1 ( store dst_0 i_2 true ) )
		( = src src_1 )
		( = dst dst_1 )
		( = n n_0 )
		( = i i_2 )
	)
)

( define-fun trans-f ( ( src ( Array Int Int ) )( dst ( Array Int Int ) )( n Int )( i Int )( src! ( Array Int Int ) )( dst! ( Array Int Int ) )( n! Int )( i! Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( src_1 ( Array Int Int ) )( i_2 Int )( dst_1 ( Array Int Int ) ) ) Bool
	( or
		( and
			( = src! src )
			( = dst! dst )
			( = n! n )
			( = i! i )
		)
		( and
			( not ( = ( select src i ) true ) )
			( = src! ( store src i true ) )
			( = i! ( + i 1 ) )
			( = dst! ( store dst i ( select src i ) ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( src ( Array Int Int ) )( dst ( Array Int Int ) )( n Int )( i Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( src_1 ( Array Int Int ) )( i_2 Int )( dst_1 ( Array Int Int ) ) ) Bool
	( or
		( not
			( and
				( = src src )
				( = dst dst )
				( = n n )
				( = i i )
			)
		)
		( not
			( and
				( not ( not ( = ( select src i ) true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f src dst n i src_0 dst_0 n_0 i_0 i_1 src_1 i_2 dst_1  )
		( inv-f src dst n i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f src dst n i )
			( trans-f src dst n i src! dst! n! i! src_0 dst_0 n_0 i_0 i_1 src_1 i_2 dst_1 )
		)
		( inv-f src! dst! n! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f src dst n i  )
		( post-f src dst n i src_0 dst_0 n_0 i_0 i_1 src_1 i_2 dst_1 )
	)
))