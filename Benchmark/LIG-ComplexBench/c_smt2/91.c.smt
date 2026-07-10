(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const src ( Array Int Int ) )
( declare-const src! ( Array Int Int ) )
( declare-const dst ( Array Int Int ) )
( declare-const dst! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const src_0 ( Array Int Int ) )
( declare-const dst_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( i Int )( src ( Array Int Int ) )( dst ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( src ( Array Int Int ) )( dst ( Array Int Int ) )( n_0 Int )( i_0 Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = n n_0 )
		( = i i_3 )
		( = src src_0 )
		( = dst dst_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( src ( Array Int Int ) )( dst ( Array Int Int ) )( n! Int )( i! Int )( src! ( Array Int Int ) )( dst! ( Array Int Int ) )( n_0 Int )( i_0 Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = src! src )
			( = dst! dst )
		)
		( and
			( < i n )
			( = src! ( store src i ( * i 2 ) ) )
			( = dst! ( store dst i 0 ) )
			( = i! ( + i 1 ) )
			( = dst! ( store dst i ( select src i ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( src ( Array Int Int ) )( dst ( Array Int Int ) )( n_0 Int )( i_0 Int )( src_0 ( Array Int Int ) )( dst_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = src src )
				( = dst dst )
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
		( pre-f n i src dst n_0 i_0 src_0 dst_0 i_1 i_2 i_3  )
		( inv-f n i src dst )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i src dst )
			( trans-f n i src dst n! i! src! dst! n_0 i_0 src_0 dst_0 i_1 i_2 i_3 )
		)
		( inv-f n! i! src! dst! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i src dst  )
		( post-f n i src dst n_0 i_0 src_0 dst_0 i_1 i_2 i_3 )
	)
))