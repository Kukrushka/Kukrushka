#include "api.h"
#include <valgrind/memcheck.h>
#include <stdint.h>
#include <stdio.h>
int main(void){
 uint8_t pk[2249], sk[2305], ct[4433], ss1[64], ss2[64];
 PQCLEAN_HQC128_CLEAN_crypto_kem_keypair(pk, sk);
 PQCLEAN_HQC128_CLEAN_crypto_kem_enc(ct, ss1, pk);
 VALGRIND_MAKE_MEM_UNDEFINED(sk, 2305);
 PQCLEAN_HQC128_CLEAN_crypto_kem_dec(ss2, ct, sk); VALGRIND_MAKE_MEM_DEFINED(ss2,64);
 ct[0]^=1; PQCLEAN_HQC128_CLEAN_crypto_kem_dec(ss2, ct, sk); VALGRIND_MAKE_MEM_DEFINED(ss2,64);
 printf("done\n"); return 0;
}
