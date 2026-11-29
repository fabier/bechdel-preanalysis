################################
## Download IMDB non commercial tsv.gz files
## See https://data.imdb.com/non-commercial-datasets/ for details
################################
if [ "$(basename "$PWD")" = "bechdel-preanalysis" ]; then
    # Create data/imdb dir if not exists
    mkdir -p data/imdb
    
    # !curl https://datasets.imdbws.com/name.basics.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.akas.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.basics.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.crew.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.episode.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.principals.tsv.gz -O --output-dir ./data/imdb
    # !curl https://datasets.imdbws.com/title.ratings.tsv.gz -O --output-dir ./data/imdb
    
    # For each file, download from imdb
    files="name.basics title.akas title.basics title.crew title.episode title.principals title.ratings"
    
    for file in $files; do
        if [ ! -f "./data/imdb/$file.tsv.gz" ]; then
            echo "Missing file: $file.tsv.gz"
            echo curl https://datasets.imdbws.com/$file.tsv.gz -O --output-dir ./data/imdb
            curl https://datasets.imdbws.com/$file.tsv.gz -O --output-dir ./data/imdb
        else
            echo "File already present : ./data/imdb/$file.tsv.gz"
        fi
    done
else
    echo "Please execute this script directly in "bechdel-preanalysis" directory"
    echo "or use Makefile command like : make init-download"
fi
