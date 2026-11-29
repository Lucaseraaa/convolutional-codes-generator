#include <iostream>
#include "ConvolutionalCodesGenerator.h"

using namespace std;

int main(){

    ConvolutionalCodesGenerator cnv;

    cout << "R1: " << cnv.next(1) << endl;
    cout << "R2: " << cnv.next(1) << endl;
    cout << "R3: " << cnv.next(1) << endl;
    cout << "R4: " << cnv.next(0) << endl;
    cout << "R5: " << cnv.next(1) << endl;

    cout << cnv << endl;


}