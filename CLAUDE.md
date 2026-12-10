# CLAUDE.md — tidycensus.tutorials

`tidycensus.tutorials` is a tutorial package, one tutorial per chapter
of *Analyzing US Census Data: Methods, Maps, and Models in R*, covering
how to get, wrangle, plot, map, and model US Census Bureau data in R. It
is organized and maintained like
[`ims.tutorials`](https://github.com/PPBDS/ims.tutorials) (locally:
[`../ims.tutorials/`](https://ppbds.github.io/ims.tutorials/)):
tutorials in `inst/tutorials/`, launched from the R Tutorials extension,
checked by tests and a CI render in the student image, and built on
**[learnr2](https://github.com/PPBDS/learnr2)** (development version,
via `Remotes:`), not learnr or tutorial.helpers.

## Read first: ai-rules

The rules for writing tutorials live in
**[PPBDS/ai-rules](https://github.com/PPBDS/ai-rules)** (locally:
[`../ai-rules/`](https://ppbds.github.io/ai-rules/)), not here. Read, in
order:

1.  [`claude-md/CLAUDE.md`](https://github.com/PPBDS/ai-rules/blob/main/claude-md/CLAUDE.md)
    — the map of which guide governs which package.
2.  [`claude-md/tutorials/CLAUDE.md`](https://github.com/PPBDS/ai-rules/blob/main/claude-md/tutorials/CLAUDE.md)
    ([local](https://ppbds.github.io/ai-rules/claude-md/tutorials/CLAUDE.md))
    — the **base tutorial guide**: the AI-era philosophy, exercise
    rhythm, knowledge drops (at most two sentences), submission
    evidence, and formatting. It governs every tutorial here.

This file adds only what is specific to `tidycensus.tutorials`. On
anything both cover, the base guide wins unless an override is recorded
below. When a lesson learned here applies to every tutorial package, fix
it in ai-rules rather than here. The local checkout may be ahead of
GitHub; prefer it when both exist.

`inst/tutorials/an-introduction-to-tidycensus/` is the **reference
implementation** of everything in this file. Copy its patterns.

## Companion book: *Analyzing US Census Data*

Our guide for constructing tutorials is **[*Analyzing US Census Data:
Methods, Maps, and Models in R*](https://walker-data.com/census-r/)** by
Kyle Walker, free online. It decides what we teach, in what order, and
with what vocabulary. Its source is at
[walkerke/census-with-r-book](https://github.com/walkerke/census-with-r-book):
one `.Rmd` per chapter (`02-tidycensus.Rmd`), with hand-made images in
`img/`. **Work from the `.Rmd` source, not the web page**, so that
copied sentences are exact.

### The license: CC BY-NC-ND 4.0

The book’s license is [Creative Commons
Attribution-NonCommercial-NoDerivatives
4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/). (The book’s
website says 4.0. The LICENSE file in its repo is the 3.0 text. We cite
the website’s 4.0.) It is stricter than the CC BY-SA license
`ims.tutorials` works under, and three rules follow. They are not style
rules. Breaking one breaks the license.

1.  **Unaltered or not at all.** Section 2(a)(1) lets us “reproduce and
    Share the Licensed Material, in whole or in part”, but only lets us
    “produce and reproduce, but not Share, Adapted Material”. So a
    sentence from the book goes in **exactly as the book has it**, or
    the sentence is entirely our own. Never adapt one: no changed
    pronoun, no “tutorial” for “chapter”, no trimmed clause, no merged
    sentences. The same holds for figures: whole, never cropped,
    redrawn, recolored, or annotated.
2.  **Technical changes are fine.** Section 2(a)(4) allows the
    modifications needed to use the material in another medium or
    format, and says they never produce Adapted Material. Resizing and
    compressing a figure is fine. So is dropping the Markdown around a
    sentence.
3.  **Non-commercial only.** This package, and anything built from it
    that carries the book’s sentences or figures, may never be sold.

The package itself is MIT. The book’s sentences and figures stay under
CC BY-NC-ND 4.0. `inst/COPYRIGHTS`, the DESCRIPTION `Copyright:` field,
and `LICENSE.md` record this.

Using excerpts this way is a judgment call that the author of this
package has made: the Creative Commons FAQ says an unaltered excerpt
used “to illuminate an idea or provide an example in another larger
work” is generally not an adaptation. The safe side of that line is to
keep each excerpt short, attributed, and in service of an exercise.

### How the book shapes a tutorial

- **Each tutorial is a companion to one chapter.** Per the base guide’s
  companion-text rule, the tutorial’s first sentence names and links the
  exact chapter, not just the book.
- **Knowledge drops pull key points from that chapter** (the base
  guide’s first kind of drop). Students usually won’t read the chapter,
  so the tutorial is where its main ideas reach them. Use the book’s
  terms (*enumeration unit*, *margin of error*, *summary variable*,
  *GEOID*) as it uses them.
- **Follow the book’s order.** Never build an exercise on a concept the
  book introduces in a later chapter. The one exception is Chapter 1,
  which has almost no requests of its own: its tutorial uses
  **tidycensus**, and only **tidycensus**, to make them, borrowing from
  Chapter 2. Within a chapter, follow its sections in order. The one
  licence to reorder is to let a topic end on its plot (see *One
  tutorial per chapter*).
- **Students already know the tidyverse and ggplot2.** They arrive from
  the R4DS tutorials in `misc.tutorials`. So a plot in the Chapter 2
  tutorial is fine even though the book’s own plotting chapter is
  Chapter 4. What must not be anticipated is the book’s *Census*
  content: margins-of-error arithmetic before Chapter 3, geometry before
  Chapter 5.
- **Data comes from the chapter.** Every request a tutorial makes is one
  the chapter itself makes, or a small variation on it (the same request
  sorted, counted, or plotted), so the tutorial and the chapter tell the
  same story. Keep the chapter’s places, variables, and years: Wisconsin
  counties, Dane County tracts, Cimarron County blocks. **Always state
  the year in the prompt**, since defaults move.
- **Use the book’s own words.** The more of the book that reaches
  students through the tutorial, the better. A knowledge drop is at most
  two sentences, so the job is to pick the chapter’s *best* sentence for
  each exercise.
  - **Exactly as written.** See rule 1 above. Copy the sentence from the
    `.Rmd`, with its Markdown (`**tidycensus**`, backticked code,
    `*italics*`). If it does not fit unaltered, write your own instead.
  - **Skip sentences that need repair.** A sentence with a citation
    (`[@walker_and_herman2021]`), a cross-reference (`\@ref(...)`), or a
    reference to a table or figure the tutorial does not show cannot be
    used whole, so do not use it. A sentence that opens with “This” or
    “It” works only if the tutorial’s previous sentence supplies what it
    points at.
  - **A part of a sentence is allowed** (“in whole or in part”), but
    only as an unbroken run of the book’s words, and only where it reads
    naturally. Prefer whole sentences.
  - **The usual drop is one book sentence plus one of ours.** Ours ties
    the book’s sentence to the output the student just produced, with a
    number from that output. Two book sentences, or two of ours, are
    also fine.
  - **No quotation marks.** The book’s sentences are the tutorial’s own
    prose, not quotations.
  - **Check with `tools/verbatim.py`.**
    `python3 tools/verbatim.py <tutorial.qmd> <chapter.Rmd>` labels
    every prose sentence of a tutorial `BOOK` (found exactly in the
    chapter) or `OURS`. Run it on every tutorial. A sentence you meant
    to copy that comes back `OURS` has been altered: fix it or rewrite
    it as your own.
  - **Acknowledge once.** The Summary’s last paragraph credits the book
    for every sentence and figure in the tutorial, so no single sentence
    or figure carries its own credit.
  - **Other sources keep their quotation marks.** A help page, a paper,
    or a Census Bureau page is quoted as usual.
- **Use the book’s figures.** Students skip a third sentence but look at
  a figure, so a knowledge drop may be one of the book’s figures plus at
  most two sentences. Use the book’s *diagrams and screenshots*: figures
  no request produces, like Chapter 1’s screenshot of data.census.gov.
  Never copy a plot or map of data as an image. If a tutorial wants one,
  it builds it from R code, in an exercise or our answer chunk.
  - **Source.** The hand-made images are in the book repo’s `img/` and
    `img/screenshots/`. Shrink each so its longer side is at most 1600
    px (`sips -Z 1600`, but only when it is larger than that: `sips`
    enlarges a smaller image) and compress it
    (`pngquant --quality=80-95 --strip`). Nothing else: no cropping.

  - **File.** Save it as `inst/tutorials/<slug>/images/fig-<name>.png`,
    where `<name>` is the book’s own file name
    (`fig-data-census-gov.png`). `inst/COPYRIGHTS` covers every
    `images/fig-*.png` by that name, so a book figure must use it and
    nothing else may. A figure the book credits to someone else is not
    the book’s to give, so leave it out. Several in Chapter 1 are other
    people’s work, including the Census hierarchy diagram, which is the
    Census Bureau’s.

  - **Markup.** A Markdown image with no caption, since the Summary’s
    acknowledgment credits it, and a `fig-alt` we write:

    ``` markdown
    ![](images/fig-data-census-gov.png){fig-alt="Screenshot of the data.census.gov search page."}
    ```
- **The book’s end-of-chapter exercises are not ours to assign.** They
  are open-ended (“a variable that interests you”), so there is no
  answer to compare against.

| Chapter | Tutorial directory |
|----|----|
| 1 [The United States Census and the R programming language](https://walker-data.com/census-r/the-united-states-census-and-the-r-programming-language.html) | `census-and-r` |
| 2 [An introduction to tidycensus](https://walker-data.com/census-r/an-introduction-to-tidycensus.html) | `an-introduction-to-tidycensus` |
| 3 [Wrangling Census data with tidyverse tools](https://walker-data.com/census-r/wrangling-census-data-with-tidyverse-tools.html) | `wrangling-census-data` |
| 4 [Exploring US Census data with visualization](https://walker-data.com/census-r/exploring-us-census-data-with-visualization.html) | `census-visualization` |
| 5 [Census geographic data and applications in R](https://walker-data.com/census-r/census-geographic-data-and-applications-in-r.html) | `census-geographic-data` |
| 6 [Mapping Census data with R](https://walker-data.com/census-r/mapping-census-data-with-r.html) | `mapping-census-data` |
| 7 [Spatial analysis with US Census data](https://walker-data.com/census-r/spatial-analysis-with-us-census-data.html) | `spatial-analysis` |
| 8 [Modeling US Census data](https://walker-data.com/census-r/modeling-us-census-data.html) | `modeling-census-data` |
| 9 [Introduction to Census microdata](https://walker-data.com/census-r/introduction-to-census-microdata.html) | `introduction-to-microdata` |
| 10 [Analyzing Census microdata](https://walker-data.com/census-r/analyzing-census-microdata.html) | `analyzing-census-microdata` |
| 11 [Other Census and government data resources](https://walker-data.com/census-r/other-census-and-government-data-resources.html) | `other-government-data` |
| 12 [Working with Census data outside the United States](https://walker-data.com/census-r/working-with-census-data-outside-the-united-states.html) | `census-data-outside-us` |

### One tutorial per chapter

- **Each chapter gets exactly one tutorial**, in the book’s order. Its
  directory is the slug in the table above, with no chapter-number
  prefix. Its title is the chapter title in Title Case. Its place in the
  list comes from the chapter number, set in the YAML header as
  `learnr2:` / `ordering: <chapter>`. Keep a directory name to 29
  characters or fewer, so no package path passes 100 bytes, the limit
  for portable tarballs: the name appears twice in the path of its own
  `.qmd`. That is why Chapter 9’s directory drops “census”. R CMD check
  flags longer paths, and a test enforces the limit.
- **The work repo is named after the directory**, not the title:
  `wrangling-census-data`, not
  `wrangling-census-data-with-tidyverse-tools`. This is a departure from
  `ims.tutorials`, where the repo comes from the title, because this
  book’s titles are long. *(Provisional, pending the owner’s decision.)*
- **A tutorial is an analysis of one or two datasets, not a tour of the
  chapter’s function calls.** This is the central design rule, learned
  the hard way: the first drafts gave every request in the chapter its
  own exercise, which made 40-exercise tutorials with nothing to
  discover and a final page showing whatever was requested last.
  Instead:
  - **Pick, per topic, one or two of the chapter’s requests** that
    reward a closer look. The student makes each request once, saves the
    result as a named object in a cached chunk, and spends the rest of
    the topic on it: print it, count it, sort it, find what is odd about
    it, plot it, improve the plot.
  - **Build the path around a discovery.** Good Census data hides one:
    the 23 states with no 1-year estimate, a county whose margin of
    error swallows its estimate, a county that changed its name between
    surveys. Let the student find it in their own output, and let the
    knowledge drop explain it.
  - **The chapter’s other requests become knowledge drops**, in the
    book’s own sentences, attached to the exercise whose output they
    illuminate. A student who has made two requests carefully can read
    about `get_flows()` in a sentence.
- **20 to 25 exercises, at most two topics.** That is about 40 minutes.
- **Each topic ends with a plot**, built in one exercise and improved in
  the next. The improvement exercise adds a subtitle that states the
  takeaway. When a chapter’s sections would leave the plot mid-topic,
  reorder within the chapter so the plot closes the topic.
- **Introduction and Summary follow the *Tutorials for Books* article.**
  The Introduction’s first sentence: “This tutorial covers [Chapter N:
  Title](https://ppbds.github.io/tidycensus.tutorials/url) from
  [*Analyzing US Census Data: Methods, Maps, and Models in
  R*](https://walker-data.com/census-r/) by Kyle Walker.” Then one
  sentence on what students will learn. The Summary repeats that
  paragraph in the past tense, then points to one or two of the best
  further readings. Its last paragraph acknowledges the book: “Many
  sentences in this tutorial come from the chapter, unaltered, used
  under the book’s [CC BY-NC-ND 4.0
  license](https://creativecommons.org/licenses/by-nc-nd/4.0/).” With
  figures, write “Many sentences in this tutorial, and its figures, come
  from the chapter, unaltered,” (“its figure” when there is one). A test
  checks for the license link.
- **The Introduction is three exercises**: the repo, `analysis.qmd` and
  `.gitignore`; the libraries, all in one chunk (the base guide’s
  default); the API key.
- **No chapter summary paragraph.** `ims.tutorials` copies each
  chapter’s own summary into the tutorial’s Summary, edited to fit. This
  book’s chapters have no summary, and the editing would be adaptation.
- **Students only code, using AI.** There are no multiple-choice or quiz
  questions (base guide §3). Each concept the chapter defines is taught
  by an exercise whose output displays it. The knowledge drop then names
  the concept in the book’s words.
- **Override: no interpretation exercises.** The base guide (§4,
  *Analysis path*) asks for a written interpretation after each major
  plot. Here students only code, so the takeaway goes in the plot’s
  subtitle instead.
- **Override: help-page exercises are rare.** *Tutorials for Books* has
  students paste part of a help page for every dataset. Use one only
  when the help page teaches something the chapter does not.
- **Caching: the base guide’s rule stands**, and it falls naturally
  here: the first topic’s request chunk is the thing to cache, in the
  three-exercise arc (clean up, cache, `.gitignore`). The second topic’s
  request chunk is cached in one exercise.

### The shape of a topic

`inst/tutorials/an-introduction-to-tidycensus/` shows the pattern.
Because `show_file("analysis.qmd")` shows only the **last** chunk, the
order of work matters:

1.  **Request and print, in one chunk.** “Add a chunk, with
    `#| message: false`, that gets …, saves it as `born_in_mexico`, and
    prints it.” The student sees the table.
2.  **Refine the request while it is still the last chunk**: add a
    second request, switch to wide form. Each is one exercise, and each
    still prints.
3.  **Clean up, cache, `.gitignore`**: delete the print line so the
    chunk only creates its objects, add `#| cache: true`, ignore
    `analysis_cache`.
4.  **“Add a new chunk”** starts the working chunk, which then evolves:
    a count, a table, a rough plot, the improved plot.
5.  **Commit** closes the first topic. The Summary’s commit closes the
    second.

**Never ask the student to edit a chunk that is not the last one.** The
evidence would show the wrong chunk.

## The Census API key

Students make live requests to the Census API from their own
`analysis.qmd`, so every tutorial needs a key in place before its first
request.

- **Every Introduction ends with a key exercise**, after the library
  exercises. A key lives in `.Renviron` on one machine, so a new
  Codespace has none. The exercise gives the signup link and the full
  `tidycensus::census_api_key("YOUR-KEY-HERE", install = TRUE)` command
  every time (base guide: *never delegate a step to memory*), and its
  evidence is `nzchar(Sys.getenv("CENSUS_API_KEY"))` in the R Terminal,
  answered by `[1] TRUE`. Copy the exercise from the reference tutorial.
- **Never put a key in a tutorial, an answer chunk, or the repo.**
- **Messages.** **tidycensus** reports what it is doing in messages. The
  first request exercise in each tutorial tells the student to give the
  chunk `#| message: false`.

## Saved data

A tutorial must render without the Census API: CI has no key, and the
base guide bans web calls at render time. So, as `census-1` in
`misc.tutorials` does, **each request is made once and its result
saved** as `inst/tutorials/<slug>/data/<object>.rds`.

- **The setup chunk reads each file** and records, in a comment directly
  above, the exact request and `write_rds()` line that made it:

  ``` r

  # born_in_mexico <- get_acs(geography = "state", variables = "B05006_150",
  #                           year = 2020)
  # write_rds(born_in_mexico, "data/born_in_mexico.rds")
  born_in_mexico <- read_rds("data/born_in_mexico.rds")
  ```

  `Rscript tools/check_saved_data.R inst/tutorials/<slug>` re-runs every
  recorded request and reports whether each result is the `same` as the
  saved file or `DIFFERS`; add `--write` to save the fresh results. Run
  it after writing a tutorial, so the recorded requests are known to
  produce the saved files.

- **Use the latest tidycensus** (2.0.0 or later; DESCRIPTION requires
  it). The book was written against 1.3. Where a request or function
  behaves differently now, the tutorial follows current behavior, and
  where the book’s code hit a bug that has since been fixed, we use the
  fixed function. We do not reproduce the book’s bugs.

- **The saved object has the name the student gives theirs**, so our
  answer chunks are the code a student writes:
  `born_in_mexico |> count(missing = is.na(estimate))`.

- **Our answer to a request exercise is not a live chunk.** It is the
  chunk’s code in a ```` ```{.output} ```` block, followed, when the
  exercise prints the result, by a live `#| echo: false` chunk that
  prints the saved object. The reference tutorial’s generator calls this
  pair `shown()`.

- **`data/README.txt`** says what each file is. It is build-ignored.

- **Tests check** that every `data/*.rds` a tutorial names exists, and
  that every file in `data/` is named by its tutorial.

- **tigris downloads are saved the same way**, with `compress = "xz"`
  for sf objects. A tutorial that makes no **tidycensus** request has no
  API-key exercise, so its Introduction is two exercises.
  `shift_geometry()` needs **lwgeom**, which **tigris** does not
  declare, so it is in our `Suggests`.

- **`get_pums()` returns its rows in no fixed order.** Two identical
  requests can come back sorted differently, so a recorded PUMS request
  ends in `|> arrange(SERIALNO, SPORDER)`, or `check_saved_data.R`
  reports `DIFFERS`.

- **tmap is version 4.** The book’s tmap code is version 3, which still
  runs but prints a block of messages. Write tmap code in the current
  syntax, and never use a book sentence that names a version 3 argument.

- **Mind the size.** The files ship in the package. Prefer the chapter’s
  smaller requests. Geometry is the risk: ask for the generalized
  boundaries the chapter itself uses.

- **Knowledge drops cite real numbers.** Read each answer’s output and
  check every number and name a drop cites against it.

- **A student’s numbers can differ from ours** when the Census Bureau
  revises a dataset. That is expected and needs no comment.

## learnr2, not learnr

Each tutorial is a Quarto document, `inst/tutorials/<name>/<name>.qmd`,
with `format: live-html` and `engine: knitr`. Questions, the
student-information block, and the download button are
[`learnr2::question()`](https://ppbds.github.io/learnr2/reference/question.html),
[`learnr2::student_info()`](https://ppbds.github.io/learnr2/reference/student_info.html),
and
[`learnr2::download_answers_button()`](https://ppbds.github.io/learnr2/reference/download_answers_button.html)
calls in `{r}` chunks with `#| echo: false`. **Read learnr2’s
[`AGENTS.md`](https://github.com/PPBDS/learnr2/blob/main/AGENTS.md)
before writing a tutorial** — it is the authoring guide for the file
format. Copy the reference tutorial as a starting point. Never add
[`library(learnr)`](https://rstudio.github.io/learnr/),
[`library(tutorial.helpers)`](https://ppbds.github.io/tutorial.helpers/),
child documents, or a `tutorial: id:` field.

The `_extensions/` directory is added at render time by
[`learnr2::run_tutorial()`](https://ppbds.github.io/learnr2/reference/run_tutorial.html);
it is git-ignored and build-ignored, never committed.

### How the base guide maps onto learnr2

Same as `ims.tutorials`:

- **The student workflow is unchanged.** Students work on their own
  `analysis.qmd`, render with Live Server, commit, and submit
  `show_file()` output with CP/CR.
- **`show_file()` comes from learnr2.** For a file with code chunks it
  shows only the last chunk, so the evidence call is
  `show_file("analysis.qmd")`. The Summary’s first exercise is a final
  render, commit and push, answered with the URL of `analysis.qmd` on
  GitHub.
- **Questions follow the base guide’s canonical shape.** The prompt is
  prose above the chunk and ends with the evidence line, such as: In the
  R Terminal, run `show_file("analysis.qmd")`. CP/CR. The `question()`
  call carries a plain-text copy of both (no backticks or Markdown) with
  `type = "reflection"` and `show_text = FALSE`, so the downloaded
  answers show what was asked. URL questions and the minutes question
  use `type = "reflection_editable"`.
- **Plots and maps are submitted as screenshots**, as in
  `misc.tutorials`: “Take a screenshot of the plot in your rendered page
  and paste it below.” with `allow_image = TRUE, allow_text = FALSE`.
  Everything else done in the QMD is submitted with `show_file()`.
- **Pacing.** A bare `###` line is a Continue button, so the base
  guide’s two `###` dividers (question → our answer → knowledge drop)
  work unchanged. `toc-depth: 2` keeps the `### Exercise N` headings out
  of the sidebar.
- **Our answers** are render-time `{r}` chunks with `#| echo: true`,
  backed by a hidden setup chunk. No
  [webr](https://github.com/cardiomoon/webr) cells.
- **Chunk labels** are `section-name-N` (question) and
  `section-name-N-answer` (answer). The question’s label is its learnr2
  `id`, the key a student’s saved answer is stored under, so never
  rename one in a released tutorial.
- **Code blocks follow learnr2’s convention**, which `check_tutorial()`
  enforces: a command to type is tagged with its language
  (```` ```bash ````, ```` ```r ````); anything the student compares
  against is ```` ```{.output} ````, including our answer to a
  `show_file()` question that is not a live chunk. Never a bare fence.
- **No install exercises.** Every package a tutorial uses goes in
  `Suggests` in DESCRIPTION. The student image installs each course
  package’s `Suggests`.

There is **no mechanics exception**. Students arrive having done
`vscode.tutorials` through the Quarto tutorial, and the R4DS tutorials
in `misc.tutorials`.

## Authoring conventions

- **Per-chunk options use Quarto’s `#| key: value` syntax**, including
  `#| label:`, which every chunk needs.
- **Terminal terminology**: **bash Terminal** and **R Terminal**, always
  naming which.
- **The bash prompt in example answers** is the working directory’s
  basename, a space, and a dollar sign: `wrangling-census-data $`.
- **Refer to tutorials by title**, never by directory name, in prose.
- **Dollar signs in prose are escaped** (`\$88,985`), or Quarto reads a
  pair of them as math.

### Adding a tutorial

1.  Read the chapter’s `.Rmd` in the book repo, whole, before designing
    anything.
2.  Create `inst/tutorials/<slug>/<slug>.qmd`, with `learnr2:` /
    `ordering: <chapter>` in the YAML header and
    `download_answers_button(filename_prefix = "<slug>")`.
3.  Add any package its `{r}` chunks use to `Suggests` in DESCRIPTION.
    The `student-env-render` CI job fails if a tutorial needs something
    the student image lacks, which is the signal to cut an image release
    in `../devcontainers`.
4.  Make each request once, save it to `data/`, and write
    `data/README.txt`. Then run
    [`learnr2::check_tutorial()`](https://ppbds.github.io/learnr2/reference/check_tutorial.html)
    and
    [`learnr2::render_tutorials()`](https://ppbds.github.io/learnr2/reference/render_tutorials.html)
    on the tutorial’s directory. Read the rendered answers and check
    every knowledge drop against them.
5.  List it in README.Rmd (re-render README.md), in
    `R/tidycensus.tutorials-package.R` (re-run `devtools::document()`),
    and in NEWS.md.
6.  `R CMD INSTALL .`, then `devtools::test()`, must pass. The tests
    read the *installed* tutorials.

### Tests

As in `misc.tutorials`, the core test is
`learnr2::check_tutorials("tidycensus.tutorials")`: the static checks on
every tutorial, a real render of each, and a check that each rendered
page’s download names this package, its version, and the tutorial.
Around it, `tests/testthat/test-tutorials.R` checks the rules a tutorial
could drift from: file name and download prefix match the directory,
package paths stay under 100 bytes, every image and data file exists and
is used, the book’s license is acknowledged, the boilerplate sections
are present, and no tutorial contains an API key. In CI, the
`student-env-render` job also renders every tutorial inside the
students’ image.

### Renaming a tutorial

A directory rename fans out to: the `.qmd` file name and the
`filename_prefix` of `download_answers_button()` (both must equal the
directory name, and a test checks), the repo-name line, every prompt
line and URL in the tutorial, README.Rmd, the package doc file, and the
table above. NEWS.md entries are historical; never rewrite them.

### The devcontainer image

`.github/workflows/R-CMD-check.yaml`‘s `student-env-render` job renders
every tutorial in the image students’ Codespaces use, read live from
[PPBDS/codespace-starter](https://github.com/PPBDS/codespace-starter/blob/main/.devcontainer/devcontainer.json).
