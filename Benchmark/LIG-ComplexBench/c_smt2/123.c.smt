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
( declare-const row_sum ( Array Int Int ) )
( declare-const row_sum! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const row_sum_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( row_sum ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( row_sum ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( row_sum_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( >= m_0 0 )
		( <= m_0 100 )
		( = i_1 0 )
		( = j_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = n n_0 )
		( = m m_0 )
		( = i i_3 )
		( = j j_1 )
		( = a a_0 )
		( = row_sum row_sum_0 )
	)
)

( define-fun trans-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( row_sum ( Array Int Int ) )( n! Int )( m! Int )( i! Int )( j! Int )( a! ( Array Int Int ) )( row_sum! ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( row_sum_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = a! a )
			( = row_sum! row_sum )
		)
		( and
			( < i n )
			( = None! ( store None j 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = j! 0 )
			( = row_sum! ( store row_sum i 0 ) )
			( = row_sum! ( store row_sum i ( + ( select row_sum i ) ( select ( select a i ) j ) ) ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = m! m )
			( = a! a )
		)
	)
)

( define-fun post-f ( ( n Int )( m Int )( i Int )( j Int )( a ( Array Int Int ) )( row_sum ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( a_0 ( Array Int Int ) )( row_sum_0 ( Array Int Int ) )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = m m )
				( = i i )
				( = j j )
				( = a a )
				( = row_sum row_sum )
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
		( pre-f n m i j a row_sum n_0 m_0 i_0 j_0 a_0 row_sum_0 i_1 j_1 i_2 i_3  )
		( inv-f n m i j a row_sum )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n m i j a row_sum )
			( trans-f n m i j a row_sum n! m! i! j! a! row_sum! n_0 m_0 i_0 j_0 a_0 row_sum_0 i_1 j_1 i_2 i_3 )
		)
		( inv-f n! m! i! j! a! row_sum! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n m i j a row_sum  )
		( post-f n m i j a row_sum n_0 m_0 i_0 j_0 a_0 row_sum_0 i_1 j_1 i_2 i_3 )
	)
))