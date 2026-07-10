(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const m Int )
( declare-const m! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const col_sum ( Array Int Int ) )
( declare-const col_sum! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const col_sum_0 ( Array Int Int ) )
( declare-const j_1 Int )
( declare-const i_1 Int )
( declare-const j_2 Int )
( declare-const j_3 Int )
( declare-const j_4 Int )

( define-fun inv-f( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( col_sum ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( col_sum ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( col_sum_0 ( Array Int Int ) )( j_1 Int )( i_1 Int )( j_2 Int )( j_3 Int )( j_4 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( >= m_0 0 )
		( <= m_0 100 )
		( = j_1 0 )
		( = i_1 0 )
		( = j_2 0 )
		( = j_3 0 )
		( = j_4 0 )
		( = n n_0 )
		( = m m_0 )
		( = i i_1 )
		( = j j_4 )
		( = a a_0 )
		( = col_sum col_sum_0 )
	)
)

( define-fun trans-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( col_sum ( Array Int Int ) )( n! Int )( m! Int )( i! Int )( j! Int )( a! ( Array Int Int ) )( col_sum! ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( col_sum_0 ( Array Int Int ) )( j_1 Int )( i_1 Int )( j_2 Int )( j_3 Int )( j_4 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = a! a )
			( = col_sum! col_sum )
		)
		( and
			( < j m )
			( = col_sum! ( store col_sum j 0 ) )
			( = j! ( + j 1 ) )
			( = None! ( store None j 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! 0 )
			( = col_sum! ( store col_sum j ( + ( select col_sum j ) ( select ( select a i ) j ) ) ) )
			( = i! ( + i 1 ) )
			( = j! ( + j 1 ) )
			( = j! ( + j 1 ) )
			( = n! n )
			( = m! m )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( col_sum ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( col_sum_0 ( Array Int Int ) )( j_1 Int )( i_1 Int )( j_2 Int )( j_3 Int )( j_4 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = m m )
				( = i i )
				( = j j )
				( = a a )
				( = col_sum col_sum )
			)
		)
		( not
			( and
				( not ( < j m ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n m i j a col_sum n_0 m_0 i_0 j_0 a_0 col_sum_0 j_1 i_1 j_2 j_3 j_4  )
		( inv-f n m i j a col_sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n m i j a col_sum )
			( trans-f n m i j a col_sum n! m! i! j! a! col_sum! n_0 m_0 i_0 j_0 a_0 col_sum_0 j_1 i_1 j_2 j_3 j_4 )
		)
		( inv-f n! m! i! j! a! col_sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n m i j a col_sum  )
		( post-f n m i j a col_sum n_0 m_0 i_0 j_0 a_0 col_sum_0 j_1 i_1 j_2 j_3 j_4 )
	)
))