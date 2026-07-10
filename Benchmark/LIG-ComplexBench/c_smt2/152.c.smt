(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const n Int )
( declare-const n! Int )
( declare-const left Int )
( declare-const left! Int )
( declare-const right Int )
( declare-const right! Int )
( declare-const a ( Array Int Int ) )
( declare-const a! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const palindrome Int )
( declare-const palindrome! Int )

( declare-const n_0 Int )
( declare-const left_0 Int )
( declare-const right_0 Int )
( declare-const a_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const left_1 Int )
( declare-const right_1 Int )
( declare-const palindrome_0 Int )

( define-fun inv-f( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( i Int )( palindrome Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( i Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( palindrome_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = left_1 0 )
		( = right_1 ( - n_0 1 ) )
		( = palindrome_0 1 )
		( = n n_0 )
		( = left left_1 )
		( = right right_1 )
		( = a a_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( i Int )( palindrome Int )( n! Int )( left! Int )( right! Int )( a! ( Array Int Int ) )( i! Int )( palindrome! Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( palindrome_0 Int ) ) Bool
	( or
		( and
			( = n! n )
			( = left! left )
			( = right! right )
			( = a! a )
			( = i! i )
			( = palindrome! palindrome )
		)
		( and
			( < left right )
			( not ( = ( select a left ) ( select a right ) ) )
			( = a! ( store a i 1 ) )
			( = i! ( + i 1 ) )
			( = palindrome! 0 )
			( = left! ( + left 1 ) )
			( = right! ( - right 1 ) )
			( = n! n )
		)
		( and
			( < left right )
			( not ( not ( = ( select a left ) ( select a right ) ) ) )
			( = n! n )
			( = left! left )
			( = right! right )
			( = a! a )
			( = i! i )
			( = palindrome! palindrome )
		)
	)
)

( define-fun post-f ( ( n Int )( left Int )( right Int )( a ( Array Int Int ) )( i Int )( palindrome Int )( n_0 Int )( left_0 Int )( right_0 Int )( a_0 ( Array Int Int ) )( i_0 Int )( i_1 Int )( left_1 Int )( right_1 Int )( palindrome_0 Int ) ) Bool
	( or
		( not
			( and
				( = n n )
				( = left left )
				( = right right )
				( = a a )
				( = i i )
				( = palindrome palindrome )
			)
		)
		( not
			( and
				( not ( < left right ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f n left right a i palindrome n_0 left_0 right_0 a_0 i_0 i_1 left_1 right_1 palindrome_0  )
		( inv-f n left right a i palindrome )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f n left right a i palindrome )
			( trans-f n left right a i palindrome n! left! right! a! i! palindrome! n_0 left_0 right_0 a_0 i_0 i_1 left_1 right_1 palindrome_0 )
		)
		( inv-f n! left! right! a! i! palindrome! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f n left right a i palindrome  )
		( post-f n left right a i palindrome n_0 left_0 right_0 a_0 i_0 i_1 left_1 right_1 palindrome_0 )
	)
))