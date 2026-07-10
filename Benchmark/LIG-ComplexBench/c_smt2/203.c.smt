(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_matrix ( Array Int Int ) )
( declare-const field_matrix! ( Array Int Int ) )
( declare-const field_vector ( Array Int Int ) )
( declare-const field_vector! ( Array Int Int ) )
( declare-const field_result ( Array Int Int ) )
( declare-const field_result! ( Array Int Int ) )
( declare-const sys Int )
( declare-const sys! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )

( declare-const field_matrix_0 ( Array Int Int ) )
( declare-const field_vector_0 ( Array Int Int ) )
( declare-const field_result_0 ( Array Int Int ) )
( declare-const sys_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const i_1 Int )
( declare-const j_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_matrix ( Array Int Int ) )( field_vector ( Array Int Int ) )( field_result ( Array Int Int ) )( sys Int )( n Int )( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_matrix ( Array Int Int ) )( field_vector ( Array Int Int ) )( field_result ( Array Int Int ) )( sys Int )( n Int )( i Int )( j Int )( field_matrix_0 ( Array Int Int ) )( field_vector_0 ( Array Int Int ) )( field_result_0 ( Array Int Int ) )( sys_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 100 )
		( = i_1 0 )
		( = j_1 0 )
		( = i_2 0 )
		( = i_3 0 )
		( = field_matrix field_matrix_0 )
		( = field_vector field_vector_0 )
		( = field_result field_result_0 )
		( = sys sys_0 )
		( = n n_0 )
		( = i i_3 )
		( = j j_1 )
	)
)

( define-fun trans-f ( ( field_matrix ( Array Int Int ) )( field_vector ( Array Int Int ) )( field_result ( Array Int Int ) )( sys Int )( n Int )( i Int )( j Int )( field_matrix! ( Array Int Int ) )( field_vector! ( Array Int Int ) )( field_result! ( Array Int Int ) )( sys! Int )( n! Int )( i! Int )( j! Int )( field_matrix_0 ( Array Int Int ) )( field_vector_0 ( Array Int Int ) )( field_result_0 ( Array Int Int ) )( sys_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_matrix! field_matrix )
			( = field_vector! field_vector )
			( = field_result! field_result )
			( = sys! sys )
			( = n! n )
			( = i! i )
			( = j! j )
		)
		( and
			( < i n )
			( = None! ( store None i 1 ) )
			( = None! ( store None i 0 ) )
			( = None! ( store None j 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = j! 0 )
			( = None! ( store None i 0 ) )
			( = None! ( store None i ( + ( select ( select field_result sys ) i ) true ) ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = field_matrix! field_matrix )
			( = field_vector! field_vector )
			( = field_result! field_result )
			( = sys! sys )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( field_matrix ( Array Int Int ) )( field_vector ( Array Int Int ) )( field_result ( Array Int Int ) )( sys Int )( n Int )( i Int )( j Int )( field_matrix_0 ( Array Int Int ) )( field_vector_0 ( Array Int Int ) )( field_result_0 ( Array Int Int ) )( sys_0 Int )( n_0 Int )( i_0 Int )( j_0 Int )( i_1 Int )( j_1 Int )( i_2 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_matrix field_matrix )
				( = field_vector field_vector )
				( = field_result field_result )
				( = sys sys )
				( = n n )
				( = i i )
				( = j j )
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
		( pre-f field_matrix field_vector field_result sys n i j field_matrix_0 field_vector_0 field_result_0 sys_0 n_0 i_0 j_0 i_1 j_1 i_2 i_3  )
		( inv-f field_matrix field_vector field_result sys n i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_matrix field_vector field_result sys n i j )
			( trans-f field_matrix field_vector field_result sys n i j field_matrix! field_vector! field_result! sys! n! i! j! field_matrix_0 field_vector_0 field_result_0 sys_0 n_0 i_0 j_0 i_1 j_1 i_2 i_3 )
		)
		( inv-f field_matrix! field_vector! field_result! sys! n! i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_matrix field_vector field_result sys n i j  )
		( post-f field_matrix field_vector field_result sys n i j field_matrix_0 field_vector_0 field_result_0 sys_0 n_0 i_0 j_0 i_1 j_1 i_2 i_3 )
	)
))