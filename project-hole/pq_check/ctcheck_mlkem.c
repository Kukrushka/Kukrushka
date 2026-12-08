#include "api.h"
#include <valgrind/memcheck.h>
#include <stdint.h>
#include <stdio.h>
#define SKB PQCLEAN_MLKEM512_CLEAN_CRYPTO_SECRETKEYBYTES  /* 1632 */
#define PKB PQCLEAN_MLKEM512_CLEAN_CRYPTO_PUBLICKEYBYTES  /* 800  */
#define CTB PQCLEAN_MLKEM512_CLEAN_CRYPTO_CIPHERTEXTBYTES
#define SSB PQCLEAN_MLKEM512_CLEAN_CRYPTO_BYTES
/* ML-KEM-512 sk layout (k=2): [indcpa_sk 768 | pk 800 | H(pk) 32 | z 32].
   Secret: indcpa_sk and z. Public: pk (holds seed rho) and H(pk). */
#define IND 768
int main(void){
  uint8_t pk[PKB], sk[SKB], ct[CTB], ss1[SSB], ss2[SSB];
  PQCLEAN_MLKEM512_CLEAN_crypto_kem_keypair(pk, sk);
  PQCLEAN_MLKEM512_CLEAN_crypto_kem_enc(ct, ss1, pk);
  VALGRIND_MAKE_MEM_UNDEFINED(sk, IND);        /* indcpa secret key */
  VALGRIND_MAKE_MEM_UNDEFINED(sk + SKB - 32, 32); /* z (implicit-reject secret) */
  PQCLEAN_MLKEM512_CLEAN_crypto_kem_dec(ss2, ct, sk);
  VALGRIND_MAKE_MEM_DEFINED(ss2, SSB);
  ct[0] ^= 1;  /* tampered ct -> implicit rejection path */
  PQCLEAN_MLKEM512_CLEAN_crypto_kem_dec(ss2, ct, sk);
  VALGRIND_MAKE_MEM_DEFINED(ss2, SSB);
  printf("done\n"); return 0;
}
