(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const nodes_at_level Int )
( declare-const nodes_at_level! Int )
( declare-const total Int )
( declare-const total! Int )
( declare-const height Int )
( declare-const height! Int )

( declare-const n_0 Int )
( declare-const nodes_at_level_0 Int )
( declare-const total_0 Int )
( declare-const height_0 Int )
( declare-const nodes_at_level_1 Int )
( declare-const total_1 Int )
( declare-const height_1 Int )

( define-fun inv-f( ( n Int )( nodes_at_level Int )( total Int )( height Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( nodes_at_level Int )( total Int )( height Int )( n_0 Int )( nodes_at_level_0 Int )( total_0 Int )( height_0 Int )( nodes_at_level_1 Int )( total_1 Int )( height_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = nodes_at_level_1 1 )
		( = total_1 0 )
		( = height_1 0 )
		( = n n_0 )
		( = nodes_at_level nodes_at_level_1 )
		( = total total_1 )
		( = height height_1 )
	)
)

( define-fun trans-f ( ( n Int )( nodes_at_level Int )( total Int )( height Int )( n! Int )( nodes_at_level! Int )( total! Int )( height! Int )( n_0 Int )( nodes_at_level_0 Int )( total_0 Int )( height_0 Int )( nodes_at_level_1 Int )( total_1 Int )( height_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = nodes_at_level! nodes_at_level )
			( = total! total )
			( = height! height )
		)
		( and
			( < total n )
			( = total! ( + total nodes_at_level ) )
			( = nodes_at_level! ( * nodes_at_level 2 ) )
			( = height! ( + height 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( n Int )( nodes_at_level Int )( total Int )( height Int )( n_0 Int )( nodes_at_level_0 Int )( total_0 Int )( height_0 Int )( nodes_at_level_1 Int )( total_1 Int )( height_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = nodes_at_level nodes_at_level )
				( = total total )
				( = height height )
			)
		)
		( not
			( and
				( not ( < total n ) )
				( > n 0 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n nodes_at_level total height n_0 nodes_at_level_0 total_0 height_0 nodes_at_level_1 total_1 height_1  )
		( inv-f n nodes_at_level total height )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n nodes_at_level total height )
			( trans-f n nodes_at_level total height n! nodes_at_level! total! height! n_0 nodes_at_level_0 total_0 height_0 nodes_at_level_1 total_1 height_1 )
		)
		( inv-f n! nodes_at_level! total! height! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n nodes_at_level total height  )
		( post-f n nodes_at_level total height n_0 nodes_at_level_0 total_0 height_0 nodes_at_level_1 total_1 height_1 )
	)
))