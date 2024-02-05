# README
Created: Mon Jan 29 1:25\
Tutorial: "Neural Networks: Zero to Hero" by Andrej Karpathy\
Url: https://www.youtube.com/playlist?list=PLAqhIrjkxbuWI23v9cThsA9GvCAUhRvKZ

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
- https://pytorch.org/docs/stable/notes/broadcasting.html 
- https://numpy.org/doc/stable/user/basics.broadcasting.html
- https://pytorch.org/docs/stable/generated/torch.multinomial.html
- https://en.wikipedia.org/wiki/Maximum_likelihood_estimation

## Process
- Get/Harvest Wordlist
- Open and Read in Wordlist

- Create encodings
stoi(string-to-int), itos(int-to-string).

- build_dataset:\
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

- Setup g, C, WN, bN, parameters\
g is generator, C is embedding matrix, WN is weightsN, bN is biasesN,
parameters is list of all parameters.

- Setup p for each parameter.\
- `for p in parameters: p.requires_grad=True`\
- Setup learning rate\
- train model:
minibatch\
forward pass\
classification(softmax normalization)\
backward pass\
update\
track stats(extra; if needed)

- Sample from model