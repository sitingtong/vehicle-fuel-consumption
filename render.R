# Run from repository root. The original Rmd uses data/ relative to the root.
root <- normalizePath(getwd())
if (!file.exists(file.path(root,'data','my2025-fuel-consumption-ratings.csv'))) {
  stop('Download the CSV as described in data/README.md')
}
rmarkdown::render('reports/interactive.Rmd', output_file='index.html',
                  output_dir=root, knit_root_dir=root, envir=new.env())
# Optional PDF: install a LaTeX distribution, then run the following:
# rmarkdown::render('reports/analysis.Rmd', output_dir=root, knit_root_dir=root, envir=new.env())
