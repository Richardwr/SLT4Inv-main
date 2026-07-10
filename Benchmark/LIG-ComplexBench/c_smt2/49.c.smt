(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const MAX Int )
( declare-const MAX! Int )
( declare-const str1 ( Array Int Int ) )
( declare-const str1! ( Array Int Int ) )
( declare-const str2 ( Array Int Int ) )
( declare-const str2! ( Array Int Int ) )
( declare-const cont Int )
( declare-const cont! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )

( declare-const MAX_0 Int )
( declare-const str1_0 ( Array Int Int ) )
( declare-const str2_0 ( Array Int Int ) )
( declare-const cont_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const cont_1 Int )
( declare-const str1_1 ( Array Int Int ) )
( declare-const j_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )

( define-fun inv-f( ( MAX Int )( str1 ( Array Int Int ) )( str2 ( Array Int Int ) )( cont Int )( i Int )( j Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( MAX Int )( str1 ( Array Int Int ) )( str2 ( Array Int Int ) )( cont Int )( i Int )( j Int )( MAX_0 Int )( str1_0 ( Array Int Int ) )( str2_0 ( Array Int Int ) )( cont_0 Int )( i_0 Int )( j_0 Int )( cont_1 Int )( str1_1 ( Array Int Int ) )( j_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( and
		( = cont_1 0 )
		( > MAX_0 0 )
		( = str1_1 ( store str1_0 ( - MAX_0 1 ) true ) )
		( = j_1 0 )
		( = i_1 ( - MAX_0 1 ) )
		( = i_2 0 )
		( = MAX MAX_0 )
		( = str1 str1_1 )
		( = str2 str2_0 )
		( = cont cont_1 )
		( = i i_2 )
		( = j j_1 )
	)
)

( define-fun trans-f ( ( MAX Int )( str1 ( Array Int Int ) )( str2 ( Array Int Int ) )( cont Int )( i Int )( j Int )( MAX! Int )( str1! ( Array Int Int ) )( str2! ( Array Int Int ) )( cont! Int )( i! Int )( j! Int )( MAX_0 Int )( str1_0 ( Array Int Int ) )( str2_0 ( Array Int Int ) )( cont_0 Int )( i_0 Int )( j_0 Int )( cont_1 Int )( str1_1 ( Array Int Int ) )( j_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( and
			( = MAX! MAX )
			( = str1! str1 )
			( = str2! str2 )
			( = cont! cont )
			( = i! i )
			( = j! j )
		)
		( and
			( < i MAX )
			( = str2! ( store str2 j ( select str1 i ) ) )
			( = j! ( + j 1 ) )
			( = i! ( - i 1 ) )
			( = j! ( - j 1 ) )
			( = i! ( + i 1 ) )
			( = MAX! MAX )
			( = str1! str1 )
			( = cont! cont )
		)
	)
)

( define-fun post-f ( ( MAX Int )( str1 ( Array Int Int ) )( str2 ( Array Int Int ) )( cont Int )( i Int )( j Int )( MAX_0 Int )( str1_0 ( Array Int Int ) )( str2_0 ( Array Int Int ) )( cont_0 Int )( i_0 Int )( j_0 Int )( cont_1 Int )( str1_1 ( Array Int Int ) )( j_1 Int )( i_1 Int )( i_2 Int ) ) Bool
	( or
		( not
			( and
				( = MAX MAX )
				( = str1 str1 )
				( = str2 str2 )
				( = cont cont )
				( = i i )
				( = j j )
			)
		)
		( not
			( and
				( not ( < i MAX ) )
				( not ( = ( select str1 i ) ( select str2 j ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f MAX str1 str2 cont i j MAX_0 str1_0 str2_0 cont_0 i_0 j_0 cont_1 str1_1 j_1 i_1 i_2  )
		( inv-f MAX str1 str2 cont i j )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f MAX str1 str2 cont i j )
			( trans-f MAX str1 str2 cont i j MAX! str1! str2! cont! i! j! MAX_0 str1_0 str2_0 cont_0 i_0 j_0 cont_1 str1_1 j_1 i_1 i_2 )
		)
		( inv-f MAX! str1! str2! cont! i! j! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f MAX str1 str2 cont i j  )
		( post-f MAX str1 str2 cont i j MAX_0 str1_0 str2_0 cont_0 i_0 j_0 cont_1 str1_1 j_1 i_1 i_2 )
	)
))