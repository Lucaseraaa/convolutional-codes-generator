# convolutional-codes-generator
Project course of Electronics and Communications System (MsC Computer Engineering, Unipi).

## Requirements
The project requirements are described [here](docs/requirements.pdf)

## C++ part
The `simulation/` foler is used to simulate (in software, cpp) the behavior of the convolutional codes generator. 
To compile run this command:
```bash
g++ main.cpp ConvolutionalCodesGenerator.cpp -o main
``` 

to run, this command
```bash
./main [random bit string]
```