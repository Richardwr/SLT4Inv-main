PROMPT_DICT = {
    "prompt_1":"""
            ### Steps for generating loop invariants
            #Step 1: Understand the Loop and Its Purpose
                	Identify the role of the loop in the program.
                	Determine what the loop is supposed to achieve by examining its effect on variables.
            #Step 2: Identify Variables That Change in the Loop
                	Look at loop-control variables and other state-changing variables.
                	Pay attention to how these variables are updated within the loop.
            #Step 3: Find Candidate Invariants (General Properties That Hold at Each Iteration)
                	Consider properties of loop variables that remain true before and after each iteration.
                	Use heuristics like:
                    	Loop condition insight: Often, a loop processes elements in a structured way (e.g., iterating over an array).
                    	Summarization: Look for relationships between variables that describe progress toward termination.
                    	Preserved properties: If a property holds before an iteration and is preserved after, it may be an invariant.
            #Step 4: Prove Initialization (Base Case)
                	Check that the candidate invariant holds before entering the loop.
                	Verify that the invariant is established by the initial values.
            #Step 5: Prove Preservation (Inductive Step)
                	Assume the invariant holds at the start of an iteration.
                	Show that after one execution of the loop body, the invariant still holds.
            #Step 6: Check Utility for Proving Correctness
                	Ensure the invariant helps in proving the desired post-condition.
                	Combine it with loop termination reasoning to prove program correctness.

            ###Loop Invariant Verification
            Please check all steps of generating loop invariants, 
            #Step 1: Check if there are any missing variables in the loop and if the variable names are correct. If there are missing variables, please supplement them; If the variable name is incorrect, please make corrections.
            #Step 2: Check if the changes in the variables in the loop are correct and do not exceed the boundaries. If the variable change does not meet the set requirements and exceeds the boundary, please make corrections
            #Step 3: Check if the relationships between variables in the candidate loop invariants are contradictory.
            #Step 4: Check if the generated loop invariant holds before the loop starts.
            #Step 5: Check whether the generated loop invariants remain unchanged throughout the loop process, and whether the changes in variables during the loop process comply with Step 2.
            #Step 6: Check if the generated loop invariant satisfies the post-condition after the loop ends.
            #Final loop invariant: Check if the final generated loop invariant is related to the initial value of the variable and in its simplest form. If yes, modify the generated loop invariant.
            If some of the preconditions are also loop invariant, you need to add them to your answer as well. Use ‘&&’ or ‘||’ if necessary.

            ### Loop Invariant Format
            	Do not use variables or functions that are not declared in the program.
            	Do not make any assumptions about functions whose definitions are not given.
            	All undefined variables contain garbage values. Do not use variables that have garbage values.
            	Don’t explain. Your answer should be “assert(...)”.

            Consider the following C program:
            ```
            {cProgram} 
            ```
            Please follow the instructions above and follow the steps for generating loop invariants step by step. Generate the \
            loop invariants for the given C language program and verify them step by step. Finally, generate the final loop \
            invariants in the required format.
    """
}

MODEL_API = {
    "gpt-5":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "gpt-4o":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "gpt-4.1":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "deepseek-v3":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "deepseek-r1":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "deepseek-v4-pro":"sk-f0850440ac95426c88f96507d804c1d6",
    "claude-sonnet-4-20250514":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "claude-sonnet-4-6":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "claude-sonnet-4-20250514-thinking":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "gemini-2.5-pro":"sk-hMW4f5moDgiEGbts3DvGQKZr88wsI4RGAVeMgjs2RPItfyjJ",
    "glm-5.1":"a4a4b10cc2174430813d0678b6c33999.tGYjpmBhOF6ZIN4n"
}
