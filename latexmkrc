# latexmk configuration (also used by Overleaf)
# latexmk runs pdflatex, biber, and makeglossaries as often as needed.

$pdf_mode = 1;
@default_files = ('Thesis-Template.tex');

# Remove the generated bibliography (.bbl) on cleanup
$bibtex_use = 2;

# Glossaries: abbreviations (acn/acr) and symbols (slo/sls)
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
add_cus_dep('slo', 'sls', 0, 'makeglossaries');
sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    return system('makeglossaries', '-d', $path, $base_name);
}

# Additional auxiliary files to remove with latexmk -c
$clean_ext .= ' acn acr alg glg glo gls glsdefs ist loa lol slg slo sls run.xml tdo xmpi';
