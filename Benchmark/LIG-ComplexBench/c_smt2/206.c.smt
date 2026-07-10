(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_x ( Array Int Int ) )
( declare-const field_x! ( Array Int Int ) )
( declare-const field_y ( Array Int Int ) )
( declare-const field_y! ( Array Int Int ) )
( declare-const path ( Array Int Int ) )
( declare-const path! ( Array Int Int ) )
( declare-const visited ( Array Int Int ) )
( declare-const visited! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const m Int )
( declare-const m! Int )
( declare-const steps Int )
( declare-const steps! Int )
( declare-const i Int )
( declare-const i! Int )
( declare-const x Int )
( declare-const x! Int )
( declare-const y Int )
( declare-const y! Int )
( declare-const ok Int )
( declare-const ok! Int )

( declare-const field_x_0 ( Array Int Int ) )
( declare-const field_y_0 ( Array Int Int ) )
( declare-const path_0 ( Array Int Int ) )
( declare-const visited_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const m_0 Int )
( declare-const steps_0 Int )
( declare-const i_0 Int )
( declare-const x_0 Int )
( declare-const y_0 Int )
( declare-const x_1 Int )
( declare-const y_1 Int )
( declare-const i_1 Int )
( declare-const i_2 Int )
( declare-const ok_0 Int )
( declare-const i_3 Int )

( define-fun inv-f( ( field_x ( Array Int Int ) )( field_y ( Array Int Int ) )( path ( Array Int Int ) )( visited ( Array Int Int ) )( n Int )( m Int )( steps Int )( i Int )( x Int )( y Int )( ok Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_x ( Array Int Int ) )( field_y ( Array Int Int ) )( path ( Array Int Int ) )( visited ( Array Int Int ) )( n Int )( m Int )( steps Int )( i Int )( x Int )( y Int )( field_x_0 ( Array Int Int ) )( field_y_0 ( Array Int Int ) )( path_0 ( Array Int Int ) )( visited_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( steps_0 Int )( i_0 Int )( x_0 Int )( y_0 Int )( x_1 Int )( y_1 Int )( i_1 Int )( i_2 Int )( ok_0 Int )( i_3 Int ) ) Bool
	( and
		( > n_0 0 )
		( <= n_0 100 )
		( > m_0 0 )
		( <= m_0 100 )
		( >= steps_0 0 )
		( <= steps_0 ( * n_0 m_0 ) )
		( = x_1 0 )
		( = y_1 0 )
		( = i_1 0 )
		( = i_2 0 )
		( = ok_0 1 )
		( = i_3 0 )
		( = field_x field_x_0 )
		( = field_y field_y_0 )
		( = path path_0 )
		( = visited visited_0 )
		( = n n_0 )
		( = m m_0 )
		( = steps steps_0 )
		( = i i_3 )
		( = x x_1 )
		( = y y_1 )
	)
)

( define-fun trans-f ( ( field_x ( Array Int Int ) )( field_y ( Array Int Int ) )( path ( Array Int Int ) )( visited ( Array Int Int ) )( n Int )( m Int )( steps Int )( i Int )( x Int )( y Int )( ok Int )( field_x! ( Array Int Int ) )( field_y! ( Array Int Int ) )( path! ( Array Int Int ) )( visited! ( Array Int Int ) )( n! Int )( m! Int )( steps! Int )( i! Int )( x! Int )( y! Int )( ok! Int )( field_x_0 ( Array Int Int ) )( field_y_0 ( Array Int Int ) )( path_0 ( Array Int Int ) )( visited_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( steps_0 Int )( i_0 Int )( x_0 Int )( y_0 Int )( x_1 Int )( y_1 Int )( i_1 Int )( i_2 Int )( ok_0 Int )( i_3 Int ) ) Bool
	( or
		( and
			( = field_x! field_x )
			( = field_y! field_y )
			( = path! path )
			( = visited! visited )
			( = n! n )
			( = m! m )
			( = steps! steps )
			( = i! i )
			( = x! x )
			( = y! y )
			( = ok! ok )
		)
		( and
			( < i steps )
			true
			( = None! ( store None y 0 ) )
			( = y! ( + y 1 ) )
			( = x! ( + x 1 ) )
			( = field_x! ( store field_x ( select path i ) ( div i m ) ) )
			( = field_y! ( store field_y ( select path i ) ( mod i m ) ) )
			( = i! ( + i 1 ) )
			( = None! ( store None ( select field_y ( select path i ) ) 1 ) )
			( = ok! 0 )
			( = i! ( + i 1 ) )
			( = i! ( + i 1 ) )
			( = path! path )
			( = visited! visited )
			( = n! n )
			( = m! m )
			( = steps! steps )
		)
		( and
			( < i steps )
			( not true )
			( = field_x! field_x )
			( = field_y! field_y )
			( = path! path )
			( = visited! visited )
			( = n! n )
			( = m! m )
			( = steps! steps )
			( = i! i )
			( = x! x )
			( = y! y )
			( = ok! ok )
		)
	)
)

( define-fun post-f ( ( field_x ( Array Int Int ) )( field_y ( Array Int Int ) )( path ( Array Int Int ) )( visited ( Array Int Int ) )( n Int )( m Int )( steps Int )( i Int )( x Int )( y Int )( ok Int )( field_x_0 ( Array Int Int ) )( field_y_0 ( Array Int Int ) )( path_0 ( Array Int Int ) )( visited_0 ( Array Int Int ) )( n_0 Int )( m_0 Int )( steps_0 Int )( i_0 Int )( x_0 Int )( y_0 Int )( x_1 Int )( y_1 Int )( i_1 Int )( i_2 Int )( ok_0 Int )( i_3 Int ) ) Bool
	( or
		( not
			( and
				( = field_x field_x )
				( = field_y field_y )
				( = path path )
				( = visited visited )
				( = n n )
				( = m m )
				( = steps steps )
				( = i i )
				( = x x )
				( = y y )
				( = ok ok )
			)
		)
		( not
			( and
				( not ( < i steps ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_x field_y path visited n m steps i x y ok field_x_0 field_y_0 path_0 visited_0 n_0 m_0 steps_0 i_0 x_0 y_0 x_1 y_1 i_1 i_2 ok_0 i_3  )
		( inv-f field_x field_y path visited n m steps i x y ok )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_x field_y path visited n m steps i x y ok )
			( trans-f field_x field_y path visited n m steps i x y ok field_x! field_y! path! visited! n! m! steps! i! x! y! ok! field_x_0 field_y_0 path_0 visited_0 n_0 m_0 steps_0 i_0 x_0 y_0 x_1 y_1 i_1 i_2 ok_0 i_3 )
		)
		( inv-f field_x! field_y! path! visited! n! m! steps! i! x! y! ok! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_x field_y path visited n m steps i x y ok  )
		( post-f field_x field_y path visited n m steps i x y ok field_x_0 field_y_0 path_0 visited_0 n_0 m_0 steps_0 i_0 x_0 y_0 x_1 y_1 i_1 i_2 ok_0 i_3 )
	)
))