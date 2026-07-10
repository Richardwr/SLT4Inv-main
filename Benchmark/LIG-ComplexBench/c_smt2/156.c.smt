(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const s ( Array Int Int ) )
( declare-const s! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const s_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const s_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( s ( Array Int Int ) )( n Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( s ( Array Int Int ) )( n Int )( i Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = s_1 ( store s_0 n_0 true ) )
		( = i_2 0 )
		( = i_3 0 )
		( = s s_1 )
		( = n n_0 )
		( = i i_3 )
	)
)

( define-fun trans-f ( ( s ( Array Int Int ) )( n Int )( i Int )( s! ( Array Int Int ) )( n! Int )( i! Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = s! s )
			( = n! n )
			( = i! i )
		)
		( and
			( < i n )
			( and ( >= ( select s i ) true ) ( <= ( select s i ) true ) )
			( = s! ( store s i true ) )
			( = i! ( + i 1 ) )
			( = s! ( store s i ( + ( select s i ) 32 ) ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( and ( >= ( select s i ) true ) ( <= ( select s i ) true ) ) )
			( = s! s )
			( = n! n )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( s ( Array Int Int ) )( n Int )( i Int )( s_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = s s )
				( = n n )
				( = i i )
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
		( pre-f s n i s_0 n_0 i_0 i_1 s_1 i_2 i_3  )
		( inv-f s n i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f s n i )
			( trans-f s n i s! n! i! s_0 n_0 i_0 i_1 s_1 i_2 i_3 )
		)
		( inv-f s! n! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f s n i  )
		( post-f s n i s_0 n_0 i_0 i_1 s_1 i_2 i_3 )
	)
))