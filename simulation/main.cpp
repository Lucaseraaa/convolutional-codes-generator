#include <iostream>
#include "ConvolutionalCodesGenerator.h"

using namespace std;

int main(){
    ConvolutionalCodesGenerator cnv = ConvolutionalCodesGenerator();

    cout << "NEXT: " << cnv.next(1) << endl;

}