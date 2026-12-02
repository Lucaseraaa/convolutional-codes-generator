#include <iostream>
#include <string>
#include "ConvolutionalCodesGenerator.h"

using namespace std;

int main() {
    string bits;
    cout << "Inserisci la sequenza di bit (es. 11101): ";
    cin >> bits;

    ConvolutionalCodesGenerator cnv;

    for (size_t k = 0; k < bits.size(); ++k) {
        char ch = bits[k];
        if (ch != '0' && ch != '1') {
            cerr << "Carattere non valido ignorato: '" << ch << "'" << endl;
            continue;
        }

        bool a_k = (ch == '1');
        bool c_k = cnv.next(a_k);

        cout << "Step " << k << " | a: " << a_k << " | c: " << c_k << " | " << cnv << endl;
    }

    cnv.showStream();

    return 0;
}