(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const queue ( Array Int Int ) )
( declare-const queue! ( Array Int Int ) )
( declare-const front Int )
( declare-const front! Int )
( declare-const rear Int )
( declare-const rear! Int )
( declare-const size Int )
( declare-const size! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const full Int )
( declare-const full! Int )

( declare-const queue_0 ( Array Int Int ) )
( declare-const front_0 Int )
( declare-const rear_0 Int )
( declare-const size_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const front_1 Int )
( declare-const rear_1 Int )
( declare-const size_1 Int )
( declare-const i_1 Int )
( declare-const full_0 Int )

( define-fun inv-f( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( full Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( i_1 Int )( full_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = front_1 0 )
		( = rear_1 0 )
		( = size_1 0 )
		( = i_1 0 )
		( = full_0 0 )
		( = queue queue_0 )
		( = front front_1 )
		( = rear rear_1 )
		( = size size_1 )
		( = n n_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( full Int )( queue! ( Array Int Int ) )( front! Int )( rear! Int )( size! Int )( n! Int )( i! Int )( full! Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( i_1 Int )( full_0 Int ) ) Bool
	( or
		( and
			( = queue! queue )
			( = front! front )
			( = rear! rear )
			( = size! size )
			( = n! n )
			( = i! i )
			( = full! full )
		)
		( and
			( < i n )
			( < size 1000 )
			( = queue! ( store queue rear i ) )
			( = rear! ( mod ( + rear 1 ) 1000 ) )
			( = size! ( + size 1 ) )
			( = full! 1 )
			( = i! ( + i 1 ) )
			( = front! front )
			( = n! n )
		)
		( and
			( < i n )
			( not ( < size 1000 ) )
			( = queue! queue )
			( = front! front )
			( = rear! rear )
			( = size! size )
			( = n! n )
			( = i! i )
			( = full! full )
		)
	)
)

( define-fun post-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( full Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( i_1 Int )( full_0 Int ) ) Bool
	( or
		( not
			( and
				( = queue queue )
				( = front front )
				( = rear rear )
				( = size size )
				( = n n )
				( = i i )
				( = full full )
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
		( pre-f queue front rear size n i full queue_0 front_0 rear_0 size_0 n_0 i_0 front_1 rear_1 size_1 i_1 full_0  )
		( inv-f queue front rear size n i full )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f queue front rear size n i full )
			( trans-f queue front rear size n i full queue! front! rear! size! n! i! full! queue_0 front_0 rear_0 size_0 n_0 i_0 front_1 rear_1 size_1 i_1 full_0 )
		)
		( inv-f queue! front! rear! size! n! i! full! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f queue front rear size n i full  )
		( post-f queue front rear size n i full queue_0 front_0 rear_0 size_0 n_0 i_0 front_1 rear_1 size_1 i_1 full_0 )
	)
))