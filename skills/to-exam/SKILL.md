---
name: to-exam
description: Create a university-style exam PDF from a document
disable-model-invocation: true
effort: high
argument-hint: "[number of multiple choice questions] [number of short answer questions] [source material]"
---

## Prerequisite

latexmk needs to be installed.

latexmk: !`command -v latexmk || ls /Library/TeX/texbin/latexmk 2>/dev/null || echo "NOT FOUND"`

## Workflow

1. Read the whole source document provided as argument.
2. Generate a LaTeX exam by filling up [EXAM-TEMPLATE.tex](EXAM-TEMPLATE.tex). Fill in its placeholders but do not change its structure.
3. Write the questions, reusing the LaTeX structures in [REUSABLE-PATTERNS.tex](REUSABLE-PATTERNS.tex) so every exam has a similar format. The exam must contain the number of questions passed as arguments. Follow the [question rules](#question-rules) below.
4. Generate the PDF with:
   ```bash
   latexmk -pdf
   ```
5. Store the PDF file in the user's Downloads folder.
6. Open the PDF:
   ```bash
   open <path to pdf>
   ```

## Question rules

### Coverage

Spread questions across the document's topics, rather than writing them all from the first few pages.

### Multiple choice

- Exactly one correct answer.
- Plausible wrong options.
- It can also include "all of the above", "a) and b)" or "all except a)".

### Self-contained questions

No question should reference a source outside the exam's context without providing it as an example.

Bad:
```text
The documentation's getting-started example creates a personal skill called
summarize-changes. [5 marks]
(a) Give the shell command that creates the skill's directory, and the full path
of the file you then write.
(b) The skill's body contains !`git diff HEAD`. Explain what this line does
```

Good:
```text
The documentation's getting-started example creates a personal skill called
summarize-changes. This is what the skill looks like: [5 marks]
<insert snippet showing the skill and relevant information>
(a) Give the shell command that creates the skill's directory, and the full path
of the file you then write.
(b) The skill's body contains !`git diff HEAD`. Explain what this line does
and when it runs relative to Claude reading the skill.
```
