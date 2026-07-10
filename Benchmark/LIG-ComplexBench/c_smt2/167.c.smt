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
( declare-const count Int )
( declare-const count! Int )

( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const count_0 Int )
( declare-const i_1 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( n Int )( m Int )( i Int )( j Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( m Int )( i Int )( j Int )( count Int )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( count_0 Int )( i_1 Int )( count_1 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 100 )
		( > m_0 0 )
		( <= m_0 100 )
		( = i_1 0 )
		( = count_1 0 )
		( = n n_0 )
		( = m m_0 )
		( = i i_1 )
		( = j j_0 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( n Int )( m Int )( i Int )( j Int )( count Int )( n! Int )( m! Int )( i! Int )( j! Int )( count! Int )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( count_0 Int )( i_1 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = count! count )
		)
		( and
			( < j m )
			( or ( or ( or ( = i 0 ) ( = j 0 ) ) ( = i ( - n 1 ) ) ) ( = j ( - m 1 ) ) )
			( = j! 0 )
			( = count! ( + count 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = m! m )
		)
		( and
			( < j m )
			( not ( or ( or ( or ( = i 0 ) ( = j 0 ) ) ( = i ( - n 1 ) ) ) ( = j ( - m 1 ) ) ) )
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = count! count )
		)
	)
)

( define-fun post-f ( ( n Int )( m Int )( i Int )( j Int )( count Int )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( count_0 Int )( i_1 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = m m )
				( = i i )
				( = j j )
				( = count count )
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
		( pre-f n m i j count n_0 m_0 i_0 j_0 count_0 i_1 count_1  )
		( inv-f n m i j count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n m i j count )
			( trans-f n m i j count n! m! i! j! count! n_0 m_0 i_0 j_0 count_0 i_1 count_1 )
		)
		( inv-f n! m! i! j! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n m i j count  )
		( post-f n m i j count n_0 m_0 i_0 j_0 count_0 i_1 count_1 )
	)
))