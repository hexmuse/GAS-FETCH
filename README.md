# Minimalistic neofetch utility written in x86_64 GAS (AT&T syntax)

## Features :dart:
[Uses libc (getenv, gethostname, uname, printf)](https://en.wikipedia.org/wiki/C_standard_library)

Minimal dependencies - standart toolchain ([gcc](https://gcc.gnu.org/), [binutils](https://en.wikipedia.org/wiki/GNU_Binutils)) 



## Install :rocket:


```
git clone https://github.com/hexmuse/ASM-fetch.git
```





## Build :hammer:

 Makefile
```
make
```

Alternative
```
gcc -o gasfetch src/gasfetch.s
```
```
./gasfetch
```

## Output :milky_way:


![arch](https://github.com/user-attachments/assets/aa6db3cc-58a1-479c-9666-c158b8d97d9f)


















