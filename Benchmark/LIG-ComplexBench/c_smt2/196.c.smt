(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_score ( Array Int Int ) )
( declare-const field_score! ( Array Int Int ) )
( declare-const field_total ( Array Int Int ) )
( declare-const field_total! ( Array Int Int ) )
( declare-const field_passed ( Array Int Int ) )
( declare-const field_passed! ( Array Int Int ) )
( declare-const students ( Array Int Int ) )
( declare-const students! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const m Int )
( declare-const m! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const pass_count Int )
( declare-const pass_count! Int )

( declare-const field_score_0 ( Array Int Int ) )
( declare-const field_total_0 ( Array Int Int ) )
( declare-const field_passed_0 ( Array Int Int ) )
( declare-const students_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const pass_count_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const i_2 Int )
( declare-const pass_count_1 Int )
( declare-const i_3 Int )
( declare-const i_4 Int )

( define-fun inv-f( ( field_score ( Array Int Int ) )( field_total ( Array Int Int ) )( field_passed ( Array Int Int ) )( students ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( pass_count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_score ( Array Int Int ) )( field_total ( Array Int Int ) )( field_passed ( Array Int Int ) )( students ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( pass_count Int )( field_score_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( field_passed_0 ( Array Int Int ) )( students_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( pass_count_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( pass_count_1 Int )( i_3 Int )( i_4 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 200 )
		( >= m_0 0 )
		( <= m_0 20 )
		( = i_1 0 )
		( = j_1 0 )
		( = i_2 0 )
		( = pass_count_1 0 )
		( = i_3 0 )
		( = i_4 0 )
		( = field_score field_score_0 )
		( = field_total field_total_0 )
		( = field_passed field_passed_0 )
		( = students students_0 )
		( = n n_0 )
		( = m m_0 )
		( = i i_4 )
		( = j j_1 )
		( = pass_count pass_count_1 )
	)
)

( define-fun trans-f ( ( field_score ( Array Int Int ) )( field_total ( Array Int Int ) )( field_passed ( Array Int Int ) )( students ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( pass_count Int )( field_score! ( Array Int Int ) )( field_total! ( Array Int Int ) )( field_passed! ( Array Int Int ) )( students! ( Array Int Int ) )( n! Int )( m! Int )( i! Int )( j! Int )( pass_count! Int )( field_score_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( field_passed_0 ( Array Int Int ) )( students_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( pass_count_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( pass_count_1 Int )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( and
			( = field_score! field_score )
			( = field_total! field_total )
			( = field_passed! field_passed )
			( = students! students )
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = pass_count! pass_count )
		)
		( and
			( < i n )
			( select field_passed ( select students i ) )
			( = field_total! ( store field_total ( select students i ) 0 ) )
			( = field_passed! ( store field_passed ( select students i ) 0 ) )
			( = None! ( store None j 100 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = j! 0 )
			( = field_total! ( store field_total ( select students i ) 0 ) )
			( = field_total! ( store field_total ( select students i ) ( + ( select field_total ( select students i ) ) ( select ( select field_score ( select students i ) ) j ) ) ) )
			( = j! ( + j 1 ) )
			( = field_passed! ( store field_passed ( select students i ) 1 ) )
			( = i! ( + i 1 ) )
			( = pass_count! ( + pass_count 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = field_score! field_score )
			( = students! students )
			( = n! n )
			( = m! m )
		)
		( and
			( < i n )
			( not ( select field_passed ( select students i ) ) )
			( = field_score! field_score )
			( = field_total! field_total )
			( = field_passed! field_passed )
			( = students! students )
			( = n! n )
			( = m! m )
			( = i! i )
			( = j! j )
			( = pass_count! pass_count )
		)
	)
)

( define-fun post-f ( ( field_score ( Array Int Int ) )( field_total ( Array Int Int ) )( field_passed ( Array Int Int ) )( students ( Array Int Int ) )( n Int )( m Int )( i Int )( j Int )( pass_count Int )( field_score_0 ( Array Int Int ) )( field_total_0 ( Array Int Int ) )( field_passed_0 ( Array Int Int ) )( students_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( i_0 Int )( j_0 Int )( pass_count_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( pass_count_1 Int )( i_3 Int )( i_4 Int ) ) Bool
	( or
		( not
			( and
				( = field_score field_score )
				( = field_total field_total )
				( = field_passed field_passed )
				( = students students )
				( = n n )
				( = m m )
				( = i i )
				( = j j )
				( = pass_count pass_count )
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
		( pre-f field_score field_total field_passed students n m i j pass_count field_score_0 field_total_0 field_passed_0 students_0 n_0 m_0 i_0 j_0 pass_count_0 i_1 j_1 i_2 pass_count_1 i_3 i_4  )
		( inv-f field_score field_total field_passed students n m i j pass_count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_score field_total field_passed students n m i j pass_count )
			( trans-f field_score field_total field_passed students n m i j pass_count field_score! field_total! field_passed! students! n! m! i! j! pass_count! field_score_0 field_total_0 field_passed_0 students_0 n_0 m_0 i_0 j_0 pass_count_0 i_1 j_1 i_2 pass_count_1 i_3 i_4 )
		)
		( inv-f field_score! field_total! field_passed! students! n! m! i! j! pass_count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_score field_total field_passed students n m i j pass_count  )
		( post-f field_score field_total field_passed students n m i j pass_count field_score_0 field_total_0 field_passed_0 students_0 n_0 m_0 i_0 j_0 pass_count_0 i_1 j_1 i_2 pass_count_1 i_3 i_4 )
	)
))