(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const s ( Array Int Int ) )
( declare-const s! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const len Int )
( declare-const len! Int )

( declare-const s_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const len_0 Int )
( declare-const i_1 Int )
( declare-const s_1 ( Array Int Int ) )
( declare-const len_1 Int )

( define-fun inv-f( ( s ( Array Int Int ) )( n Int )( i Int )( len Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( s ( Array Int Int ) )( n Int )( i Int )( len Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( len_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( len_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = s_1 ( store s_0 n_0 true ) )
		( = len_1 0 )
		( = s s_1 )
		( = n n_0 )
		( = i i_1 )
		( = len len_1 )
	)
)

( define-fun trans-f ( ( s ( Array Int Int ) )( n Int )( i Int )( len Int )( s! ( Array Int Int ) )( n! Int )( i! Int )( len! Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( len_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( len_1 Int ) ) Bool
	( or
		( and
			( = s! s )
			( = n! n )
			( = i! i )
			( = len! len )
		)
		( and
			( not ( = ( select s len ) true ) )
			( = s! ( store s i true ) )
			( = i! ( + i 1 ) )
			( = len! ( + len 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( s ( Array Int Int ) )( n Int )( i Int )( len Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( len_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( len_1 Int ) ) Bool
	( or
		( not
			( and
				( = s s )
				( = n n )
				( = i i )
				( = len len )
			)
		)
		( not
			( and
				( not ( not ( = ( select s len ) true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f s n i len s_0 n_0 i_0 len_0 i_1 s_1 len_1  )
		( inv-f s n i len )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f s n i len )
			( trans-f s n i len s! n! i! len! s_0 n_0 i_0 len_0 i_1 s_1 len_1 )
		)
		( inv-f s! n! i! len! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f s n i len  )
		( post-f s n i len s_0 n_0 i_0 len_0 i_1 s_1 len_1 )
	)
))