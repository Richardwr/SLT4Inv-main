(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const q1 ( Array Int Int ) )
( declare-const q1! ( Array Int Int ) )
( declare-const q2 ( Array Int Int ) )
( declare-const q2! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const front Int )
( declare-const front! Int )
( declare-const rear Int )
( declare-const rear! Int )
( declare-const k Int )
( declare-const k! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const q1_0 ( Array Int Int ) )
( declare-const q2_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const front_0 Int )
( declare-const rear_0 Int )
( declare-const k_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const front_1 Int )
( declare-const rear_1 Int )
( declare-const k_1 Int )

( define-fun inv-f( ( q1 ( Array Int Int ) )( q2 ( Array Int Int ) )( n Int )( front Int )( rear Int )( k Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( q1 ( Array Int Int ) )( q2 ( Array Int Int ) )( n Int )( front Int )( rear Int )( k Int )( i Int )( q1_0 ( Array Int Int ) )( q2_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( k_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( k_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = front_1 0 )
		( = rear_1 n_0 )
		( = k_1 0 )
		( = q1 q1_0 )
		( = q2 q2_0 )
		( = n n_0 )
		( = front front_1 )
		( = rear rear_1 )
		( = k k_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( q1 ( Array Int Int ) )( q2 ( Array Int Int ) )( n Int )( front Int )( rear Int )( k Int )( i Int )( q1! ( Array Int Int ) )( q2! ( Array Int Int ) )( n! Int )( front! Int )( rear! Int )( k! Int )( i! Int )( q1_0 ( Array Int Int ) )( q2_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( k_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( k_1 Int ) ) Bool
	( or
		( and
			( = q1! q1 )
			( = q2! q2 )
			( = n! n )
			( = front! front )
			( = rear! rear )
			( = k! k )
			( = i! i )
		)
		( and
			( < front rear )
			( = q1! ( store q1 i i ) )
			( = i! ( + i 1 ) )
			( = q2! ( store q2 k ( select q1 front ) ) )
			( = k! ( + k 1 ) )
			( = front! ( + front 1 ) )
			( = n! n )
			( = rear! rear )
		)
	)
)

( define-fun post-f ( ( q1 ( Array Int Int ) )( q2 ( Array Int Int ) )( n Int )( front Int )( rear Int )( k Int )( i Int )( q1_0 ( Array Int Int ) )( q2_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( k_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( k_1 Int ) ) Bool
	( or
		( not
			( and
				( = q1 q1 )
				( = q2 q2 )
				( = n n )
				( = front front )
				( = rear rear )
				( = k k )
				( = i i )
			)
		)
		( not
			( and
				( not ( < front rear ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f q1 q2 n front rear k i q1_0 q2_0 n_0 front_0 rear_0 k_0 i_0 i_1 front_1 rear_1 k_1  )
		( inv-f q1 q2 n front rear k i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f q1 q2 n front rear k i )
			( trans-f q1 q2 n front rear k i q1! q2! n! front! rear! k! i! q1_0 q2_0 n_0 front_0 rear_0 k_0 i_0 i_1 front_1 rear_1 k_1 )
		)
		( inv-f q1! q2! n! front! rear! k! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f q1 q2 n front rear k i  )
		( post-f q1 q2 n front rear k i q1_0 q2_0 n_0 front_0 rear_0 k_0 i_0 i_1 front_1 rear_1 k_1 )
	)
))