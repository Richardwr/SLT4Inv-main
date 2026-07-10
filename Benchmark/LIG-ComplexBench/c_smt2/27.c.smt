(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const m Int )
( declare-const m! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )

( declare-const m_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )

( define-fun inv-f( ( m Int )( n Int )( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( m Int )( n Int )( i Int )( j Int )( m_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( and
		( = i_1 0 )
		( = j_1 0 )
		( = m m_0 )
		( = n n_0 )
		( = i i_1 )
		( = j j_1 )
	)
)

( define-fun trans-f ( ( m Int )( n Int )( i Int )( j Int )( m! Int )( n! Int )( i! Int )( j! Int )( m_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( and
			( = m! m )
			( = n! n )
			( = i! i )
			( = j! j )
		)
		( and
			1
			( < n 60 )
			( = n! ( + n 1 ) )
			( = n! 0 )
			( = m! m )
			( = i! i )
			( = j! j )
		)
		( and
			1
			( not ( < n 60 ) )
			( = m! m )
			( = n! n )
			( = i! i )
			( = j! j )
		)
	)
)

( define-fun post-f ( ( m Int )( n Int )( i Int )( j Int )( m_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int ) ) Bool
	( or
		( not
			( and
				( = m m )
				( = n n )
				( = i i )
				( = j j )
			)
		)
		( not
			( and
				( not 1 )
				( not ( and ( >= n 0 ) ( <= n 60 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f m n i j m_0 n_0 i_0 j_0 i_1 j_1  )
		( inv-f m n i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f m n i j )
			( trans-f m n i j m! n! i! j! m_0 n_0 i_0 j_0 i_1 j_1 )
		)
		( inv-f m! n! i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f m n i j  )
		( post-f m n i j m_0 n_0 i_0 j_0 i_1 j_1 )
	)
))