(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const field_data ( Array Int Int ) )
( declare-const field_data! ( Array Int Int ) )
( declare-const field_left ( Array Int Int ) )
( declare-const field_left! ( Array Int Int ) )
( declare-const field_right ( Array Int Int ) )
( declare-const field_right! ( Array Int Int ) )
( declare-const root Int )
( declare-const root! Int )
( declare-const stack ( Array Int Int ) )
( declare-const stack! ( Array Int Int ) )
( declare-const top Int )
( declare-const top! Int )
( declare-const count Int )
( declare-const count! Int )
( declare-const node Int )
( declare-const node! Int )

( declare-const field_data_0 ( Array Int Int ) )
( declare-const field_left_0 ( Array Int Int ) )
( declare-const field_right_0 ( Array Int Int ) )
( declare-const root_0 Int )
( declare-const stack_0 ( Array Int Int ) )
( declare-const top_0 Int )
( declare-const count_0 Int )
( declare-const node_0 Int )
( declare-const top_1 Int )
( declare-const count_1 Int )
( declare-const top_2 Int )
( declare-const stack_1 ( Array Int Int ) )

( define-fun inv-f( ( field_data ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( root Int )( stack ( Array Int Int ) )( top Int )( count Int )( node Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( field_data ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( root Int )( stack ( Array Int Int ) )( top Int )( count Int )( node Int )( field_data_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( root_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( count_0 Int )( node_0 Int )( top_1 Int )( count_1 Int )( top_2 Int )( stack_1 ( Array Int Int ) ) ) Bool
	( and
		( not ( = root_0 0 ) )
		( = top_1 ( - 1 ) )
		( = count_1 0 )
		( = top_2 ( + top_1 1 ) )
		( = stack_1 ( store stack_0 top_2 root_0 ) )
		( >= count_1 1 )
		( = field_data field_data_0 )
		( = field_left field_left_0 )
		( = field_right field_right_0 )
		( = root root_0 )
		( = stack stack_1 )
		( = top top_2 )
		( = count count_1 )
		( = node node_0 )
	)
)

( define-fun trans-f ( ( field_data ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( root Int )( stack ( Array Int Int ) )( top Int )( count Int )( node Int )( field_data! ( Array Int Int ) )( field_left! ( Array Int Int ) )( field_right! ( Array Int Int ) )( root! Int )( stack! ( Array Int Int ) )( top! Int )( count! Int )( node! Int )( field_data_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( root_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( count_0 Int )( node_0 Int )( top_1 Int )( count_1 Int )( top_2 Int )( stack_1 ( Array Int Int ) ) ) Bool
	( or
		( and
			( = field_data! field_data )
			( = field_left! field_left )
			( = field_right! field_right )
			( = root! root )
			( = stack! stack )
			( = top! top )
			( = count! count )
			( = node! node )
		)
		( and
			( >= top 0 )
			( not ( = ( select field_right node ) 0 ) )
			( = top! ( - top 1 ) )
			( = count! ( + count 1 ) )
			( = top! ( + top 1 ) )
			( = stack! ( store stack top ( select field_left node ) ) )
			( = top! ( + top 1 ) )
			( = stack! ( store stack top ( select field_right node ) ) )
			( = field_data! field_data )
			( = field_left! field_left )
			( = field_right! field_right )
			( = root! root )
			( = node! node )
		)
		( and
			( >= top 0 )
			( not ( not ( = ( select field_right node ) 0 ) ) )
			( = field_data! field_data )
			( = field_left! field_left )
			( = field_right! field_right )
			( = root! root )
			( = stack! stack )
			( = top! top )
			( = count! count )
			( = node! node )
		)
	)
)

( define-fun post-f ( ( field_data ( Array Int Int ) )( field_left ( Array Int Int ) )( field_right ( Array Int Int ) )( root Int )( stack ( Array Int Int ) )( top Int )( count Int )( node Int )( field_data_0 ( Array Int Int ) )( field_left_0 ( Array Int Int ) )( field_right_0 ( Array Int Int ) )( root_0 Int )( stack_0 ( Array Int Int ) )( top_0 Int )( count_0 Int )( node_0 Int )( top_1 Int )( count_1 Int )( top_2 Int )( stack_1 ( Array Int Int ) ) ) Bool
	( or
		( not
			( and
				( = field_data field_data )
				( = field_left field_left )
				( = field_right field_right )
				( = root root )
				( = stack stack )
				( = top top )
				( = count count )
				( = node node )
			)
		)
		( not
			( and
				( not ( >= top 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f field_data field_left field_right root stack top count node field_data_0 field_left_0 field_right_0 root_0 stack_0 top_0 count_0 node_0 top_1 count_1 top_2 stack_1  )
		( inv-f field_data field_left field_right root stack top count node )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f field_data field_left field_right root stack top count node )
			( trans-f field_data field_left field_right root stack top count node field_data! field_left! field_right! root! stack! top! count! node! field_data_0 field_left_0 field_right_0 root_0 stack_0 top_0 count_0 node_0 top_1 count_1 top_2 stack_1 )
		)
		( inv-f field_data! field_left! field_right! root! stack! top! count! node! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f field_data field_left field_right root stack top count node  )
		( post-f field_data field_left field_right root stack top count node field_data_0 field_left_0 field_right_0 root_0 stack_0 top_0 count_0 node_0 top_1 count_1 top_2 stack_1 )
	)
))