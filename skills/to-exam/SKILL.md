---
name: to-exam
description: Create a university-style exam PDF from a document
disable-model-invocation: true
effort: high
argument-hint: "[number of multiple choice questions] [number of short answer questions] [source material]"
---

Prerequisit: latexmk needs to be installed
latexmk: !`command -v latexmk || ls /Library/TeX/texbin/latexmk 2>/dev/null || echo "NOT FOUND"`


read the whole document and spread questions across its topics, rather than writing them all from the first few pages.

Multiple-choice rules: exactly one correct answer, plausible wrong options, it can also include "all of the above" or "a) and b)" or "all except a)".

Use the exam content doc provided as argument and to generate a LaTeX exam by filling up [EXAM-TEMPLATE.tex](EXAM-TEMPLATE.tex). Fill in its placeholders but do not change its structure.

Reuse the LaTeX structures in [REUSABLE-PATTERNS.tex](REUSABLE-PATTERNS.tex) when writing the questions, so every exam has a similar format.

The exam should be of the form of a PDF that contains the Number of questions passed as arguments

To generate the skill, use
```aiignore
latexmk -pdf
```

In the exam, no questions questions should reference a source outside the exam's context without providing it as an example
Bad:
```aiignore
The documentation’s getting-started example creates a personal skill called
summarize-changes. [5 marks]
(a) Give the shell command that creates the skill’s directory, and the full path
of the file you then write.
(b) The skill’s body contains !`git diff HEAD`. Explain what this line does
```

Good:
```aiignore
The documentation’s getting-started example creates a personal skill called
summarize-changes. This is what the skill look liks:[5 marks]
<insert snippet showing the skill and relevant information>
(a) Give the shell command that creates the skill’s directory, and the full path
of the file you then write.
(b) The skill’s body contains !`git diff HEAD`. Explain what this line does
and when it runs relative to Claude reading the skill.
```

When you're done, open the pdf in the user's browser:
```bash
open -a <path to pdf>
```
Store the pdf file in the users Downloads folder and open it in the browser