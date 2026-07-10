(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const j Int )
( declare-const j! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const N_LIN Int )
( declare-const N_LIN! Int )
( declare-const N_COL Int )
( declare-const N_COL! Int )
( declare-const maior Int )
( declare-const maior! Int )
( declare-const matriz ( Array Int Int ) )
( declare-const matriz! ( Array Int Int ) )

( declare-const j_0 Int )
( declare-const k_0 Int )
( declare-const N_LIN_0 Int )
( declare-const N_COL_0 Int )
( declare-const maior_0 Int )
( declare-const matriz_0 ( Array Int Int ) )
( declare-const N_LIN_1 Int )
( declare-const N_COL_1 Int )
( declare-const j_1 Int )
( declare-const k_1 Int )

( define-fun inv-f( ( j Int )( k Int )( N_LIN Int )( N_COL Int )( maior Int )( matriz ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( j Int )( k Int )( N_LIN Int )( N_COL Int )( maior Int )( matriz ( Array Int Int ) )( j_0 Int )( k_0 Int )( N_LIN_0 Int )( N_COL_0 Int )( maior_0 Int )( matriz_0 ( Array Int Int ) )( N_LIN_1 Int )( N_COL_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( and
		( = N_LIN_1 1 )
		( = N_COL_1 1 )
		( = j_1 0 )
		( = k_1 0 )
		( = j j_1 )
		( = k k_1 )
		( = N_LIN N_LIN_1 )
		( = N_COL N_COL_1 )
		( = maior maior_0 )
		( = matriz matriz_0 )
	)
)

( define-fun trans-f ( ( j Int )( k Int )( N_LIN Int )( N_COL Int )( maior Int )( matriz ( Array Int Int ) )( j! Int )( k! Int )( N_LIN! Int )( N_COL! Int )( maior! Int )( matriz! ( Array Int Int ) )( j_0 Int )( k_0 Int )( N_LIN_0 Int )( N_COL_0 Int )( maior_0 Int )( matriz_0 ( Array Int Int ) )( N_LIN_1 Int )( N_COL_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( and
			( = j! j )
			( = k! k )
			( = N_LIN! N_LIN )
			( = N_COL! N_COL )
			( = maior! maior )
			( = matriz! matriz )
		)
		( and
			( < k N_LIN )
			( >= ( select ( select matriz j ) k ) maior )
			( = maior! ( select ( select matriz j ) k ) )
			( = k! ( + k 1 ) )
			( = j! ( + j 1 ) )
			( = N_LIN! N_LIN )
			( = N_COL! N_COL )
			( = matriz! matriz )
		)
		( and
			( < k N_LIN )
			( not ( >= ( select ( select matriz j ) k ) maior ) )
			( = j! j )
			( = k! k )
			( = N_LIN! N_LIN )
			( = N_COL! N_COL )
			( = maior! maior )
			( = matriz! matriz )
		)
	)
)

( define-fun post-f ( ( j Int )( k Int )( N_LIN Int )( N_COL Int )( maior Int )( matriz ( Array Int Int ) )( j_0 Int )( k_0 Int )( N_LIN_0 Int )( N_COL_0 Int )( maior_0 Int )( matriz_0 ( Array Int Int ) )( N_LIN_1 Int )( N_COL_1 Int )( j_1 Int )( k_1 Int ) ) Bool
	( or
		( not
			( and
				( = j j )
				( = k k )
				( = N_LIN N_LIN )
				( = N_COL N_COL )
				( = maior maior )
				( = matriz matriz )
			)
		)
		( not
			( and
				( not ( < k N_LIN ) )
				( not ( <= ( select ( select matriz 0 ) 0 ) maior ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f j k N_LIN N_COL maior matriz j_0 k_0 N_LIN_0 N_COL_0 maior_0 matriz_0 N_LIN_1 N_COL_1 j_1 k_1  )
		( inv-f j k N_LIN N_COL maior matriz )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f j k N_LIN N_COL maior matriz )
			( trans-f j k N_LIN N_COL maior matriz j! k! N_LIN! N_COL! maior! matriz! j_0 k_0 N_LIN_0 N_COL_0 maior_0 matriz_0 N_LIN_1 N_COL_1 j_1 k_1 )
		)
		( inv-f j! k! N_LIN! N_COL! maior! matriz! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f j k N_LIN N_COL maior matriz  )
		( post-f j k N_LIN N_COL maior matriz j_0 k_0 N_LIN_0 N_COL_0 maior_0 matriz_0 N_LIN_1 N_COL_1 j_1 k_1 )
	)
))