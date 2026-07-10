(set-logic ALL)

( declare-const NULL Int )
( assert ( = NULL 0 ) )

( declare-const stack1 ( Array Int Int ) )
( declare-const stack1! ( Array Int Int ) )
( declare-const stack2 ( Array Int Int ) )
( declare-const stack2! ( Array Int Int ) )
( declare-const n Int )
( declare-const n! Int )
( declare-const top1 Int )
( declare-const top1! Int )
( declare-const top2 Int )
( declare-const top2! Int )
( declare-const value Int )
( declare-const value! Int )
( declare-const i Int )
( declare-const i! Int )

( declare-const stack1_0 ( Array Int Int ) )
( declare-const stack2_0 ( Array Int Int ) )
( declare-const n_0 Int )
( declare-const top1_0 Int )
( declare-const top2_0 Int )
( declare-const value_0 Int )
( declare-const i_0 Int )
( declare-const i_1 Int )
( declare-const top1_1 Int )
( declare-const top2_1 Int )

( define-fun inv-f( ( stack1 ( Array Int Int ) )( stack2 ( Array Int Int ) )( n Int )( top1 Int )( top2 Int )( value Int )( i Int ) ) Bool
SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
)

( define-fun pre-f ( ( stack1 ( Array Int Int ) )( stack2 ( Array Int Int ) )( n Int )( top1 Int )( top2 Int )( value Int )( i Int )( stack1_0 ( Array Int Int ) )( stack2_0 ( Array Int Int ) )( n_0 Int )( top1_0 Int )( top2_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top1_1 Int )( top2_1 Int ) ) Bool
	( and
		( >= n_0 0 )
		( <= n_0 1000 )
		( = i_1 0 )
		( = top1_1 n_0 )
		( = top2_1 0 )
		( = stack1 stack1_0 )
		( = stack2 stack2_0 )
		( = n n_0 )
		( = top1 top1_1 )
		( = top2 top2_1 )
		( = value value_0 )
		( = i i_1 )
	)
)

( define-fun trans-f ( ( stack1 ( Array Int Int ) )( stack2 ( Array Int Int ) )( n Int )( top1 Int )( top2 Int )( value Int )( i Int )( stack1! ( Array Int Int ) )( stack2! ( Array Int Int ) )( n! Int )( top1! Int )( top2! Int )( value! Int )( i! Int )( stack1_0 ( Array Int Int ) )( stack2_0 ( Array Int Int ) )( n_0 Int )( top1_0 Int )( top2_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top1_1 Int )( top2_1 Int ) ) Bool
	( or
		( and
			( = stack1! stack1 )
			( = stack2! stack2 )
			( = n! n )
			( = top1! top1 )
			( = top2! top2 )
			( = value! value )
			( = i! i )
		)
		( and
			( > top1 0 )
			( = stack1! ( store stack1 i i ) )
			( = i! ( + i 1 ) )
			( = top1! ( - top1 1 ) )
			( = value! ( select stack1 top1 ) )
			( = stack2! ( store stack2 top2 value ) )
			( = top2! ( + top2 1 ) )
			( = n! n )
		)
	)
)

( define-fun post-f ( ( stack1 ( Array Int Int ) )( stack2 ( Array Int Int ) )( n Int )( top1 Int )( top2 Int )( value Int )( i Int )( stack1_0 ( Array Int Int ) )( stack2_0 ( Array Int Int ) )( n_0 Int )( top1_0 Int )( top2_0 Int )( value_0 Int )( i_0 Int )( i_1 Int )( top1_1 Int )( top2_1 Int ) ) Bool
	( or
		( not
			( and
				( = stack1 stack1 )
				( = stack2 stack2 )
				( = n n )
				( = top1 top1 )
				( = top2 top2 )
				( = value value )
				( = i i )
			)
		)
		( not
			( and
				( not ( > top1 0 ) )
			)
		)
	)
)

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( pre-f stack1 stack2 n top1 top2 value i stack1_0 stack2_0 n_0 top1_0 top2_0 value_0 i_0 i_1 top1_1 top2_1  )
		( inv-f stack1 stack2 n top1 top2 value i )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( and
			( inv-f stack1 stack2 n top1 top2 value i )
			( trans-f stack1 stack2 n top1 top2 value i stack1! stack2! n! top1! top2! value! i! stack1_0 stack2_0 n_0 top1_0 top2_0 value_0 i_0 i_1 top1_1 top2_1 )
		)
		( inv-f stack1! stack2! n! top1! top2! value! i! )
	)
))

SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
( assert ( not
	( =>
		( inv-f stack1 stack2 n top1 top2 value i  )
		( post-f stack1 stack2 n top1 top2 value i stack1_0 stack2_0 n_0 top1_0 top2_0 value_0 i_0 i_1 top1_1 top2_1 )
	)
))