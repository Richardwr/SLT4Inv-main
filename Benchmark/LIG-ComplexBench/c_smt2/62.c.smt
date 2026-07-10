(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const MAX Int )
( declare-const MAX! Int )
( declare-const input_string ( Array Int Int ) )
( declare-const input_string! ( Array Int Int ) )
( declare-const vogal_array ( Array Int Int ) )
( declare-const vogal_array! ( Array Int Int ) )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const cont Int )
( declare-const cont! Int )
( declare-const tam_string Int )
( declare-const tam_string! Int )
( declare-const n_caracter Int )
( declare-const n_caracter! Int )
( declare-const cont_aux Int )
( declare-const cont_aux! Int )

( declare-const MAX_0 Int )
( declare-const input_string_0 ( Array Int Int ) )
( declare-const vogal_array_0 ( Array Int Int ) )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const cont_0 Int )
( declare-const tam_string_0 Int )
( declare-const n_caracter_0 Int )
( declare-const cont_aux_0 Int )
( declare-const i_1 Int )
( declare-const n_caracter_1 Int )
( declare-const cont_1 Int )
( declare-const i_2 Int )
( declare-const j_1 Int )
( declare-const i_3 Int )
( declare-const j_2 Int )

( define-fun inv-f( ( MAX Int )( input_string ( Array Int Int ) )( vogal_array ( Array Int Int ) )( i Int )( j Int )( cont Int )( tam_string Int )( n_caracter Int )( cont_aux Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( MAX Int )( input_string ( Array Int Int ) )( vogal_array ( Array Int Int ) )( i Int )( j Int )( cont Int )( tam_string Int )( n_caracter Int )( cont_aux Int )( MAX_0 Int )( input_string_0 ( Array Int Int ) )( vogal_array_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( cont_0 Int )( tam_string_0 Int )( n_caracter_0 Int )( cont_aux_0 Int )( i_1 Int )( n_caracter_1 Int )( cont_1 Int )( i_2 Int )( j_1 Int )( i_3 Int )( j_2 Int ) ) Bool
	( and
		( = i_1 0 )
		( = n_caracter_1 0 )
		( = cont_1 0 )
		( = i_2 0 )
		( = j_1 0 )
		( = i_3 0 )
		( = j_2 0 )
		( = MAX MAX_0 )
		( = input_string input_string_0 )
		( = vogal_array vogal_array_0 )
		( = i i_3 )
		( = j j_2 )
		( = cont cont_1 )
		( = tam_string tam_string_0 )
		( = n_caracter n_caracter_1 )
		( = cont_aux cont_aux_0 )
	)
)

( define-fun trans-f ( ( MAX Int )( input_string ( Array Int Int ) )( vogal_array ( Array Int Int ) )( i Int )( j Int )( cont Int )( tam_string Int )( n_caracter Int )( cont_aux Int )( MAX! Int )( input_string! ( Array Int Int ) )( vogal_array! ( Array Int Int ) )( i! Int )( j! Int )( cont! Int )( tam_string! Int )( n_caracter! Int )( cont_aux! Int )( MAX_0 Int )( input_string_0 ( Array Int Int ) )( vogal_array_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( cont_0 Int )( tam_string_0 Int )( n_caracter_0 Int )( cont_aux_0 Int )( i_1 Int )( n_caracter_1 Int )( cont_1 Int )( i_2 Int )( j_1 Int )( i_3 Int )( j_2 Int ) ) Bool
	( or
		( and
			( = MAX! MAX )
			( = input_string! input_string )
			( = vogal_array! vogal_array )
			( = i! i )
			( = j! j )
			( = cont! cont )
			( = tam_string! tam_string )
			( = n_caracter! n_caracter )
			( = cont_aux! cont_aux )
		)
		( and
			( < j ( div MAX 2 ) )
			( = ( select input_string i ) ( select vogal_array j ) )
			( = input_string! ( store input_string i true ) )
			( = i! ( + i 1 ) )
			( = n_caracter! ( + n_caracter 1 ) )
			( = cont! ( + cont 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = cont_aux! ( + cont_aux 1 ) )
			( = j! ( + j 1 ) )
			( = i! ( + i 1 ) )
			( = MAX! MAX )
			( = vogal_array! vogal_array )
			( = tam_string! tam_string )
		)
		( and
			( < j ( div MAX 2 ) )
			( not ( = ( select input_string i ) ( select vogal_array j ) ) )
			( = MAX! MAX )
			( = input_string! input_string )
			( = vogal_array! vogal_array )
			( = i! i )
			( = j! j )
			( = cont! cont )
			( = tam_string! tam_string )
			( = n_caracter! n_caracter )
			( = cont_aux! cont_aux )
		)
	)
)

( define-fun post-f ( ( MAX Int )( input_string ( Array Int Int ) )( vogal_array ( Array Int Int ) )( i Int )( j Int )( cont Int )( tam_string Int )( n_caracter Int )( cont_aux Int )( MAX_0 Int )( input_string_0 ( Array Int Int ) )( vogal_array_0 ( Array Int Int ) )( i_0 Int )( j_0 Int )( cont_0 Int )( tam_string_0 Int )( n_caracter_0 Int )( cont_aux_0 Int )( i_1 Int )( n_caracter_1 Int )( cont_1 Int )( i_2 Int )( j_1 Int )( i_3 Int )( j_2 Int ) ) Bool
	( or
		( not
			( and
				( = MAX MAX )
				( = input_string input_string )
				( = vogal_array vogal_array )
				( = i i )
				( = j j )
				( = cont cont )
				( = tam_string tam_string )
				( = n_caracter n_caracter )
				( = cont_aux cont_aux )
			)
		)
		( not
			( and
				( not ( < j ( div MAX 2 ) ) )
				( not ( = ( select input_string ( - MAX 1 ) ) true ) )
				( not ( = cont_aux cont ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux MAX_0 input_string_0 vogal_array_0 i_0 j_0 cont_0 tam_string_0 n_caracter_0 cont_aux_0 i_1 n_caracter_1 cont_1 i_2 j_1 i_3 j_2  )
		( inv-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux )
			( trans-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux MAX! input_string! vogal_array! i! j! cont! tam_string! n_caracter! cont_aux! MAX_0 input_string_0 vogal_array_0 i_0 j_0 cont_0 tam_string_0 n_caracter_0 cont_aux_0 i_1 n_caracter_1 cont_1 i_2 j_1 i_3 j_2 )
		)
		( inv-f MAX! input_string! vogal_array! i! j! cont! tam_string! n_caracter! cont_aux! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux  )
		( post-f MAX input_string vogal_array i j cont tam_string n_caracter cont_aux MAX_0 input_string_0 vogal_array_0 i_0 j_0 cont_0 tam_string_0 n_caracter_0 cont_aux_0 i_1 n_caracter_1 cont_1 i_2 j_1 i_3 j_2 )
	)
))