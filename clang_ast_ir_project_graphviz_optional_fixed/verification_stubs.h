#ifndef VERIFICATION_STUBS_H
#define VERIFICATION_STUBS_H
/* Verification-library function declarations for syntax/AST generation only. */
extern void assume(int condition);
extern void __VERIFIER_assume(int condition);
extern void __CPROVER_assume(int condition);
extern void assert(int condition);
extern void __VERIFIER_assert(int condition);
extern void __CPROVER_assert(int condition);
extern int __VERIFIER_nondet_int(void);
extern unsigned int __VERIFIER_nondet_uint(void);
extern int __VERIFIER_nondet_bool(void);
extern int unknown(void);
#endif
