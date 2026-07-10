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
( declare-const value Int )
( declare-const value! Int )
( declare-const empty Int )
( declare-const empty! Int )

( declare-const queue_0 ( Array Int Int ) )
( declare-const front_0 Int )
( declare-const rear_0 Int )
( declare-const size_0 Int )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const value_0 Int )
( declare-const i_1 Int )
( declare-const front_1 Int )
( declare-const rear_1 Int )
( declare-const size_1 Int )
( declare-const empty_0 Int )

( define-fun inv-f( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( value Int )( empty Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( value Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( empty_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = front_1 0 )
		( = rear_1 n_0 )
		( = size_1 n_0 )
		( = empty_0 0 )
		( = queue queue_0 )
		( = front front_1 )
		( = rear rear_1 )
		( = size size_1 )
		( = n n_0 )
		( = i i_1 )
		( = value value_0 )
	)
)

( define-fun trans-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( value Int )( empty Int )( queue! ( Array Int Int ) )( front! Int )( rear! Int )( size! Int )( n! Int )( i! Int )( value! Int )( empty! Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( empty_0 Int ) ) Bool
	( or
		( and
			( = queue! queue )
			( = front! front )
			( = rear! rear )
			( = size! size )
			( = n! n )
			( = i! i )
			( = value! value )
			( = empty! empty )
		)
		( and
			( > size 0 )
			( = queue! ( store queue i i ) )
			( = i! ( + i 1 ) )
			( = value! ( select queue front ) )
			( = front! ( mod ( + front 1 ) 1000 ) )
			( = size! ( - size 1 ) )
			( = rear! rear )
			( = n! n )
			( = empty! empty )
		)
	)
)

( define-fun post-f ( ( queue ( Array Int Int ) )( front Int )( rear Int )( size Int )( n Int )( i Int )( value Int )( empty Int )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( size_0 Int )( n_0 Int )( i_0 Int )( value_0 Int )( i_1 Int )( front_1 Int )( rear_1 Int )( size_1 Int )( empty_0 Int ) ) Bool
	( or
		( not
			( and
				( = queue queue )
				( = front front )
				( = rear rear )
				( = size size )
				( = n n )
				( = i i )
				( = value value )
				( = empty empty )
			)
		)
		( not
			( and
				( not ( > size 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f queue front rear size n i value empty queue_0 front_0 rear_0 size_0 n_0 i_0 value_0 i_1 front_1 rear_1 size_1 empty_0  )
		( inv-f queue front rear size n i value empty )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f queue front rear size n i value empty )
			( trans-f queue front rear size n i value empty queue! front! rear! size! n! i! value! empty! queue_0 front_0 rear_0 size_0 n_0 i_0 value_0 i_1 front_1 rear_1 size_1 empty_0 )
		)
		( inv-f queue! front! rear! size! n! i! value! empty! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f queue front rear size n i value empty  )
		( post-f queue front rear size n i value empty queue_0 front_0 rear_0 size_0 n_0 i_0 value_0 i_1 front_1 rear_1 size_1 empty_0 )
	)
))