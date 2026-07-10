import json

def program_info_conbine(AST: str, CFG: str, IR: str, LOOPTREE: str):
    program_info = f"""
        ## AST ##
        {AST}

        ## CFG ##
        {CFG}

        ## IR ##
        {IR}

        ## LOOPTREE ##
        {LOOPTREE}
    """

    return program_info

def program_info_conbine_without_ast( CFG: str, IR: str, LOOPTREE: str):
    program_info = f"""
        ## CFG ##
        {CFG}

        ## IR ##
        {IR}

        ## LOOPTREE ##
        {LOOPTREE}
    """

    return program_info

def program_info_conbine_without_cfg( AST: str, IR: str, LOOPTREE: str):
    program_info = f"""
        ## AST ##
        {AST}

        ## IR ##
        {IR}

        ## LOOPTREE ##
        {LOOPTREE}
    """

    return program_info

def program_info_conbine_without_ir( CFG: str, AST: str, LOOPTREE: str):
    program_info = f"""
        ## CFG ##
        {CFG}
        
        ## AST ##
        {AST}

        ## LOOPTREE ##
        {LOOPTREE}
    """

    return program_info

def program_info_conbine_without_lt( CFG: str, AST: str, LOOPTREE: str):
    program_info = f"""
        ## CFG ##
        {CFG}
        
        ## AST ##
        {AST}

        ## IR ##
        {IR}

    """

    return program_info