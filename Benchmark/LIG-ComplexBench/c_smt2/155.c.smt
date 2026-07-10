(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const s ( Array Int Int ) )
( declare-const s! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const s_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const count_0 Int )
( declare-const i_1 Int )
( declare-const s_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( s ( Array Int Int ) )( n Int )( i Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( s ( Array Int Int ) )( n Int )( i Int )( count Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = s_1 ( store s_0 n_0 true ) )
		( = i_2 0 )
		( = count_1 0 )
		( = s s_1 )
		( = n n_0 )
		( = i i_2 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( s ( Array Int Int ) )( n Int )( i Int )( count Int )( s! ( Array Int Int ) )( n! Int )( i! Int )( count! Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = s! s )
			( = n! n )
			( = i! i )
			( = count! count )
		)
		( and
			( not ( = ( select s i ) true ) )
			( = ( select s i ) true )
			( = s! ( store s i true ) )
			( = i! ( + i 1 ) )
			( = count! ( + count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( not ( = ( select s i ) true ) )
			( not ( = ( select s i ) true ) )
			( = s! s )
			( = n! n )
			( = i! i )
			( = count! count )
		)
	)
)

( define-fun post-f ( ( s ( Array Int Int ) )( n Int )( i Int )( count Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = s s )
				( = n n )
				( = i i )
				( = count count )
			)
		)
		( not
			( and
				( not ( not ( = ( select s i ) true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f s n i count s_0 n_0 i_0 count_0 i_1 s_1 i_2 count_1  )
		( inv-f s n i count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f s n i count )
			( trans-f s n i count s! n! i! count! s_0 n_0 i_0 count_0 i_1 s_1 i_2 count_1 )
		)
		( inv-f s! n! i! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f s n i count  )
		( post-f s n i count s_0 n_0 i_0 count_0 i_1 s_1 i_2 count_1 )
	)
))