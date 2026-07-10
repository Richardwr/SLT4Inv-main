(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_index ( Array Int Int ) )
( declare-const field_index! ( Array Int Int ) )
( declare-const field_value ( Array Int Int ) )
( declare-const field_value! ( Array Int Int ) )
( declare-const entries ( Array Int Int ) )
( declare-const entries! ( Array Int Int ) )
( declare-const dense ( Array Int Int ) )
( declare-const dense! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const dot Int )
( declare-const dot! Int )
( declare-const index_ok Int )
( declare-const index_ok! Int )

( declare-const field_index_0 ( Array Int Int ) )
( declare-const field_value_0 ( Array Int Int ) )
( declare-const entries_0 ( Array Int Int ) )
( declare-const dense_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const i_0 Int )
( declare-const dot_0 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const dot_1 Int )
( declare-const index_ok_0 Int )

( define-fun inv-f( ( field_index ( Array Int Int ) )( field_value ( Array Int Int ) )( entries ( Array Int Int ) )( dense ( Array Int Int ) )( n Int )( i Int )( dot Int )( index_ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_index ( Array Int Int ) )( field_value ( Array Int Int ) )( entries ( Array Int Int ) )( dense ( Array Int Int ) )( n Int )( i Int )( dot Int )( field_index_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( entries_0 ( Array Int Int ) )( dense_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( dot_0 Int )( i_1 Int )( i_2 Int )( dot_1 Int )( index_ok_0 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = i_2 0 )
		( = dot_1 0 )
		( = index_ok_0 1 )
		( = field_index field_index_0 )
		( = field_value field_value_0 )
		( = entries entries_0 )
		( = dense dense_0 )
		( = n n_0 )
		( = i i_2 )
		( = dot dot_1 )
	)
)

( define-fun trans-f ( ( field_index ( Array Int Int ) )( field_value ( Array Int Int ) )( entries ( Array Int Int ) )( dense ( Array Int Int ) )( n Int )( i Int )( dot Int )( index_ok Int )( field_index! ( Array Int Int ) )( field_value! ( Array Int Int ) )( entries! ( Array Int Int ) )( dense! ( Array Int Int ) )( n! Int )( i! Int )( dot! Int )( index_ok! Int )( field_index_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( entries_0 ( Array Int Int ) )( dense_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( dot_0 Int )( i_1 Int )( i_2 Int )( dot_1 Int )( index_ok_0 Int ) ) Bool
	( or
		( and
			( = field_index! field_index )
			( = field_value! field_value )
			( = entries! entries )
			( = dense! dense )
			( = n! n )
			( = i! i )
			( = dot! dot )
			( = index_ok! index_ok )
		)
		( and
			( < i n )
			( or ( < ( select field_index ( select entries i ) ) 0 ) ( >= ( select field_index ( select entries i ) ) n ) )
			( = field_index! ( store field_index ( select entries i ) i ) )
			( = field_value! ( store field_value ( select entries i ) 1 ) )
			( = dense! ( store dense i 1 ) )
			( = i! ( + i 1 ) )
			( = index_ok! 0 )
			( = dot! ( + dot true ) )
			( = i! ( + i 1 ) )
			( = entries! entries )
			( = n! n )
		)
		( and
			( < i n )
			( not ( or ( < ( select field_index ( select entries i ) ) 0 ) ( >= ( select field_index ( select entries i ) ) n ) ) )
			( = field_index! field_index )
			( = field_value! field_value )
			( = entries! entries )
			( = dense! dense )
			( = n! n )
			( = i! i )
			( = dot! dot )
			( = index_ok! index_ok )
		)
	)
)

( define-fun post-f ( ( field_index ( Array Int Int ) )( field_value ( Array Int Int ) )( entries ( Array Int Int ) )( dense ( Array Int Int ) )( n Int )( i Int )( dot Int )( index_ok Int )( field_index_0 ( Array Int Int ) )( field_value_0 ( Array Int Int ) )( entries_0 ( Array Int Int ) )( dense_0 ( Array Int Int ) )( n_0 Int )( i_0 Int )( dot_0 Int )( i_1 Int )( i_2 Int )( dot_1 Int )( index_ok_0 Int ) ) Bool
	( or
		( not
			( and
				( = field_index field_index )
				( = field_value field_value )
				( = entries entries )
				( = dense dense )
				( = n n )
				( = i i )
				( = dot dot )
				( = index_ok index_ok )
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
		( pre-f field_index field_value entries dense n i dot index_ok field_index_0 field_value_0 entries_0 dense_0 n_0 i_0 dot_0 i_1 i_2 dot_1 index_ok_0  )
		( inv-f field_index field_value entries dense n i dot index_ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_index field_value entries dense n i dot index_ok )
			( trans-f field_index field_value entries dense n i dot index_ok field_index! field_value! entries! dense! n! i! dot! index_ok! field_index_0 field_value_0 entries_0 dense_0 n_0 i_0 dot_0 i_1 i_2 dot_1 index_ok_0 )
		)
		( inv-f field_index! field_value! entries! dense! n! i! dot! index_ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_index field_value entries dense n i dot index_ok  )
		( post-f field_index field_value entries dense n i dot index_ok field_index_0 field_value_0 entries_0 dense_0 n_0 i_0 dot_0 i_1 i_2 dot_1 index_ok_0 )
	)
))