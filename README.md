\# SAP-1 to Silicon: Porting the Ben Eater Computer



This project is a hardware implementation of the \*\*Ben Eater SAP-1 (Simple-As-Possible)\*\* computer architecture, designed for a full \*\*RTL to GDSII\*\* flow. 



\## 🚀 Project Goal

The objective is to take the classic breadboard computer design and port it into Verilog RTL, eventually generating the GDSII files required for silicon fabrication. 



\## 🏗️ Architecture Overview

The SAP-1 is an 8-bit computer with the following modules currently implemented in Verilog:

\* \*\*Program Counter (PC):\*\* 4-bit counter for instruction addressing.

\* \*\*ALU:\*\* Handles basic addition and subtraction.

\* \*\*Registers:\*\* Accumulator and Instruction Register logic.

\* \*\*Sequencer/Control Unit:\*\* Manages the timing and control signals for the architecture.

\* \*\*RAM:\*\* 16x8 memory module for program storage.







\## 🛠️ Tools Used

\* \*\*Language:\*\* Verilog (RTL).

\* \*\*Simulation:\*\* Icarus Verilog / GTKWave.

\* \*\*Target:\*\* ASIC Silicon Layout (GDSII).



\## 📈 Progress Log

\- \[x] Initial RTL Design of modules.

\- \[x] Basic Testbench verification.

\- \[ ] Logic Synthesis.

\- \[ ] Floorplanning and Placement.

\- \[ ] Routing and GDSII Generation.



---

\*Note: I am a beginner in digital electronics, and this project serves as my primary learning vehicle for hardware design flows.\*

