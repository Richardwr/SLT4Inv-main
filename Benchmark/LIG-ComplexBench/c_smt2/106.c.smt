(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const tree ( Array Int Int ) )
( declare-const tree! ( Array Int Int ) )
( declare-const exists ( Array Int Int ) )
( declare-const exists! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const count Int )
( declare-const count! Int )

( declare-const tree_0 ( Array Int Int ) )
( declare-const exists_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const count_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const i_3 Int )
( declare-const count_1 Int )

( define-fun inv-f( ( tree ( Array Int Int ) )( exists ( Array Int Int ) )( n Int )( i Int )( count Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( tree ( Array Int Int ) )( exists ( Array Int Int ) )( n Int )( i Int )( count Int )( tree_0 ( Array Int Int ) )( exists_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( count_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 n_0 )
		( = i_3 0 )
		( = count_1 0 )
		( = tree tree_0 )
		( = exists exists_0 )
		( = n n_0 )
		( = i i_3 )
		( = count count_1 )
	)
)

( define-fun trans-f ( ( tree ( Array Int Int ) )( exists ( Array Int Int ) )( n Int )( i Int )( count Int )( tree! ( Array Int Int ) )( exists! ( Array Int Int ) )( n! Int )( i! Int )( count! Int )( tree_0 ( Array Int Int ) )( exists_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( count_1 Int ) ) Bool
	( or
		( and
			( = tree! tree )
			( = exists! exists )
			( = n! n )
			( = i! i )
			( = count! count )
		)
		( and
			( < i n )
			( select exists i )
			( = tree! ( store tree i i ) )
			( = exists! ( store exists i 1 ) )
			( = i! ( + i 1 ) )
			( = exists! ( store exists i 0 ) )
			( = i! ( + i 1 ) )
			( = count! ( + count 1 ) )
			( = i! ( + i 1 ) )
			( = n! n )
		)
		( and
			( < i n )
			( not ( select exists i ) )
			( = tree! tree )
			( = exists! exists )
			( = n! n )
			( = i! i )
			( = count! count )
		)
	)
)

( define-fun post-f ( ( tree ( Array Int Int ) )( exists ( Array Int Int ) )( n Int )( i Int )( count Int )( tree_0 ( Array Int Int ) )( exists_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( count_0 Int )( i_1 Int )( i_2 Int )( i_3 Int )( count_1 Int ) ) Bool
	( or
		( not
			( and
				( = tree tree )
				( = exists exists )
				( = n n )
				( = i i )
				( = count count )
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
		( pre-f tree exists n i count tree_0 exists_0 n_0 i_0 count_0 i_1 i_2 i_3 count_1  )
		( inv-f tree exists n i count )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f tree exists n i count )
			( trans-f tree exists n i count tree! exists! n! i! count! tree_0 exists_0 n_0 i_0 count_0 i_1 i_2 i_3 count_1 )
		)
		( inv-f tree! exists! n! i! count! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f tree exists n i count  )
		( post-f tree exists n i count tree_0 exists_0 n_0 i_0 count_0 i_1 i_2 i_3 count_1 )
	)
))