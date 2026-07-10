(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const queue ( Array Int Int ) )
( declare-const queue! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const front Int )
( declare-const front! Int )
( declare-const rear Int )
( declare-const rear! Int )
( declare-const sum Int )
( declare-const sum! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const queue_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const front_0 Int )
( declare-const rear_0 Int )
( declare-const sum_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const front_1 Int )
( declare-const rear_1 Int )
( declare-const sum_1 Int )

( define-fun inv-f( ( queue ( Array Int Int ) )( n Int )( front Int )( rear Int )( sum Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( queue ( Array Int Int ) )( n Int )( front Int )( rear Int )( sum Int )( i Int )( queue_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( sum_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( sum_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = front_1 0 )
		( = rear_1 n_0 )
		( = sum_1 0 )
		( = queue queue_0 )
		( = n n_0 )
		( = front front_1 )
		( = rear rear_1 )
		( = sum sum_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( queue ( Array Int Int ) )( n Int )( front Int )( rear Int )( sum Int )( i Int )( queue! ( Array Int Int ) )( n! Int )( front! Int )( rear! Int )( sum! Int )( i! Int )( queue_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( sum_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( sum_1 Int ) ) Bool
	( or
		( and
			( = queue! queue )
			( = n! n )
			( = front! front )
			( = rear! rear )
			( = sum! sum )
			( = i! i )
		)
		( and
			( < front rear )
			( = queue! ( store queue i 1 ) )
			( = i! ( + i 1 ) )
			( = sum! ( + sum ( select queue front ) ) )
			( = front! ( + front 1 ) )
			( = n! n )
			( = rear! rear )
		)
	)
)

( define-fun post-f ( ( queue ( Array Int Int ) )( n Int )( front Int )( rear Int )( sum Int )( i Int )( queue_0 ( Array Int Int ) )( n_0 Int )( front_0 Int )( rear_0 Int )( sum_0 Int )( i_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( sum_1 Int ) ) Bool
	( or
		( not
			( and
				( = queue queue )
				( = n n )
				( = front front )
				( = rear rear )
				( = sum sum )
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
		( pre-f queue n front rear sum i queue_0 n_0 front_0 rear_0 sum_0 i_0 i_1 front_1 rear_1 sum_1  )
		( inv-f queue n front rear sum i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f queue n front rear sum i )
			( trans-f queue n front rear sum i queue! n! front! rear! sum! i! queue_0 n_0 front_0 rear_0 sum_0 i_0 i_1 front_1 rear_1 sum_1 )
		)
		( inv-f queue! n! front! rear! sum! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f queue n front rear sum i  )
		( post-f queue n front rear sum i queue_0 n_0 front_0 rear_0 sum_0 i_0 i_1 front_1 rear_1 sum_1 )
	)
))