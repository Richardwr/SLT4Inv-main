(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const X Real )
( declare-const X! Real )
( declare-const Y Real )
( declare-const Y! Real )
( declare-const S Real )
( declare-const S! Real )
( declare-const R Real )
( declare-const R! Real )
( declare-const D Real )
( declare-const D! Real )
( declare-const i Int )
( declare-const i! Int )

( declare-const X_0 Real )
( declare-const Y_0 Real )
( declare-const S_0 Real )
( declare-const R_0 Real )
( declare-const D_0 Real )
( declare-const i_0 Int )
( declare-const Y_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( X Real )( Y Real )( S Real )( R Real )( D Real )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( X Real )( Y Real )( S Real )( R Real )( D Real )( i Int )( X_0 Real )( Y_0 Real )( S_0 Real )( R_0 Real )( D_0 Real )( i_0 Int )( Y_1 Real )( i_1 Int ) ) Bool
	( and
		( = Y_1 0 )
		( and ( >= X_0 ( - 128.0 ) ) ( <= X_0 128.0 ) )
		( and ( >= D_0 0.0 ) ( <= D_0 16.0 ) )
		( = i_1 0 )
		( = X X_0 )
		( = Y Y_1 )
		( = S S_0 )
		( = R R_0 )
		( = D D_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( X Real )( Y Real )( S Real )( R Real )( D Real )( i Int )( X! Real )( Y! Real )( S! Real )( R! Real )( D! Real )( i! Int )( X_0 Real )( Y_0 Real )( S_0 Real )( R_0 Real )( D_0 Real )( i_0 Int )( Y_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = X! X )
			( = Y! Y )
			( = S! S )
			( = R! R )
			( = D! D )
			( = i! i )
		)
		( and
			( < i 100000 )
			( >= R D )
			( = S! Y )
			( = Y! X )
			( = R! ( - X S ) )
			( = Y! ( - S D ) )
			( = Y! ( + S D ) )
			( = i! ( + i 1 ) )
			( = X! X )
			( = D! D )
		)
		( and
			( < i 100000 )
			( not ( >= R D ) )
			( = X! X )
			( = Y! Y )
			( = S! S )
			( = R! R )
			( = D! D )
			( = i! i )
		)
	)
)

( define-fun post-f ( ( X Real )( Y Real )( S Real )( R Real )( D Real )( i Int )( X_0 Real )( Y_0 Real )( S_0 Real )( R_0 Real )( D_0 Real )( i_0 Int )( Y_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = X X )
				( = Y Y )
				( = S S )
				( = R R )
				( = D D )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i 100000 ) )
				( not ( and ( >= Y ( - 129.0 ) ) ( <= Y 129.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f X Y S R D i X_0 Y_0 S_0 R_0 D_0 i_0 Y_1 i_1  )
		( inv-f X Y S R D i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f X Y S R D i )
			( trans-f X Y S R D i X! Y! S! R! D! i! X_0 Y_0 S_0 R_0 D_0 i_0 Y_1 i_1 )
		)
		( inv-f X! Y! S! R! D! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f X Y S R D i  )
		( post-f X Y S R D i X_0 Y_0 S_0 R_0 D_0 i_0 Y_1 i_1 )
	)
))