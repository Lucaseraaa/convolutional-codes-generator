#include "ConvolutionalCodesGenerator.h"

/**
 * Constructor of the class
 * 
 * This method setup the buffer values
 */
ConvolutionalCodesGenerator::ConvolutionalCodesGenerator(){

    this->reset();
    this->resetStream();

}

void ConvolutionalCodesGenerator::resetStream(){

    this->streamCount = 0;
    this->aStream = 0;
    this->cStream = 0;

}

bool ConvolutionalCodesGenerator::getBit(u_int16_t buf, int i) const {
    return ((buf >> i) & 1u) != 0;
}

bool ConvolutionalCodesGenerator::getBit(u_int64_t buf, int i) const {
    return ((buf >> i) & 1u) != 0;
}

/**
 * Method that reset the buffer memory to 0
 */
void ConvolutionalCodesGenerator::reset(){
    this->aBuffer = 0;
    this->cBuffer = 0;
}

void ConvolutionalCodesGenerator::setBit(u_int16_t& buf, int i, bool value) {
    buf = static_cast<u_int16_t>(buf << 1);

    if (value) {
        buf |= static_cast<u_int16_t>(1u << i);
    } else {
        buf &= static_cast<u_int16_t>(~(1u << i));
    }
}

void ConvolutionalCodesGenerator::setBit(u_int64_t& buf, int i, bool value) {
    buf = static_cast<u_int64_t>(buf << 1);

    if (value) {
        buf |= static_cast<u_int64_t>(1u << i);
    } else {
        buf &= static_cast<u_int64_t>(~(1u << i));
    }
}

/**
 * Method that generate the new output based on the input
 */
bool ConvolutionalCodesGenerator::next(bool a_k){

    bool c_k = this->getBit(this->cBuffer, 7) ^ this->getBit(this->cBuffer, 9) ^ a_k ^ this->getBit(this->aBuffer, 2) ^ this->getBit(this->aBuffer, 3);

    cout << "C_K output: " << c_k << endl;
    this->setBit(this->aBuffer, 0, a_k);
    this->setBit(this->cBuffer, 0, c_k);

    // Set stream 
    if (this->streamCount < 64){
        this->setBit(this->aStream, 0, a_k);
        this->setBit(this->cStream, 0, c_k);
        this->streamCount++;
    }else{
        cout << "End of stream";
    }
    

    return c_k;

}

/**
 * Operator used to subscribe cout and print the value of the SHIFT REGISTER
 */
ostream& operator<<(ostream& os, const ConvolutionalCodesGenerator& gen) {
    os << "aBuffer (6..0): ";
    for (int i = 6; i >= 0; --i) {
        os << gen.getBit(gen.aBuffer, i);
    }

    os << " | cBuffer (11..0): ";
    for (int i = 11; i >= 0; --i) {
        os << gen.getBit(gen.cBuffer, i);
    }

    return os;
}

void ConvolutionalCodesGenerator::showStream(){

    cout << "A stream: [";
    for (int i = this->streamCount-1; i >= 0; --i) {
        cout << this->getBit(this->aStream, i);
    }
    cout << "]\n";

    cout << "C stream: [";
    for (int i = this->streamCount-1; i >= 0; --i) {
        cout << this->getBit(this->cStream, i);
    }
    cout << "]\n";

}