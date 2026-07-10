(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const tree ( Array Int Int ) )
( declare-const tree! ( Array Int Int ) )
( declare-const valid ( Array Int Int ) )
( declare-const valid! ( Array Int Int ) )
( declare-const queue ( Array Int Int ) )
( declare-const queue! ( Array Int Int ) )
( declare-const front Int )
( declare-const front! Int )
( declare-const rear Int )
( declare-const rear! Int )
( declare-const n Int )
( declare-const n! Int )
( declare-const count Int )
( declare-const count! Int )
( declare-const idx Int )
( declare-const idx! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const tree_0 ( Array Int Int ) )
( declare-const valid_0 ( Array Int Int ) )
( declare-const queue_0 ( Array Int Int ) )
( declare-const front_0 Int )
( declare-const rear_0 Int )
( declare-const n_0 Int )
( declare-const count_0 Int )
( declare-const idx_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const front_1 Int )
( declare-const rear_1 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( tree ( Array Int Int ) )( valid ( Array Int Int ) )( queue ( Array Int Int ) )( front Int )( rear Int )( n Int )( count Int )( idx Int )( left Int )( right Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( tree ( Array Int Int ) )( valid ( Array Int Int ) )( queue ( Array Int Int ) )( front Int )( rear Int )( n Int )( count Int )( idx Int )( left Int )( right Int )( i Int )( tree_0 ( Array Int Int ) )( valid_0 ( Array Int Int ) )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( n_0 Int )( count_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( front_1 Int )( rear_1 Int )( count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = i_2 n_0 )
		( = front_1 0 )
		( = rear_1 0 )
		( = count_1 0 )
		( = tree tree_0 )
		( = valid valid_0 )
		( = queue queue_0 )
		( = front front_1 )
		( = rear rear_1 )
		( = n n_0 )
		( = count count_1 )
		( = idx idx_0 )
		( = left left_0 )
		( = right right_0 )
		( = i i_2 )
	)
)

( define-fun trans-f ( ( tree ( Array Int Int ) )( valid ( Array Int Int ) )( queue ( Array Int Int ) )( front Int )( rear Int )( n Int )( count Int )( idx Int )( left Int )( right Int )( i Int )( tree! ( Array Int Int ) )( valid! ( Array Int Int ) )( queue! ( Array Int Int ) )( front! Int )( rear! Int )( n! Int )( count! Int )( idx! Int )( left! Int )( right! Int )( i! Int )( tree_0 ( Array Int Int ) )( valid_0 ( Array Int Int ) )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( n_0 Int )( count_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( front_1 Int )( rear_1 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = tree! tree )
			( = valid! valid )
			( = queue! queue )
			( = front! front )
			( = rear! rear )
			( = n! n )
			( = count! count )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = i! i )
		)
		( and
			( < front rear )
			( < right n )
			( = tree! ( store tree i i ) )
			( = valid! ( store valid i 1 ) )
			( = i! ( + i 1 ) )
			( = valid! ( store valid i 0 ) )
			( = i! ( + i 1 ) )
			( = idx! ( select queue front ) )
			( = front! ( + front 1 ) )
			( = count! ( + count 1 ) )
			( = left! ( + ( * 2 idx ) 1 ) )
			( = right! ( + ( * 2 idx ) 2 ) )
			( = queue! ( store queue rear left ) )
			( = rear! ( + rear 1 ) )
			( = queue! ( store queue rear right ) )
			( = rear! ( + rear 1 ) )
			( = n! n )
		)
		( and
			( < front rear )
			( not ( < right n ) )
			( = tree! tree )
			( = valid! valid )
			( = queue! queue )
			( = front! front )
			( = rear! rear )
			( = n! n )
			( = count! count )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( tree ( Array Int Int ) )( valid ( Array Int Int ) )( queue ( Array Int Int ) )( front Int )( rear Int )( n Int )( count Int )( idx Int )( left Int )( right Int )( i Int )( tree_0 ( Array Int Int ) )( valid_0 ( Array Int Int ) )( queue_0 ( Array Int Int ) )( front_0 Int )( rear_0 Int )( n_0 Int )( count_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( i_0 Int )( i_1 Int )( i_2 Int )( front_1 Int )( rear_1 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = tree tree )
				( = valid valid )
				( = queue queue )
				( = front front )
				( = rear rear )
				( = n n )
				( = count count )
				( = idx idx )
				( = left left )
				( = right right )
				( = i i )
			)
		)
		( not
			( and
				( not ( < front rear ) )
				( > n 0 )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f tree valid queue front rear n count idx left right i tree_0 valid_0 queue_0 front_0 rear_0 n_0 count_0 idx_0 left_0 right_0 i_0 i_1 i_2 front_1 rear_1 count_1  )
		( inv-f tree valid queue front rear n count idx left right i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f tree valid queue front rear n count idx left right i )
			( trans-f tree valid queue front rear n count idx left right i tree! valid! queue! front! rear! n! count! idx! left! right! i! tree_0 valid_0 queue_0 front_0 rear_0 n_0 count_0 idx_0 left_0 right_0 i_0 i_1 i_2 front_1 rear_1 count_1 )
		)
		( inv-f tree! valid! queue! front! rear! n! count! idx! left! right! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f tree valid queue front rear n count idx left right i  )
		( post-f tree valid queue front rear n count idx left right i tree_0 valid_0 queue_0 front_0 rear_0 n_0 count_0 idx_0 left_0 right_0 i_0 i_1 i_2 front_1 rear_1 count_1 )
	)
))