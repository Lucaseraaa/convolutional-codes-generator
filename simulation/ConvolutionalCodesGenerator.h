#ifndef CONVOLUTIONAL_CODES_GENERATOR_H
#define CONVOLUTIONAL_CODES_GENERATOR_H

#include <iostream>

using namespace std;

/**
 * Class used to predict the behavoir of the convolutional codes generator
 */
class ConvolutionalCodesGenerator{

    private:

        // input a buffer
        u_int16_t aBuffer;

        // output c buffer
        u_int16_t cBuffer;

        bool getBit(u_int16_t buf, int i) const;
    
    public:

        ConvolutionalCodesGenerator();
        void reset();
        bool next(bool a_k);
        void setBit(u_int16_t& buf, int i, bool value);
        friend ostream& operator<<(ostream& os, const ConvolutionalCodesGenerator& gen);


};

#endif