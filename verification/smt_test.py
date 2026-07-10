from z3 import *
from chat_with_llm.convert_new import convert_c_assert_to_smtlib2
from z3.z3types import Z3Exception

FAILURE_TYPES = ("INIT_FAILURE", "INDUCTIVE_FAILURE", "POST_FAILURE")

def verify_invariant(smtlib_filepath: str, inv_definition: str):
    """
    验证给定不变量是否满足三条性质：
    1. pre => inv
    2. inv ∧ trans => inv'
    3. inv => post

    :param smtlib_filepath: 含有 SPLIT 占位符的 SMT-LIB2 骨架文件路径
    :param inv_definition: 具体的 inv-f 定义语句（完整 assert）
    :return: (counterexample, istrue, failure_type)
    """
    unable_analysis = []
    with open(smtlib_filepath, 'r', encoding='utf-8') as f:
        smtlib2_data = f.read()
        f.close()

    smt_list = smtlib2_data.split("SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop")
    candidate_invariant = inv_definition[7:-1]

    # Step 1: 构造并解析三个验证子句
    assertion_list = []
    for i in range(3):
        assertion = smt_list[0] + candidate_invariant + smt_list[1] + smt_list[i + 2]
        try:
            parse_result = parse_smt2_string(assertion)
            assertion_list.append((i + 1, FAILURE_TYPES[i], parse_result))
        except Z3Exception as e:
            print("[错误] 无法解析SMT字符串:", e)

    # Step 2: 分别验证三个子句
    error_num = 0
    ce = None
    print("******************** {} 开始验证 ********************".format(smtlib_filepath.split("\\")[-1]))
    for clause_number, failure_type, clause in assertion_list:
        s = Solver()
        s.set("timeout", 5000)
        s.add(clause)
        result = s.check()
        print(f"\nVerification clause #{clause_number} result: {result}")
        if result == unsat:
            print("[OK] 子句成立 (UNSAT)")
            continue
        elif result == sat:
            print("[FAIL] 子句不成立，存在反例")
            ce = str(s.model())
            print(ce)
            return ce, False, failure_type
        else:
            print("[WARN] Z3 返回 unknown")
            continue

    if error_num == 0 and ce is None:
        return None, True, None
    else:
        return ce, False, None


def verify_clause(smtlib_filepath: str, inv_definition: str):
    """
    验证给定不变量是否满足三条性质：
    1. pre => inv
    2. inv ∧ trans => inv'
    3. inv => post

    :param smtlib_filepath: 含有 SPLIT 占位符的 SMT-LIB2 骨架文件路径
    :param inv_definition: 具体的 inv-f 定义语句（完整 assert）
    :return: (counterexample, istrue, verify_results)
    """
    unable_analysis = []
    with open(smtlib_filepath, 'r', encoding='utf-8') as f:
        smtlib2_data = f.read()
        f.close()

    smt_list = smtlib2_data.split("SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop")
    candidate_invariant = inv_definition[7:-1]

    assertion_list = []
    for i in range(3):
        assertion = smt_list[0] + candidate_invariant + smt_list[1] + smt_list[i + 2]
        try:
            parse_result = parse_smt2_string(assertion)
            assertion_list.append(parse_result)
        except Z3Exception as e:
            print("[错误] 无法解析SMT字符串:", candidate_invariant, e)

    # 分别验证三个子句
    error_num = 0
    ce = None
    print("******************** {} 开始验证 ********************".format(smtlib_filepath.split("\\")[-1]))
    verify_results = []
    for i, clause in enumerate(assertion_list):
        s = Solver()
        s.set("timeout", 5000)
        s.add(clause)
        result = s.check()
        verify_results.append(result)
        print(f"\n验证子句 #{i + 1} 结果: {result}")
        if result == unsat:
            print("[OK] 子句成立 (UNSAT)")
            continue
        elif result == sat:
            print("[FAIL] 子句不成立，存在反例")
            print(s.model())
            ce = str(s.model())
            error_num += 1
        else:
            print("[WARN] Z3 返回 unknown")
            continue

    if error_num == 0 and ce is None:
        istrue = "True"
        return ce, istrue, verify_results
    elif error_num == 2:
        istrue = "Absolute_False"
        return ce, istrue, verify_results
    elif error_num == 1:
        istrue = "False"
        return ce, istrue, verify_results


if __name__ == "__main__":
    # 1. SMT骨架字符串，保留占位符
    smt_template = """
    (set-logic LIA)

    ( declare-const i Int )
    ( declare-const i! Int )
    ( declare-const x Int )
    ( declare-const x! Int )
    ( declare-const y Int )
    ( declare-const y! Int )

    ( declare-const i_0 Int )
    ( declare-const x_0 Int )
    ( declare-const y_0 Int )
    ( declare-const i_1 Int )
    ( declare-const i_2 Int )
    ( declare-const i_3 Int )

    ( define-fun inv-f( ( i Int )( x Int )( y Int ) ) Bool
    SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
    )

    ( define-fun pre-f ( ( i Int )( x Int )( y Int )( i_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
        ( and
            ( = i i_1 )
            ( = i_1 0 )
            ( = x x_0 )
            ( = y y_0 )
            ( >= x_0 0 )
            ( >= y_0 0 )
            ( >= x_0 y_0 )
        )
    )

    ( define-fun trans-f ( ( i Int )( x Int )( y Int )( i! Int )( x! Int )( y! Int )( i_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
        ( or
            ( and
                ( = i_2 i )
                ( = i_2 i! )
                ( = x x! )
                ( = y y! )
            )
            ( and
                ( = i_2 i )
                ( < i_2 y )
                ( = i_3 ( + i_2 1 ) )
                ( = i_3 i! )
                ( = x x_0 )
                ( = x! x_0 )
                ( = y y_0 )
                ( = y! y_0 )
            )
            ( and
                ( = i_2 i )
                ( not ( < i_2 y ) )
                ( = i_2 i! )
                ( = x x_0 )
                ( = x! x_0 )
                ( = y y_0 )
                ( = y! y_0 )
            )
        )
    )

    ( define-fun post-f ( ( i Int )( x Int )( y Int )( i_0 Int )( x_0 Int )( y_0 Int )( i_1 Int )( i_2 Int )( i_3 Int ) ) Bool
        ( or
            ( not
                ( and
                    ( = i i_2 )
                    ( = x x_0 )
                    ( = y y_0 )
                )
            )
            ( not
                ( and
                    ( >= i_2 x_0 )
                    ( > 0 i_2 )
                    ( not ( >= i_2 y_0 ) )
                )
            )
        )
    )

    SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
    ( assert ( not
        ( =>
            ( pre-f i x y i_0 x_0 y_0 i_1 i_2 i_3  )
            ( inv-f i x y )
        )
    ))

    SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
    ( assert ( not
        ( =>
            ( and
                ( inv-f i x y )
                ( trans-f i x y i! x! y! i_0 x_0 y_0 i_1 i_2 i_3 )
            )
            ( inv-f i! x! y! )
        )
    ))

    SPLIT_HERE_asdfghjklzxcvbnmqwertyuiop
    ( assert ( not
        ( =>
            ( inv-f i x y  )
            ( post-f i x y i_0 x_0 y_0 i_1 i_2 i_3 )
        )
    ))
    """

    # 2. 插入候选不变式（可替换）
    # smt_path = r"D:\博士阶段学习\实验室\博士论文\研究点1试验\LLM4Inv\Benchmarks\Linear\c_smt2\181.c.smt"
    smt_path = r"D:\博士阶段学习\实验室\博士论文\研究点1试验\LLM4Inv\test\test_dataset\c_smt2\40.c.smt"
    candidate_inv = "assert( k == i * m + j && 0 <= j && j <= m && 0 <= i && i <= n && m >= 10 && n >= 10)"

    smt_invariant = convert_c_assert_to_smtlib2(candidate_inv)
    print(smt_invariant)
    counterexample, istrue, failure_type = verify_invariant(smt_path, smt_invariant)
    print("最终的验证结果为：{}".format(istrue))
