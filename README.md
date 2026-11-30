# Shell Programming — OS Lab

<p align="center">
  <img src="https://commons.wikimedia.org/wiki/Special:FilePath/Hithaldialogo.png" alt="Haldia Institute of Technology logo" width="130">
</p>
<h2 align="center">Haldia Institute of Technology</h2>
<p align="center"><strong>Operating Systems Laboratory</strong><br>Shell Programming Assignments</p>

---

## Course information
- **Subject:** Operating Systems Laboratory
- **Subject Code:** `PCC-DS-591`
- **Institute:** Haldia Institute of Technology

## About
This repository contains Bash shell programs completed as part of the Operating Systems Laboratory. It covers shell input/output, arithmetic, conditional statements, loops, arrays, strings, and searching algorithms.

## Assignments
| Assignment | Programs covered |
|---|---|
| [Assignment 4](Assignment_4/) | Employee details and date, percentage calculation, arithmetic operations, swapping two numbers, and temperature conversion |
| [Assignment 5](Assignment_5/) | Power calculation, days conversion, odd/even check, comparison of two numbers, and largest of three numbers |
| [Assignment 6](Assignment_6/) | Menu-driven calculator, result based on average marks, character classification, vowel/consonant check, and currency denomination count |
| [Assignment 7](Assignment_7/) | Digit-count classification, sum of first *n* natural numbers, sum of digits, number reversal, and Fibonacci series |
| [Assignment 8](Assignment_8/) | Factorial, GCD, star triangle, descending number pattern, sum of multiples of a constant, and alternating sum |
| [Assignment 9](Assignment_9/) | Array input/display, array reversal, maximum/minimum, linear search, binary search, and string concatenation with length |

## Assignment 9 — Program list
| Program | Topic |
|---|---|
| [q1.sh](Assignment_9/q1.sh) | Read and display array elements |
| [q2.sh](Assignment_9/q2.sh) | Reverse array elements |
| [q3.sh](Assignment_9/q3.sh) | Find maximum and minimum array elements |
| [q4.sh](Assignment_9/q4.sh) | Linear search |
| [q5.sh](Assignment_9/q5.sh) | Binary search (input must be sorted in ascending order) |
| [q6.sh](Assignment_9/q6.sh) | Concatenate two strings and find resultant length |

## Run locally
```bash
git clone https://github.com/learner-Piyush/Shell_Programming.git
cd Shell_Programming
bash Assignment_9/q1.sh
```

## Run using GitHub Actions
The repository includes manually triggered workflows for Assignments 4–9.

1. Open the repository's **Actions** tab.
2. Select **OS Lab - Assignment 9 (Shell Programming)**.
3. Click **Run workflow** and choose `q1.sh`–`q6.sh`.
4. Enter the required values in `input_data`. For array questions, enter the element count on the first line and the space-separated elements on the next line. For searches, enter the key on the following line. For string concatenation, enter each string on its own line.
5. Run the workflow and inspect the logs.

## Repository structure
```text
Shell_Programming/
├── Assignment_4/
├── Assignment_5/
├── Assignment_6/
├── Assignment_7/
├── Assignment_8/
├── Assignment_9/
│   ├── q1.sh
│   ├── q2.sh
│   ├── q3.sh
│   ├── q4.sh
│   ├── q5.sh
│   └── q6.sh
└── .github/workflows/
    ├── assignment4.yml
    ├── assignment5.yml
    ├── assignment6.yml
    ├── assignment7.yml
    ├── assignment8.yml
    └── assignment9.yml
```

## Technologies
- **Bash** — shell scripting
- **Ubuntu / Linux** — execution environment
- **Git and GitHub** — version control and hosting
- **GitHub Actions** — manual execution of selected programs

## Learning objectives
- Read and process array elements.
- Reverse and search arrays using linear and binary search.
- Find minimum and maximum values.
- Concatenate strings and calculate string length.
- Automate program execution using GitHub Actions.

## Institution
**Haldia Institute of Technology**  
Haldia, West Bengal, India  
[Official website](https://hithaldia.ac.in/)

## Logo attribution
The Haldia Institute of Technology logo is displayed from Wikimedia Commons: [Hithaldialogo.png](https://commons.wikimedia.org/wiki/File:Hithaldialogo.png), licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). The logo is used for identification of the academic context; this repository is not an official institute publication.

---
<p align="center">Operating Systems Laboratory · Shell Programming</p>
