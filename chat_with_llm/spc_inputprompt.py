from openai import OpenAI
from chat_with_llm.config import MODEL_API
from zai import ZhipuAiClient
import json

def prompt_gen_base(CODE:str,PROGRAM_INFO:json)->str:
    prompt = f"""
        ### Your Task ###
        I will provide you with a program.
        Your task is to generate a loop invariant for the given program based on the control flow graph CFG obtained from program parsing, 
        program related information IR, and loop tree looptree.
        
        ### Notes ###
        1.Each candidate invariant should meet the requirements of initialization, inductive preservation, and property proof as much as possible.
        2.Prioritize generating invariant expressions that can accurately describe program state relationships, such as:
            (1)Loop variable range;
            (2)The equation relationship between variables;
            (3)The relationship between cumulative variables and the number of loops;
            (4)Monotonic relationship;
            (5)The properties of the processed elements in the array;
            (6)The counting relationship between the outer and inner layers in nested loops.
            (7)For array access, use a form similar to a [t] to express the properties of array elements
        3. Limit operators in the clauses to "==", "!=", "<", ">", "<=", ">=",especially，for the "for" loop program of an array, the generated loop invariant format is as follows: 
        assert (\\forall int *; (LOOP CONDITION)==>INVARIANT)
        4. The CONNECT_OP between the clause is "&&" or "||"
        5. There is no annotation as "//..." or "/n" in the answer
        
        ### Program ###
        {CODE}
        
        ## RESPONSE FORMAT ##                                                                                                 
                                                                                                                          
        Your Response MUST be in the following JSON format,Using CONNECT_OP Represents connection symbol:                                                                                                                                                                                          
        ```                                                                                                              
            "invariant": assert(<clause_1> CONNECT_OP <clause_2>...)     # Your generate loop invariants
        ```
        
    """
    return prompt
def prompt_gen_SLT(CODE:str,PROGRAM_INFO:json)->str:
    prompt = f"""
        ### Your Task ###
        I will provide you with a program.
        Your task is to generate a loop invariant for the given program based on the control flow graph CFG obtained from program parsing, 
        program related information IR, and loop tree looptree.
        
        ### Notes ###
        1.Each candidate invariant should meet the requirements of initialization, inductive preservation, and property proof as much as possible.
        2.Prioritize generating invariant expressions that can accurately describe program state relationships, such as:
            (1)Loop variable range;
            (2)The equation relationship between variables;
            (3)The relationship between cumulative variables and the number of loops;
            (4)Monotonic relationship;
            (5)The properties of the processed elements in the array;
            (6)The counting relationship between the outer and inner layers in nested loops.
            (7)For array access, use a form similar to a [t] to express the properties of array elements
        3. Limit operators in the clauses to "==", "!=", "<", ">", "<=", ">=",especially，for the "for" loop program of an array, the generated loop invariant format is as follows: 
        assert (\\forall int *; (LOOP CONDITION)==>INVARIANT)
        4. The CONNECT_OP between the clause is "&&" or "||"
        5. There is no annotation as "//..." or "/n" in the answer
        
        ### Program Inforamtion ###
        {PROGRAM_INFO}
        
        ### Program ###
        {CODE}
        
        ## RESPONSE FORMAT ##                                                                                                 
                                                                                                                          
        Your Response MUST be in the following JSON format,Using CONNECT_OP Represents connection symbol:                                                                                                                                                                                          
        ```                                                                                                              
            "invariant": assert(<clause_1> CONNECT_OP <clause_2>...)     # Your generate loop invariants
        ```
        
    """
    return prompt


def prompt_rev(CANDIDATE_INVARIANT:str,CODE:str,FAILURE_TYPE:str,COUNTEREXAMPLE:str)->str:
    prompt = f"""
        ### Your Task ###
        Your task is to diagnose the reason for the failure of candidate invariant verification based on the given program, the current candidate loop invariant, and the counterexample returned by Z3, 
        and generate a corrected candidate loop invariant that meets the three requirements of initialization, loop preservation, and proving the program's posterior properties as much as possible.
        
        ### Failure Type ###
        1.INIT_FAILURE: Initialization condition failure, meaning Pre holds but Inv does not;
        2.INDUCTIVE_FAILURE: Inductive invariant failure, where a state satisfies Inv && Guard, but Inv' does not hold after executing the loop body;
        3.POST_FAILURE: The postcondition fails to hold, meaning that when the loop terminates, the invariant (Inv) and the negation of the guard (¬Guard) are satisfied, but the postcondition (Post) is not;
        
        ### Input Parameter ###
        ## Program ##
        {CODE}
        
        ## Candidate Invariant ##
        {CANDIDATE_INVARIANT}
        
        ## CounterExample ##
        The verification failure type of candidate loop invariant: {FAILURE_TYPE}
        {COUNTEREXAMPLE}
        
        ### Note ###
        
        In the final candidate invariant:
        1.Logic and Usage "&&";
        2.Logic or use "||";
        3.Equal usage==;
        4.Don't wait to use! =；
        5.Do not use natural language descriptions such as "and", "or" deduce "to replace logical expressions;
        6.Do not output=>, ->, and, or, >>, <<；
        7.The CONNECT_OP between the clause is "&&" or "||"
        Ensure that the parentheses match and the expression can be further converted to SMT-LIB2.                                                                                               
        
        ### Response Format ###
        
        Your Response MUST be in the following JSON format,Using CONNECT_OP Represents connection symbol:                                                                                                                                                                                          
        ```                                                                                                              
            "invariant": assert(<clause_1> CONNECT_OP <clause_2>...)     # Your generate loop invariants
        ```
    """
    return prompt

def chat_with_LLM(PROMPT:str,MODEL:str,CONTENT:str)->str:
    client = OpenAI(
        base_url="http://chatapi.littlewheat.com/v1",
        api_key=MODEL_API[MODEL]
    )

    completion = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": CONTENT
            },
            {
                "role": "user",
                "content": PROMPT
            }
        ],
        temperature=0.7,
        max_tokens=128000,
    )
    response = completion.choices[0].message.content
    return response

def chat_with_deepseek(PROMPT:str,MODEL:str,CONTENT:str)->str:
    client = OpenAI(
        base_url="https://api.deepseek.com",
        api_key=MODEL_API[MODEL]
    )

    completion = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": CONTENT
            },
            {
                "role": "user",
                "content": PROMPT
            }
        ],
        temperature=0.7,
        max_tokens=128000,
    )
    response = completion.choices[0].message.content
    return response

def chat_with_glm(PROMPT:str,MODEL:str,CONTENT:str)->str:
    

    client = ZhipuAiClient(
        base_url = "https://open.bigmodel.cn/api/paas/v4",
        api_key=MODEL_API[MODEL]
    )


    completion = client.chat.completions.create(
        model=MODEL,
        messages=[
            {
                "role": "system",
                "content": CONTENT
            },
            {
                "role": "user",
                "content": PROMPT
            }
        ],
        temperature=0.7
    )
    response = completion.choices[0].message.content
    return response