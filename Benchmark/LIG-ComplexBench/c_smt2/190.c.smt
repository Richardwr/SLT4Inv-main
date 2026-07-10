(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_row_sum ( Array Int Int ) )
( declare-const field_row_sum! ( Array Int Int ) )
( declare-const field_col_sum ( Array Int Int ) )
( declare-const field_col_sum! ( Array Int Int ) )
( declare-const field_nonnegative ( Array Int Int ) )
( declare-const field_nonnegative! ( Array Int Int ) )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const m Int )
( declare-const m! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const stats Int )
( declare-const stats! Int )

( declare-const field_row_sum_0 ( Array Int Int ) )
( declare-const field_col_sum_0 ( Array Int Int ) )
( declare-const field_nonnegative_0 ( Array Int Int ) )
( declare-const a_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const stats_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )
( declare-const j_2 Int )

( define-fun inv-f( ( field_row_sum ( Array Int Int ) )( field_col_sum ( Array Int Int ) )( field_nonnegative ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( stats Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_row_sum ( Array Int Int ) )( field_col_sum ( Array Int Int ) )( field_nonnegative ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( stats Int )( field_row_sum_0 ( Array Int Int ) )( field_col_sum_0 ( Array Int Int ) )( field_nonnegative_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( stats_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int )( j_2 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( >= m_0 0 )
		( <= m_0 100 )
		( = i_1 0 )
		( = j_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = j_2 0 )
		( = field_row_sum field_row_sum_0 )
		( = field_col_sum field_col_sum_0 )
		( = field_nonnegative field_nonnegative_0 )
		( = a a_0 )
		( = n n_0 )
		( = m m_0 )
		( = i i_3 )
		( = j j_2 )
		( = stats stats_0 )
	)
)

( define-fun trans-f ( ( field_row_sum ( Array Int Int ) )( field_col_sum ( Array Int Int ) )( field_nonnegative ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( stats Int )( field_row_sum! ( Array Int Int ) )( field_col_sum! ( Array Int Int ) )( field_nonnegative! ( Array Int Int ) )( a! ( Array Int Int ) )( n! Int )( m! Int )( i! Int )( j! Int )( stats! Int )( field_row_sum_0 ( Array Int Int ) )( field_col_sum_0 ( Array Int Int ) )( field_nonnegative_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( stats_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int )( j_2 Int ) ) Bool
	( or
		( and
			( = field_row_sum! field_row_sum )
			( = field_col_sum! field_col_sum )
			( = field_nonnegative! field_nonnegative )
			( = a! a )
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = stats! stats )
		)
		( and
			( < j m )
			( < ( select ( select a i ) j ) 0 )
			( = None! ( store None j 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = j! 0 )
			( = None! ( store None i ( + ( select ( select field_row_sum stats ) i ) ( select ( select a i ) j ) ) ) )
			( = None! ( store None j ( + ( select ( select field_col_sum stats ) j ) ( select ( select a i ) j ) ) ) )
			( = field_nonnegative! ( store field_nonnegative stats 0 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = j! ( + j 1 ) )
			( = field_row_sum! field_row_sum )
			( = field_col_sum! field_col_sum )
			( = a! a )
			( = n! n )
			( = m! m )
			( = stats! stats )
		)
		( and
			( < j m )
			( not ( < ( select ( select a i ) j ) 0 ) )
			( = field_row_sum! field_row_sum )
			( = field_col_sum! field_col_sum )
			( = field_nonnegative! field_nonnegative )
			( = a! a )
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = stats! stats )
		)
	)
)

( define-fun post-f ( ( field_row_sum ( Array Int Int ) )( field_col_sum ( Array Int Int ) )( field_nonnegative ( Array Int Int ) )( a ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( stats Int )( field_row_sum_0 ( Array Int Int ) )( field_col_sum_0 ( Array Int Int ) )( field_nonnegative_0 ( Array Int Int ) )( a_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( stats_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int )( j_2 Int ) ) Bool
	( or
		( not
			( and
				( = field_row_sum field_row_sum )
				( = field_col_sum field_col_sum )
				( = field_nonnegative field_nonnegative )
				( = a a )
				( = n n )
				( = m m )
				( = i i )
				( = j j )
				( = stats stats )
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
		( pre-f field_row_sum field_col_sum field_nonnegative a n m i j stats field_row_sum_0 field_col_sum_0 field_nonnegative_0 a_0 n_0 m_0 i_0 j_0 stats_0 i_1 j_1 i_2 i_3 j_2  )
		( inv-f field_row_sum field_col_sum field_nonnegative a n m i j stats )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_row_sum field_col_sum field_nonnegative a n m i j stats )
			( trans-f field_row_sum field_col_sum field_nonnegative a n m i j stats field_row_sum! field_col_sum! field_nonnegative! a! n! m! i! j! stats! field_row_sum_0 field_col_sum_0 field_nonnegative_0 a_0 n_0 m_0 i_0 j_0 stats_0 i_1 j_1 i_2 i_3 j_2 )
		)
		( inv-f field_row_sum! field_col_sum! field_nonnegative! a! n! m! i! j! stats! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_row_sum field_col_sum field_nonnegative a n m i j stats  )
		( post-f field_row_sum field_col_sum field_nonnegative a n m i j stats field_row_sum_0 field_col_sum_0 field_nonnegative_0 a_0 n_0 m_0 i_0 j_0 stats_0 i_1 j_1 i_2 i_3 j_2 )
	)
))