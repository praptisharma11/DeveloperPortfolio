# Linux System Profile

## Student Information
- Name: Prapti Sharma
- Course: B.Tech Computer Science and Engineering
- University: K.R. Mangalam University

## 1. Hardware and System Specifications

| Component | Specification |
|---|---|
| CPU Model | AMD Ryzen AI 5 330 w/ Radeon 820M |
| CPU Cores | 4 |
| Logical CPUs | 8 |
| Total RAM (WSL) | 7.3 GiB |
| Used RAM | 523 MiB |
| Available RAM | 6.8 GiB |
| Primary Virtual Storage | 1 TB |
| Storage Type | WSL2 Virtual Disk |
| Physical Storage Capacity | 512 GB |
| Physical Storage Type | SSD |
| SSD Model | MTFDKBA512QGN-1BN1AABGA |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## 2. Commands Used

- lscpu
- free -h
- lsblk -o NAME,SIZE,TYPE,ROTA,MODEL
- cat /etc/os-release
- uname -a

## 3. Binary Number Representation

### Decimal 75 to Binary

| Division | Quotient | Remainder |
|---|---|---|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top:

75 (Decimal) = 1001011 (Binary)

### Binary 110101 to Decimal

Using the positional weight method:

= (1 x 2^5) + (1 x 2^4) + (0 x 2^3) + (1 x 2^2) + (0 x 2^1) + (1 x 2^0)

= 32 + 16 + 0 + 4 + 0 + 1

= 53

110101 (Binary) = 53 (Decimal)

### Why Computers Use Binary

Computers use binary because electronic circuits
can reliably represent two states, ON and OFF,
using 1 and 0.

## Conclusion

Linux system information was collected using basic
Linux terminal commands, and binary number conversions
were performed using division and positional weight methods.
