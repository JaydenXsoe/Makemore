# README

Created: Mon Jan 29 1:25\
Tutorial: "Neural Networks: Zero to Hero" by Andrej Karpathy\
Url: [Andrej Karpathy - Neural Networks: Zero to Hero](https://www.youtube.com/playlist?list=PLAqhIrjkxbuWI23v9cThsA9GvCAUhRvKZ)

## Package Installation

When setting up venv, make sure to use /usr/bin/python3, current versions differ between base system "/usr/bin/python3" install and local "/usr/local/bin/python3" install.

This causes conflicts for macos where torch package did not have a wheel for installation.

Setup venv cmd:
`/usr/bin/python3 -m venv ../directory`

## Jupyter Notebooks

The succession of the notebooks indicate different stages of refinement and code maturity as per Andrej's tutorial.

dev = Explores the bigram and gradient NN models respectively.\
mlp = Explores the multi-layer perceptron.

## Documentation

- [PyTorch - Broadcasting](https://pytorch.org/docs/stable/notes/broadcasting.html)
- [Numpy - Broadcasting](https://numpy.org/doc/stable/user/basics.broadcasting.html)
- [PyTorch - Multinomial](https://pytorch.org/docs/stable/generated/torch.multinomial.html)
- [Wikipedia - Maximum Likelihood](https://en.wikipedia.org/wiki/Maximum_likelihood_estimation)

## Process

### Prep Dataset

- Get/Harvest Wordlist
- Open and Read in Wordlist

### Create Encodings

- stoi(string-to-int), itos(int-to-string).

### Build Dataset

- Create the build_dataset function:\
Setup block_size.\
Create empty lists for context char(X), expected char(Y).\
Create a context to determine progression of chars to expect.\
`context = [0] * block_size` -> padding(pad context space).\
Create ix = int of current char.\
Sign end of word with "." -> `for ch in w + '.':`\
Populate lists:\
`X.append(context)`\
`Y.append(ix)`\
Update context -> `context = context[1:] + [ix] # crop first add next`\
After loop:\
Create Tensors for X,Y\
Return X,Y

### Create Dataset Splits

- Sample random words from wordlist:\
`import random; random.seed(42); random.shuffle(words)`\
Create dataset splits for X,Y.\
tr = training, dev = validaton, te = testing\
determine split percentages(80,10,10):\
`n1 =  int(0.8 * len(words)); n2 =  int(0.9 * len(words))`\
create split sets (uses X without Y for showcase):\
`Xtr = build_dataset(words[:n1])`\
`Xdev = build_dataset(words[n1:n2])`\
`Xte = build_dataset(words[n2:])`

### Setup Generator, Input Neurons, and Hidden Neurons

- Setup g, C, WN, bN, parameters\
- C is embedding table, currently cannot fully understand, so view [Google Lecture - Embeddings](https://developers.google.com/machine-learning/crash-course/embeddings/video-lecture)
For embeddings table visualized check the dev-1.ipynb block 10. NOTE: The more times the notebook is run, the more times the block N space will increment itself.\
- g is generator, C is embedding matrix, WN is weightsN, bN is biasesN,
parameters is list of all parameters.\
- Setup torch grad `for p in parameters: p.requires_grad=True`\
- Setup learning rate\

### Train Model

- Setup components for training on dataset:\
minibatch `ix = torch.randint(0, X.shape[0], (32,))`\
This basically indexes from dataset to create minibatches to train on.\
forward pass `emb = C[X[ix]]; h = torch.tanh(emb.view(-1, ))`\
h is activation function,.
classification(softmax normalization and nll)\
backward pass (setup grads)\
update (using learning rate)\
track stats(extra; if needed)

### Sample From Model

- Setup components for sampling from model:\
setup generator atleast for ipynb (reproducibility)\
setup block_size (for?)\
for loop for total names outputted\
create `out = []` to store list of names\
setup context\
while loop:\
*PURPOSE create words by assembling individual ints of chars.\
setup emb, h(activation function), logits, probs(nll), ix(int for ch),\
update context,\
append ix to out,\
if cond ix == 0 --> End of word, break and repeat for rest of names.

## Notes

To understand Tensor shapes and the interactions between the weights(inputs) and biases(gradients):\
(1,5) # input layer\
1 row  ..... columns\
(2,5) # hidden W1\
1 row  ..... columns\
2 rows ..... columns\
(5)   # hidden b1 -> Tensor gets broadcasted for arithmetic -> (1,5)\
1 row  ..... columns

See [NN-Visualized.pages](./NN-Visualized.pages) for a diagram.\
Will need macos and pages to view document.

## Thought Org

For lesson topics per video see Overview.md.
