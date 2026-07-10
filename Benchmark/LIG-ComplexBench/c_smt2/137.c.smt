(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const heap ( Array Int Int ) )
( declare-const heap! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const idx Int )
( declare-const idx! Int )
( declare-const parent Int )
( declare-const parent! Int )
( declare-const temp Int )
( declare-const temp! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const heap_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const idx_0 Int )
( declare-const parent_0 Int )
( declare-const temp_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const idx_1 Int )

( define-fun inv-f( ( heap ( Array Int Int ) )( n Int )( idx Int )( parent Int )( temp Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( parent Int )( temp Int )( i Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( parent_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = idx_1 ( - n_0 1 ) )
		( = heap heap_0 )
		( = n n_0 )
		( = idx idx_1 )
		( = parent parent_0 )
		( = temp temp_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( parent Int )( temp Int )( i Int )( heap! ( Array Int Int ) )( n! Int )( idx! Int )( parent! Int )( temp! Int )( i! Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( parent_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( or
		( and
			( = heap! heap )
			( = n! n )
			( = idx! idx )
			( = parent! parent )
			( = temp! temp )
			( = i! i )
		)
		( and
			( > idx 0 )
			( < ( select heap parent ) ( select heap idx ) )
			( = heap! ( store heap i i ) )
			( = i! ( + i 1 ) )
			( = parent! ( div ( - idx 1 ) 2 ) )
			( = temp! ( select heap parent ) )
			( = heap! ( store heap parent ( select heap idx ) ) )
			( = heap! ( store heap idx temp ) )
			( = idx! parent )
			( = idx! 0 )
			( = n! n )
		)
		( and
			( > idx 0 )
			( not ( < ( select heap parent ) ( select heap idx ) ) )
			( = heap! heap )
			( = n! n )
			( = idx! idx )
			( = parent! parent )
			( = temp! temp )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( parent Int )( temp Int )( i Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( parent_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( or
		( not
			( and
				( = heap heap )
				( = n n )
				( = idx idx )
				( = parent parent )
				( = temp temp )
				( = i i )
			)
		)
		( not
			( and
				( not ( > idx 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f heap n idx parent temp i heap_0 n_0 idx_0 parent_0 temp_0 i_0 i_1 idx_1  )
		( inv-f heap n idx parent temp i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f heap n idx parent temp i )
			( trans-f heap n idx parent temp i heap! n! idx! parent! temp! i! heap_0 n_0 idx_0 parent_0 temp_0 i_0 i_1 idx_1 )
		)
		( inv-f heap! n! idx! parent! temp! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f heap n idx parent temp i  )
		( post-f heap n idx parent temp i heap_0 n_0 idx_0 parent_0 temp_0 i_0 i_1 idx_1 )
	)
))