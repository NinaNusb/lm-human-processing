

#####################################
###### Build KenLM
#####################################

git clone https://github.com/kpu/kenlm.git
cd kenlm

mkdir -p build
cd build
    # Note: CMake configuration needs the Boost libraries, which are required dependencies for KenLM
    # downloading from SourceForge
    wget https://sourceforge.net/projects/boost/files/boost/1.82.0/boost_1_82_0.tar.bz2/download \
      -O boost_1_82_0.tar.bz2

    # Extract Boost
    tar -xjf boost_1_82_0.tar.bz2
    cd boost_1_82_0

    # Build Boost locally
    ./bootstrap.sh --prefix=$HOME/local
    ./b2 install -j4

# Go back to KenLM build directory
cd ../..

# Configure KenLM with local Boost
cmake .. \
  -DBOOST_ROOT=$HOME/local \
  -DBoost_NO_SYSTEM_PATHS=ON

# Build KenLM
make -j4

# Install KenLM Python bindings
cd kenlm/
export CXXFLAGS="-I$HOME/local/include"
export LDFLAGS="-L$HOME/local/lib"
export LD_LIBRARY_PATH="$HOME/local/lib:$LD_LIBRARY_PATH"

pip install .

# Now we need to provide the model with a .arpa ngram language model file

#####################################
###### Download WikiText-103
#####################################

cd ~/data/raw/
mkdir wikitext-103
cd wikitext-103

# Create download_wikitext103.py and run it (HuggingFace helper)
python download_wikitext103.py
wget https://s3.amazonaws.com/research.metamind.io/wikitext/wikitext-103-v1.zip 
unzip wikitext-103-v1.zip 
rm wikitext-103-v1.zip 
mv wikitext-103 data


##################################### 
###### Train n-gram model 
#################################### 

models/kenlm/build/bin/lmplz \
  -o 5 \
  --discount_fallback \
  < data/processed/wikitext-103/train.txt \
  > data/outputs/kenlm/wiki103-5gram.arpa


# After having changed the tokenizer
# gpt2
# -o 5: order of the language model to estimate
models/kenlm/build/bin/lmplz \
  -o 5 \
  --discount_fallback \
  < data/processed/wikitext-103/tokenized/train_tokenized_gpt2.txt \
  > data/outputs/kenlm/wiki103-5gram-gpt2.arpa

# pythia
models/kenlm/build/bin/lmplz \
  -o 5 \  
  --discount_fallback \
  < data/processed/wikitext-103/tokenized/train_tokenized_pythia.txt \
  > data/outputs/kenlm/wiki103-5gram-pythia.arpa


    #Check the results 
    cd data/outputs/kenlm/

    less model.arpa # Page through 
    grep -A5 "\\data\\" model.arpa # Find the n-gram summary 
    grep "^\\\\" model.arpa # List all section headers 
    awk '{printf "%10s %-20s %s\n", $1, $2, $3}' model.arpa | less # pretty-print 

    # Inspect specific n-grams 
    sed -n '/\\2-grams:/,/\\3-grams:/p' model.arpa | head # Check bigram variability 
    grep -w "hello" model.arpa # Search for a word 

    # Check file size 
    ls -lh model.arpa 

    # Sanity checks 
    grep " the United" model.arpa | head # Check if trigram probs differ 
    echo "scale=6; l(1/24441)/l(10)" | bc -l # Confirm uniform unigram math




#####################################
###### Compile the binary format for faster querying
#####################################

# Build the binary format from the ARPA file (compiled KenLM binary)
models/kenlm/build/bin/build_binary \
  data/outputs/kenlm/wiki103-5gram.arpa \
  data/outputs/kenlm/wiki103-5gram.bin

# Sanity check
echo "the United States" | \
models/kenlm/build/bin/query data/outputs/kenlm/wiki103-5gram.bin



# OR after having changed tokenizer
# gpt2
models/kenlm/build/bin/build_binary \
  data/outputs/kenlm/wiki103-5gram-gpt2.arpa \
  data/outputs/kenlm/wiki103-5gram-gpt2.bin

# pythia
models/kenlm/build/bin/build_binary \
  data/outputs/kenlm/wiki103-5gram-pythia.arpa \
  data/outputs/kenlm/wiki103-5gram-pythia.bin



