(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_len ( Array Int Int ) )
( declare-const field_len! ( Array Int Int ) )
( declare-const field_freq ( Array Int Int ) )
( declare-const field_freq! ( Array Int Int ) )
( declare-const field_vowels ( Array Int Int ) )
( declare-const field_vowels! ( Array Int Int ) )
( declare-const field_ok ( Array Int Int ) )
( declare-const field_ok! ( Array Int Int ) )
( declare-const s ( Array Int Int ) )
( declare-const s! ( Array Int Int ) )
( declare-const t ( Array Int Int ) )
( declare-const t! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const j Int )
( declare-const j! Int )
( declare-const st Int )
( declare-const st! Int )

( declare-const field_len_0 ( Array Int Int ) )
( declare-const field_freq_0 ( Array Int Int ) )
( declare-const field_vowels_0 ( Array Int Int ) )
( declare-const field_ok_0 ( Array Int Int ) )
( declare-const s_0 ( Array Int Int ) )
( declare-const t_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const j_0 Int )
( declare-const st_0 Int )
( declare-const i_1 Int )
( declare-const s_1 ( Array Int Int ) )
( declare-const j_1 Int )
( declare-const field_len_1 ( Array Int Int ) )
( declare-const field_vowels_1 ( Array Int Int ) )
( declare-const field_ok_1 ( Array Int Int ) )
( declare-const i_2 Int )
( declare-const t_1 ( Array Int Int ) )
( declare-const i_3 Int )

( define-fun inv-f( ( field_len ( Array Int Int ) )( field_freq ( Array Int Int ) )( field_vowels ( Array Int Int ) )( field_ok ( Array Int Int ) )( s ( Array Int Int ) )( t ( Array Int Int ) )( n Int )( i Int )( j Int )( st Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_len ( Array Int Int ) )( field_freq ( Array Int Int ) )( field_vowels ( Array Int Int ) )( field_ok ( Array Int Int ) )( s ( Array Int Int ) )( t ( Array Int Int ) )( n Int )( i Int )( j Int )( st Int )( field_len_0 ( Array Int Int ) )( field_freq_0 ( Array Int Int ) )( field_vowels_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( s_0 ( Array Int Int ) )( t_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( st_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( j_1 Int )( field_len_1 ( Array Int Int ) )( field_vowels_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( t_1 ( Array Int Int ) )( i_3 Int ) ) Bool
	( and
		( >= n_0 0 )
		( < n_0 1000 )
		( = i_1 0 )
		( = s_1 ( store s_0 n_0 true ) )
		( = j_1 0 )
		( = field_len_1 ( store field_len_0 st_0 0 ) )
		( = field_vowels_1 ( store field_vowels_0 st_0 0 ) )
		( = field_ok_1 ( store field_ok_0 st_0 1 ) )
		( = i_2 0 )
		( = t_1 ( store t_0 i_2 true ) )
		( = i_3 0 )
		( = field_len field_len_1 )
		( = field_freq field_freq_0 )
		( = field_vowels field_vowels_1 )
		( = field_ok field_ok_1 )
		( = s s_1 )
		( = t t_1 )
		( = n n_0 )
		( = i i_3 )
		( = j j_1 )
		( = st st_0 )
	)
)

( define-fun trans-f ( ( field_len ( Array Int Int ) )( field_freq ( Array Int Int ) )( field_vowels ( Array Int Int ) )( field_ok ( Array Int Int ) )( s ( Array Int Int ) )( t ( Array Int Int ) )( n Int )( i Int )( j Int )( st Int )( field_len! ( Array Int Int ) )( field_freq! ( Array Int Int ) )( field_vowels! ( Array Int Int ) )( field_ok! ( Array Int Int ) )( s! ( Array Int Int ) )( t! ( Array Int Int ) )( n! Int )( i! Int )( j! Int )( st! Int )( field_len_0 ( Array Int Int ) )( field_freq_0 ( Array Int Int ) )( field_vowels_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( s_0 ( Array Int Int ) )( t_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( st_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( j_1 Int )( field_len_1 ( Array Int Int ) )( field_vowels_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( t_1 ( Array Int Int ) )( i_3 Int ) ) Bool
	( or
		( and
			( = field_len! field_len )
			( = field_freq! field_freq )
			( = field_vowels! field_vowels )
			( = field_ok! field_ok )
			( = s! s )
			( = t! t )
			( = n! n )
			( = i! i )
			( = j! j )
			( = st! st )
		)
		( and
			( not ( = ( select t i ) true ) )
			( or ( < ( select t i ) true ) ( > ( select t i ) true ) )
			( = s! ( store s i true ) )
			( = i! ( + i 1 ) )
			( = None! ( store None j 0 ) )
			( = j! ( + j 1 ) )
			( = t! ( store t i ( select s i ) ) )
			( = None! ( store None true ( + ( select ( select field_freq st ) true ) 1 ) ) )
			( = field_vowels! ( store field_vowels st ( + ( select field_vowels st ) 1 ) ) )
			( = field_len! ( store field_len st ( + ( select field_len st ) 1 ) ) )
			( = i! ( + i 1 ) )
			( = field_ok! ( store field_ok st 0 ) )
			( = i! ( + i 1 ) )
			( = field_freq! field_freq )
			( = n! n )
			( = st! st )
		)
		( and
			( not ( = ( select t i ) true ) )
			( not ( or ( < ( select t i ) true ) ( > ( select t i ) true ) ) )
			( = field_len! field_len )
			( = field_freq! field_freq )
			( = field_vowels! field_vowels )
			( = field_ok! field_ok )
			( = s! s )
			( = t! t )
			( = n! n )
			( = i! i )
			( = j! j )
			( = st! st )
		)
	)
)

( define-fun post-f ( ( field_len ( Array Int Int ) )( field_freq ( Array Int Int ) )( field_vowels ( Array Int Int ) )( field_ok ( Array Int Int ) )( s ( Array Int Int ) )( t ( Array Int Int ) )( n Int )( i Int )( j Int )( st Int )( field_len_0 ( Array Int Int ) )( field_freq_0 ( Array Int Int ) )( field_vowels_0 ( Array Int Int ) )( field_ok_0 ( Array Int Int ) )( s_0 ( Array Int Int ) )( t_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( j_0 Int )( st_0 Int )( i_1 Int )( s_1 ( Array Int Int ) )( j_1 Int )( field_len_1 ( Array Int Int ) )( field_vowels_1 ( Array Int Int ) )( field_ok_1 ( Array Int Int ) )( i_2 Int )( t_1 ( Array Int Int ) )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_len field_len )
				( = field_freq field_freq )
				( = field_vowels field_vowels )
				( = field_ok field_ok )
				( = s s )
				( = t t )
				( = n n )
				( = i i )
				( = j j )
				( = st st )
			)
		)
		( not
			( and
				( not ( not ( = ( select t i ) true ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_len field_freq field_vowels field_ok s t n i j st field_len_0 field_freq_0 field_vowels_0 field_ok_0 s_0 t_0 n_0 i_0 j_0 st_0 i_1 s_1 j_1 field_len_1 field_vowels_1 field_ok_1 i_2 t_1 i_3  )
		( inv-f field_len field_freq field_vowels field_ok s t n i j st )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_len field_freq field_vowels field_ok s t n i j st )
			( trans-f field_len field_freq field_vowels field_ok s t n i j st field_len! field_freq! field_vowels! field_ok! s! t! n! i! j! st! field_len_0 field_freq_0 field_vowels_0 field_ok_0 s_0 t_0 n_0 i_0 j_0 st_0 i_1 s_1 j_1 field_len_1 field_vowels_1 field_ok_1 i_2 t_1 i_3 )
		)
		( inv-f field_len! field_freq! field_vowels! field_ok! s! t! n! i! j! st! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_len field_freq field_vowels field_ok s t n i j st  )
		( post-f field_len field_freq field_vowels field_ok s t n i j st field_len_0 field_freq_0 field_vowels_0 field_ok_0 s_0 t_0 n_0 i_0 j_0 st_0 i_1 s_1 j_1 field_len_1 field_vowels_1 field_ok_1 i_2 t_1 i_3 )
	)
))