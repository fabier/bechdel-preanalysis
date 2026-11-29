################################
# Download bechdel JSON file
################################
if [ "$(basename "$PWD")" = "bechdel-preanalysis" ]; then
    
    # Create data dir if not exists
    mkdir -p data
    
    # Download bechdel dataset
    if [ ! -f "./data/bechdel.json" ]; then
        echo curl https://bechdeltest.com/search/index.json -o ./data/bechdel.json
        curl https://bechdeltest.com/search/index.json -o ./data/bechdel.json
    else
        echo "File already present : ./data/bechdel.json"
    fi
    
else
    echo "Please execute this script directly in "bechdel-preanalysis" directory"
    echo "or use Makefile command like : make init-download"
fi
