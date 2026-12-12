# 📄 Project Report — CNE 401 (Group #5)

**Course:** CNE 401 — Computer Architecture & Organization  
**Institution:** Shaqra University — College of Computing & Information Technology  
**Group:** Group #5

---

## 1. Team and Contributions

| Student | Name | Part |
| :---: | :--- | :--- |
| **1** | — | Reading `x`, `y`, `z`; calculating and printing `f` |
| **2** | — | Calculating and printing `W`; merging and organising the `.asm` file |
| **3** | — | Testing in MARS, checking results by hand, console screenshots |
| **4** | — | Instruction classification and binary encoding; final review |

---

## 2. Program Description

The program reads three integers `x`, `y`, and `z`, then prints:

- **Integer Division Expression:** `f = (z² - x²) / (16y² + 9)`
- **Bitwise Expression:** `W = (x | z) ⊕ (y & 15)`

### Registers
| Register | Use |
| :--- | :--- |
| `$s0`, `$s1`, `$s2` | `x`, `y`, `z` |
| `$s3`, `$s4` | `f`, `W` |
| `$t0` – `$t5` | Intermediate values |

### Implementation Notes
- `mulu` and `divu` are used as suggested in the project hint. `mulu` keeps the low 32 bits, so the square of a negative number is still correct.
- `divu` is unsigned. If `z² - x²` is negative, the program divides its absolute value and then restores the negative sign.
- The result of the division is an integer: the fraction is dropped (truncated toward zero).
- `16y²` is computed with a shift left by 4 (`sll`). The denominator is always at least `9` in the valid range, so division by zero cannot happen.
- **Valid input range:** `x` and `z` from `-46340` to `46340`; `y` from `-11585` to `11585`.

---

## 3. Test Cases and Screenshots

| Test | `x` | `y` | `z` | Expected `f` | Expected `W` |
| :---: | :---: | :---: | :---: | :---: | :---: |
| **1** | `2` | `1` | `10` | `3` | `11` |
| **2** | `5` | `2` | `100` | `136` | `103` |
| **3** | `10` | `1` | `5` | `-3` | `14` |
| **4** | `3` | `0` | `12` | `15` | `15` |
| **5** | `-4` | `-3` | `20` | `2` | `-15` |

### MARS Console Screenshots
- **Test 1 (`x = 2, y = 1, z = 10`):** *(Add screenshot here if needed)*
- **Test 2 (`x = 5, y = 2, z = 100`):** *(Add screenshot here if needed)*
- **Test 3 (`x = 10, y = 1, z = 5`):** *(Add screenshot here if needed)*
- **Test 4 (`x = 3, y = 0, z = 12`):** *(Add screenshot here if needed)*
- **Test 5 (`x = -4, y = -3, z = 20`):** *(Add screenshot here if needed)*

---

## 4. Instruction Classification and Binary Format

The tables below cover the basic machine instructions that the program assembles to (37 distinct instructions total: 22 R-type, 14 I-type, 1 J-type). Pseudo-instructions (`li`, `la`, `move`, `mulu`, `divu` with three operands) are shown as the basic instructions that replace them. `"No."` is the position where the instruction first appears in memory (starting at address `0x00400000`).

### R-Type (`opcode (6) | rs (5) | rt (5) | rd (5) | shamt (5) | funct (6)`)

| No. | Instruction | opcode | rs | rt | rd | shamt | funct | Hex |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **4** | `syscall` | `000000` | `00000` | `00000` | `00000` | `00000` | `001100` | `0x0000000C` |
| **7** | `addu $s0, $zero, $v0` | `000000` | `00000` | `00010` | `10000` | `00000` | `100001` | `0x00028021` |
| **14** | `addu $s1, $zero, $v0` | `000000` | `00000` | `00010` | `10001` | `00000` | `100001` | `0x00028821` |
| **21** | `addu $s2, $zero, $v0` | `000000` | `00000` | `00010` | `10010` | `00000` | `100001` | `0x00029021` |
| **22** | `multu $s2, $s2` | `000000` | `10010` | `10010` | `00000` | `00000` | `011001` | `0x02520019` |
| **23** | `mflo $t0` | `000000` | `00000` | `00000` | `01000` | `00000` | `010010` | `0x00004012` |
| **24** | `multu $s0, $s0` | `000000` | `10000` | `10000` | `00000` | `00000` | `011001` | `0x02100019` |
| **25** | `mflo $t1` | `000000` | `00000` | `00000` | `01001` | `00000` | `010010` | `0x00004812` |
| **26** | `sub $t0, $t0, $t1` | `000000` | `01000` | `01001` | `01000` | `00000` | `100010` | `0x01094022` |
| **27** | `multu $s1, $s1` | `000000` | `10001` | `10001` | `00000` | `00000` | `011001` | `0x02310019` |
| **28** | `mflo $t2` | `000000` | `00000` | `00000` | `01010` | `00000` | `010010` | `0x00005012` |
| **29** | `sll $t2, $t2, 4` | `000000` | `00000` | `01010` | `01010` | `00100` | `000000` | `0x000A5100` |
| **31** | `slt $t3, $t0, $zero` | `000000` | `01000` | `00000` | `01011` | `00000` | `101010` | `0x0100582A` |
| **33** | `sub $t0, $zero, $t0` | `000000` | `00000` | `01000` | `01000` | `00000` | `100010` | `0x00084022` |
| **35** | `break` | `000000` | `00000` | `00000` | `00000` | `00000` | `001101` | `0x0000000D` |
| **36** | `divu $t0, $t2` | `000000` | `01000` | `01010` | `00000` | `00000` | `011011` | `0x010A001B` |
| **37** | `mflo $s3` | `000000` | `00000` | `00000` | `10011` | `00000` | `010010` | `0x00009812` |
| **38** | `sub $s3, $zero, $s3` | `000000` | `00000` | `10011` | `10011` | `00000` | `100010` | `0x00139822` |
| **49** | `addu $a0, $zero, $s3` | `000000` | `00000` | `10011` | `00100` | `00000` | `100001` | `0x00132021` |
| **51** | `or $t4, $s0, $s2` | `000000` | `10000` | `10010` | `01100` | `00000` | `100101` | `0x02126025` |
| **53** | `xor $s4, $t4, $t5` | `000000` | `01100` | `01101` | `10100` | `00000` | `100110` | `0x018DA026` |
| **59** | `addu $a0, $zero, $s4` | `000000` | `00000` | `10100` | `00100` | `00000` | `100001` | `0x00142021` |

### I-Type (`opcode (6) | rs (5) | rt (5) | immediate (16)`)

| No. | Instruction | opcode | rs | rt | immediate | Hex |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: |
| **1** | `addiu $v0, $zero, 4` | `001001` | `00000` | `00010` | `0000000000000100` | `0x24020004` |
| **2** | `lui $at, 4097` | `001111` | `00000` | `00001` | `0001000000000001` | `0x3C011001` |
| **3** | `ori $a0, $at, 0` | `001101` | `00001` | `00100` | `0000000000000000` | `0x34240000` |
| **5** | `addiu $v0, $zero, 5` | `001001` | `00000` | `00010` | `0000000000000101` | `0x24020005` |
| **10** | `ori $a0, $at, 10` | `001101` | `00001` | `00100` | `0000000000001010` | `0x3424000A` |
| **17** | `ori $a0, $at, 20` | `001101` | `00001` | `00100` | `0000000000010100` | `0x34240014` |
| **30** | `addi $t2, $t2, 9` | `001000` | `01010` | `01010` | `0000000000001001` | `0x214A0009` |
| **32** | `beq $t3, $zero, positive` | `000100` | `01011` | `00000` | `0000000000000111` | `0x11600007` |
| **34** | `bne $t2, $zero, 1` | `000101` | `01010` | `00000` | `0000000000000001` | `0x15400001` |
| **46** | `ori $a0, $at, 30` | `001101` | `00001` | `00100` | `0000000000011110` | `0x3424001E` |
| **48** | `addiu $v0, $zero, 1` | `001001` | `00000` | `00010` | `0000000000000001` | `0x24020001` |
| **52** | `andi $t5, $s1, 15` | `001100` | `10001` | `01101` | `0000000000001111` | `0x322D000F` |
| **56** | `ori $a0, $at, 35` | `001101` | `00001` | `00100` | `0000000000100011` | `0x34240023` |
| **61** | `addiu $v0, $zero, 10` | `001001` | `00000` | `00010` | `0000000000001010` | `0x2402000A` |

### J-Type (`opcode (6) | target address (26)`)

| No. | Instruction | opcode | target address | Hex |
| :---: | :--- | :---: | :---: | :---: |
| **39** | `j print_f` | `000010` | `00000100000000000000101011` | `0x0810002B` |
```[cite: 11, 12, 13]

4. اضغطي **`Commit changes...`** ثم **`Commit changes`**.

---

### 2. ربط التقرير في `README.md`
أضيفي هذا السطر داخل `README.md` (مثلاً تحت قسم `## 📁 Repository Structure` أو في قسم جديد `## 📄 Documentation`):

```markdown
- **Full Project Report:** View team roles, notes, test cases, and instruction binary encoding in [`docs/REPORT.md`](docs/REPORT.md).
```[cite: 11, 12, 13]

لو حابة نضيف أسماء الطالبات في جدول `Team and Contributions` داخل `docs/REPORT.md` أو نرفع صور اختبارات MARS لاحقاً، قولي لي وش تبغين نعدّل.
