################################
# Download bechdel JSON file
################################
if [ "$(basename "$PWD")" = "bechdel-preanalysis" ]; then
    
    # Create data dir if not exists
    mkdir -p ./data/bechdel
    
    # Download bechdel dataset
    if [ ! -f "./data/bechdel/bechdel.json" ]; then
        echo curl https://bechdeltest.com/search/index.json -o ./data/bechdel/bechdel.json
        curl https://bechdeltest.com/search/index.json -o ./data/bechdel/bechdel.json
    else
        echo "File already present : ./data/bechdel/bechdel.json"
    fi
    
else
    echo "Please execute this script directly in "bechdel-preanalysis" directory"
    echo "or use Makefile command like : make init-download"
fi
