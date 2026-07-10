(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const m Int )
( declare-const m! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )

( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const k_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const k_1 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )

( define-fun inv-f( ( n Int )( m Int )( k Int )( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( m Int )( k Int )( i Int )( j Int )( n_0 Int )( m_0 Int )( k_0 Int )( i_0 Int )( j_0 Int )( k_1 Int )( i_1 Int )( j_1 Int ) ) Bool
	( and
		( = k_1 0 )
		( and ( <= 10 n_0 ) ( <= n_0 10000 ) )
		( and ( <= 10 m_0 ) ( <= m_0 10000 ) )
		( = i_1 0 )
		( = j_1 0 )
		( = n n_0 )
		( = m m_0 )
		( = k k_1 )
		( = i i_1 )
		( = j j_1 )
	)
)

( define-fun trans-f ( ( n Int )( m Int )( k Int )( i Int )( j Int )( n! Int )( m! Int )( k! Int )( i! Int )( j! Int )( n_0 Int )( m_0 Int )( k_0 Int )( i_0 Int )( j_0 Int )( k_1 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = m! m )
			( = k! k )
			( = i! i )
			( = j! j )
		)
		( and
			( < j m )
			( = k! ( + k 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
			( = m! m )
		)
	)
)

( define-fun post-f ( ( n Int )( m Int )( k Int )( i Int )( j Int )( n_0 Int )( m_0 Int )( k_0 Int )( i_0 Int )( j_0 Int )( k_1 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = m m )
				( = k k )
				( = i i )
				( = j j )
			)
		)
		( not
			( and
				( not ( < j m ) )
				( not ( >= k 100 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n m k i j n_0 m_0 k_0 i_0 j_0 k_1 i_1 j_1  )
		( inv-f n m k i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n m k i j )
			( trans-f n m k i j n! m! k! i! j! n_0 m_0 k_0 i_0 j_0 k_1 i_1 j_1 )
		)
		( inv-f n! m! k! i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n m k i j  )
		( post-f n m k i j n_0 m_0 k_0 i_0 j_0 k_1 i_1 j_1 )
	)
))