# [Title of your paper]

This repository contains the supplementary code and data for our manuscript on [one-sentence description].

The project documentation is a website that walks through every analysis in the manuscript. Please begin at the [**Start Here**](https://ggcostoya.github.io/paper_quarto_website_template/) page, which describes the study, how the website is organized, and the datasets included in this repository.

**Contact**: [Name] ([email])

---

## Using this template

> Delete this section once you have adapted the template for your paper.

This is a template for publishing a paper's supplementary code as a [Quarto](https://quarto.org) website. It has a *Start Here* page, one vignette per Results section, and automatic publishing to GitHub Pages with GitHub Actions.

- **Live example:** <https://ggcostoya.github.io/paper_quarto_website_template/>
- **Template repository:** <https://github.com/ggcostoya/paper_quarto_website_template>

In the steps below, replace `USER` with your GitHub username and `REPO` with the name of your new repository.

1. Click **Use this template → Create a new repository**, then clone it:
   `git clone git@github.com:USER/REPO.git`
2. Search the project for `TODO` and `[` and fill in your details (`_quarto.yml`, `index.qmd`, this README).
3. Preview locally with `quarto preview`. Replace `example-analysis.qmd` with your own vignettes.
4. Run `quarto render`, then commit everything, **including `_freeze/`**, and push.
5. Run `quarto publish gh-pages` once, then set **Settings → Pages → Deploy from branch → `gh-pages`**. From then on, every push to `main` republishes the site. (The workflow run from your very first push fails because `gh-pages` doesn't exist yet. That's expected: start a new run from the Actions tab with **Run workflow**.)

The full walkthrough is on the **Tutorial** page of the site (`tutorial.qmd`). It covers the project structure, `_quarto.yml`, writing and styling `.qmd` pages, rendering, freeze, GitHub Actions, and customization.

**Maintainers:** to make this repository usable as a template, open **Settings → General** and tick **Template repository**.

### Structure

```
_quarto.yml            site settings (navbar, theme, defaults)
index.qmd              Start Here page
example-analysis.qmd   example vignette (one per Results section)
tutorial.qmd           how everything works
theme.scss / styles.css  look and feel
R/                     shared R helpers (plot theme)
scripts/               raw_data/ -> data/ processing
data/                  processed .rds files (committed)
_freeze/               stored code results (committed; lets CI skip R)
.github/workflows/     GitHub Action that publishes the site
```
