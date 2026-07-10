(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const heap ( Array Int Int ) )
( declare-const heap! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const idx Int )
( declare-const idx! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const largest Int )
( declare-const largest! Int )
( declare-const temp Int )
( declare-const temp! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const heap_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const idx_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const largest_0 Int )
( declare-const temp_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const idx_1 Int )

( define-fun inv-f( ( heap ( Array Int Int ) )( n Int )( idx Int )( left Int )( right Int )( largest Int )( temp Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( left Int )( right Int )( largest Int )( temp Int )( i Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( largest_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = idx_1 0 )
		( = heap heap_0 )
		( = n n_0 )
		( = idx idx_1 )
		( = left left_0 )
		( = right right_0 )
		( = largest largest_0 )
		( = temp temp_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( left Int )( right Int )( largest Int )( temp Int )( i Int )( heap! ( Array Int Int ) )( n! Int )( idx! Int )( left! Int )( right! Int )( largest! Int )( temp! Int )( i! Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( largest_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( or
		( and
			( = heap! heap )
			( = n! n )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = largest! largest )
			( = temp! temp )
			( = i! i )
		)
		( and
			( < idx n )
			( not ( = largest idx ) )
			( = heap! ( store heap i ( - n i ) ) )
			( = i! ( + i 1 ) )
			( = left! ( + ( * 2 idx ) 1 ) )
			( = right! ( + ( * 2 idx ) 2 ) )
			( = largest! idx )
			( = largest! left )
			( = largest! right )
			( = temp! ( select heap idx ) )
			( = heap! ( store heap idx ( select heap largest ) ) )
			( = heap! ( store heap largest temp ) )
			( = idx! largest )
			( = idx! n )
			( = n! n )
		)
		( and
			( < idx n )
			( not ( not ( = largest idx ) ) )
			( = heap! heap )
			( = n! n )
			( = idx! idx )
			( = left! left )
			( = right! right )
			( = largest! largest )
			( = temp! temp )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( heap ( Array Int Int ) )( n Int )( idx Int )( left Int )( right Int )( largest Int )( temp Int )( i Int )( heap_0 ( Array Int Int ) )( n_0 Int )( idx_0 Int )( left_0 Int )( right_0 Int )( largest_0 Int )( temp_0 Int )( i_0 Int )( i_1 Int )( idx_1 Int ) ) Bool
	( or
		( not
			( and
				( = heap heap )
				( = n n )
				( = idx idx )
				( = left left )
				( = right right )
				( = largest largest )
				( = temp temp )
				( = i i )
			)
		)
		( not
			( and
				( not ( < idx n ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f heap n idx left right largest temp i heap_0 n_0 idx_0 left_0 right_0 largest_0 temp_0 i_0 i_1 idx_1  )
		( inv-f heap n idx left right largest temp i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f heap n idx left right largest temp i )
			( trans-f heap n idx left right largest temp i heap! n! idx! left! right! largest! temp! i! heap_0 n_0 idx_0 left_0 right_0 largest_0 temp_0 i_0 i_1 idx_1 )
		)
		( inv-f heap! n! idx! left! right! largest! temp! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f heap n idx left right largest temp i  )
		( post-f heap n idx left right largest temp i heap_0 n_0 idx_0 left_0 right_0 largest_0 temp_0 i_0 i_1 idx_1 )
	)
))