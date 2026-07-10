(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const tick Real )
( declare-const tick! Real )
( declare-const time Real )
( declare-const time! Real )
( declare-const i Int )
( declare-const i! Int )

( declare-const tick_0 Real )
( declare-const time_0 Real )
( declare-const i_0 Int )
( declare-const tick_1 Real )
( declare-const time_1 Real )
( declare-const i_1 Int )

( define-fun inv-f( ( tick Real )( time Real )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( tick Real )( time Real )( i Int )( tick_0 Real )( time_0 Real )( i_0 Int )( tick_1 Real )( time_1 Real )( i_1 Int ) ) Bool
	( and
		( = tick_1 ( / 1.0 10.0 ) )
		( = time_1 0.0 )
		( = i_1 0 )
		( = tick tick_1 )
		( = time time_1 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( tick Real )( time Real )( i Int )( tick! Real )( time! Real )( i! Int )( tick_0 Real )( time_0 Real )( i_0 Int )( tick_1 Real )( time_1 Real )( i_1 Int ) ) Bool
	( or
		( and
			( = tick! tick )
			( = time! time )
			( = i! i )
		)
		( and
			( < i 10 )
			( = i! ( + i 1 ) )
			( = tick! tick )
			( = time! time )
		)
	)
)

( define-fun post-f ( ( tick Real )( time Real )( i Int )( tick_0 Real )( time_0 Real )( i_0 Int )( tick_1 Real )( time_1 Real )( i_1 Int ) ) Bool
	( or
		( not
			( and
				( = tick tick )
				( = time time )
				( = i i )
			)
		)
		( not
			( and
				( not ( < i 10 ) )
				( not ( not ( = time 1.0 ) ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f tick time i tick_0 time_0 i_0 tick_1 time_1 i_1  )
		( inv-f tick time i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f tick time i )
			( trans-f tick time i tick! time! i! tick_0 time_0 i_0 tick_1 time_1 i_1 )
		)
		( inv-f tick! time! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f tick time i  )
		( post-f tick time i tick_0 time_0 i_0 tick_1 time_1 i_1 )
	)
))