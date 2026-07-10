(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const i Int )
( declare-const i! Int )
( declare-const x Real )
( declare-const x! Real )
( declare-const buf Real )
( declare-const buf! Real )
( declare-const tmp Real )
( declare-const tmp! Real )

( declare-const i_0 Int )
( declare-const x_0 Real )
( declare-const buf_0 Real )
( declare-const tmp_0 Real )
( declare-const x_1 Real )
( declare-const buf_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( i Int )( x Real )( buf Real )( tmp Real ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( i Int )( x Real )( buf Real )( tmp Real )( i_0 Int )( x_0 Real )( buf_0 Real )( tmp_0 Real )( x_1 Real )( buf_1 Real )( i_1 Int ) ) Bool
	( and
		( = x_1 0 )
		( = buf_1 0 )
		( = i_1 0 )
		( = i i_1 )
		( = x x_1 )
		( = buf buf_1 )
		( = tmp tmp_0 )
	)
)

( define-fun trans-f ( ( i Int )( x Real )( buf Real )( tmp Real )( i! Int )( x! Real )( buf! Real )( tmp! Real )( i_0 Int )( x_0 Real )( buf_0 Real )( tmp_0 Real )( x_1 Real )( buf_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = i! i )
			( = x! x )
			( = buf! buf )
			( = tmp! tmp )
		)
		( and
			( < i 3000000 )
			true
			( = buf! x )
			( = x! ( / buf (/ 30999999 10000000) ) )
			( = buf! ( * tmp (/ 30999999 10000000) ) )
			( = i! ( + i 1 ) )
			( = tmp! tmp )
		)
		( and
			( < i 3000000 )
			( not true )
			( = i! i )
			( = x! x )
			( = buf! buf )
			( = tmp! tmp )
		)
	)
)

( define-fun post-f ( ( i Int )( x Real )( buf Real )( tmp Real )( i_0 Int )( x_0 Real )( buf_0 Real )( tmp_0 Real )( x_1 Real )( buf_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = i i )
				( = x x )
				( = buf buf )
				( = tmp tmp )
			)
		)
		( not
			( and
				( not ( < i 3000000 ) )
				( not ( and ( >= x ( - 1000.0 ) ) ( <= x 1000.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f i x buf tmp i_0 x_0 buf_0 tmp_0 x_1 buf_1 i_1  )
		( inv-f i x buf tmp )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f i x buf tmp )
			( trans-f i x buf tmp i! x! buf! tmp! i_0 x_0 buf_0 tmp_0 x_1 buf_1 i_1 )
		)
		( inv-f i! x! buf! tmp! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f i x buf tmp  )
		( post-f i x buf tmp i_0 x_0 buf_0 tmp_0 x_1 buf_1 i_1 )
	)
))