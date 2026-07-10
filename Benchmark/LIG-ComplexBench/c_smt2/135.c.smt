(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const leaf_count Int )
( declare-const leaf_count! Int )
( declare-const valid ( Array Int Int ) )
( declare-const valid! ( Array Int Int ) )

( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const leaf_count_0 Int )
( declare-const valid_0 ( Array Int Int ) )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const leaf_count_1 Int )

( define-fun inv-f( ( n Int )( i Int )( left Int )( right Int )( leaf_count Int )( valid ( Array Int Int ) ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( i Int )( left Int )( right Int )( leaf_count Int )( valid ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( leaf_count_0 Int )( valid_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( leaf_count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = leaf_count_1 0 )
		( = n n_0 )
		( = i i_2 )
		( = left left_0 )
		( = right right_0 )
		( = leaf_count leaf_count_1 )
		( = valid valid_0 )
	)
)

( define-fun trans-f ( ( n Int )( i Int )( left Int )( right Int )( leaf_count Int )( valid ( Array Int Int ) )( n! Int )( i! Int )( left! Int )( right! Int )( leaf_count! Int )( valid! ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( leaf_count_0 Int )( valid_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( leaf_count_1 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = leaf_count! leaf_count )
			( = valid! valid )
		)
		( and
			( < i n )
			( and ( >= left n ) ( >= right n ) )
			( = valid! ( store valid i 1 ) )
			( = i! ( + i 1 ) )
			( = left! ( + ( * 2 i ) 1 ) )
			( = right! ( + ( * 2 i ) 2 ) )
			( = leaf_count! ( + leaf_count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( and ( >= left n ) ( >= right n ) ) )
			( = n! n )
			( = i! i )
			( = left! left )
			( = right! right )
			( = leaf_count! leaf_count )
			( = valid! valid )
		)
	)
)

( define-fun post-f ( ( n Int )( i Int )( left Int )( right Int )( leaf_count Int )( valid ( Array Int Int ) )( n_0 Int )( i_0 Int )( left_0 Int )( right_0 Int )( leaf_count_0 Int )( valid_0 ( Array Int Int ) )( i_1 Int )( i_2 Int )( leaf_count_1 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = i i )
				( = left left )
				( = right right )
				( = leaf_count leaf_count )
				( = valid valid )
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
		( pre-f n i left right leaf_count valid n_0 i_0 left_0 right_0 leaf_count_0 valid_0 i_1 i_2 leaf_count_1  )
		( inv-f n i left right leaf_count valid )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n i left right leaf_count valid )
			( trans-f n i left right leaf_count valid n! i! left! right! leaf_count! valid! n_0 i_0 left_0 right_0 leaf_count_0 valid_0 i_1 i_2 leaf_count_1 )
		)
		( inv-f n! i! left! right! leaf_count! valid! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n i left right leaf_count valid  )
		( post-f n i left right leaf_count valid n_0 i_0 left_0 right_0 leaf_count_0 valid_0 i_1 i_2 leaf_count_1 )
	)
))