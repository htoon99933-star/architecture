# ⚙️ MIPS Arithmetic & Bitwise Evaluator — CNE 401 (Group #5)

A **MIPS Assembly** program built and tested on the **MARS** simulator for **CNE 401 (Computer Architecture & Organization)** — **Group #5**. The program reads three integers (`x`, `y`, `z`) and computes two expressions using integer arithmetic and bitwise operations:

- **Integer Division Expression:**
  $$f = \frac{z^2 - x^2}{16y^2 + 9}$$
- **Bitwise Expression:**
  $$W = (x \mid z) \oplus (y \ \& \ 15)$$

---

## 📁 Repository Structure

```text
architecture/
├── README.md
└── src/
    └── Group5_project.asm
