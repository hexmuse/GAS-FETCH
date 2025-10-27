.section .rodata
f0:
 .string "%s%s%s\n"
fu:
 .string "%s%s   %s@%s%s\n"
fk:
 .string "%s%s  kernel: %s%s\n"

P:
 .string  "\x1b[38;2;255;0;255m"
R:
 .string "\x1b[0m"
ENV:
 .string   "USER"
unk:
 .string "unknown"

newline:
 .string "\n"
a0:
    .string "      /\\"
a1:
    .string "     /  \\ "
a2:
    .string "    /    \\"
a3:
    .string "   /      \\"
a4:
    .string "  /   __   \\"
a5:         
    .string " /   /  \\   \\"
a6:
    .string "/___/    \\___\\" 




.bss
.lcomm host,128
.lcomm uts,512

.text
.globl main
.type main, @function

.extern getenv
.extern gethostname
.extern uname
.extern printf

main:
 
 pushq %rbp
 movq  %rsp, %rbp
 pushq %r12
 pushq %r13


 leaq  ENV(%rip), %rdi
 call  getenv
 testq %rax, %rax
 jne  .have_user
 leaq  unk(%rip), %rax
.have_user:
 
 movq  %rax, %r12

 
 leaq  host(%rip), %rdi
 movq  $128, %rsi
 call  gethostname

 leaq  uts(%rip), %rdi
 call  uname

 
 leaq  uts(%rip), %rax
 addq  $130, %rax
 movq  %rax, %r13

 
 leaq  newline(%rip), %rdi
 xorq  %rax, %rax
 call  printf

 


 leaq  f0(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a0(%rip), %rdx
 leaq  R(%rip), %rcx
 xorq  %rax, %rax
 call  printf

 leaq  fu(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a1(%rip), %rdx
 movq  %r12, %rcx
 leaq  host(%rip), %r8
 leaq  R(%rip), %r9
 xorq  %rax, %rax
 call  printf

 leaq  f0(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a2(%rip), %rdx
 leaq  R(%rip), %rcx
 xorq  %rax, %rax
 call  printf

 leaq  fk(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a3(%rip), %rdx
 movq  %r13, %rcx
 leaq  R(%rip), %r8
 xorq  %rax, %rax
 call  printf

 leaq  f0(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a4(%rip), %rdx
 leaq  R(%rip), %rcx
 xorq  %rax, %rax
 call  printf

 leaq  f0(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a5(%rip), %rdx
 leaq  R(%rip), %rcx
 xorq  %rax, %rax
 call  printf

 leaq  f0(%rip), %rdi
 leaq  P(%rip), %rsi
 leaq  a6(%rip), %rdx
 leaq  R(%rip), %rcx
 xorq  %rax, %rax
 call  printf

 movl  $0, %eax
 popq  %r13
 popq  %r12
 popq  %rbp
 ret
