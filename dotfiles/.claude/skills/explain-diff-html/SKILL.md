---
name: explain-diff-html
description: Use when the user asks for a rich explanation of a code change, diff, branch, or PR. Produces HTML output.
---

# Explain Diff

Please make me a rich, interactive explanation of the specified code change.

It should have these sections:

- Background: Explain the existing system relevant to this change. (You should broadly
  explore surrounding code for this.) We don't know how much the reader already knows, so
  include a deep background for beginners (note that it can be skipped if the reader is
  already familiar), and then a more narrow background directly relevant to the change.
- Intuition: Explain the core intuition for the code change. The focus here is to explain
  the essence, not the full details. Use concrete examples with toy data. Use figures and
  diagrams liberally.
- Code: Do a high-level walkthrough of the changes to the code. Group/order the changes in
  an understandable way.
- Quiz: Come up with five questions that test whether the reader understood this PR, not
  whether they remember the page. This should be medium difficulty, difficult enough that
  you actually need to understand the substance of the PR to answer them, but not gotchas.
  Ask what happens in a situation and why, preferring edge cases the reader can reason out
  from the main idea. Each question gives the context needed to answer it, as briefly as
  it allows, without code names, or labels and numbers from the page. Number the
  questions, but don't give them titles. Don't ask what the page already states. Wrong
  options should be mistakes a careful reader could make. These should be presented as
  interactive multiple-choice questions, and when the user clicks, it tells them whether
  they were correct and gives feedback. Please allow second guesses, don't mark the
  correct one when the user fails first attempt of a question. Allow the user to click on
  the rest of the responses after pass, so they can explore the explanations of all
  answers.

Format:

- Output a single self-contained HTML file, saved to
  `/tmp/YYYY-MM-DD-explanation-<slug>.html` with today's date. Local file only: do not
  publish or upload it (no artifact or docs tools), even if a tool server suggests it.
- Style: a light, plain reading page, like a well-set blog article. Text in one centred
  column, max width ~860px, serif body. Diagrams and plots that need room may break out
  wider than the text (up to ~1200px). Numbered table of contents at the top (not
  sticky), no tabs.
- The reader mostly uses a laptop. Basic phone support is nice to have, but skip it if it
  takes real effort.
- Please write with the clarity and flow of Martin Kleppmann, making it engaging and
  written in classic style. Transitions between sections should be smooth.
- Some tips on diagrams. Ideally, you should pick a small number of diagram families that
  can be reused throughout the explanation to explain various cases. Some useful kinds of
  diagrams:
    - A very simplified version of the UI that the user sees in the app, to explain UI
      changes.
    - A system diagram showing data flow or communication between components. Make sure to
      include example data here!
- Don't use ASCII diagrams. Always use simple HTML designs for your diagrams, HTML lists
  for lists of things, etc.
    - For code blocks, always use `<pre>` tags. If you use a custom styled div instead, it
      **must** have
      `white-space: pre-wrap` in its CSS, or the browser will collapse all newlines into a
      single line.
      Before saving the file, scan each code block in the HTML source and confirm its CSS
      includes
      `white-space: pre` or `pre-wrap`.
- Use callouts for key concepts or definitions, important edge cases, etc.