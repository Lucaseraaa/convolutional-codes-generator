#include "ConvolutionalCodesGenerator.h"

/**
 * Constructor of the class
 * 
 * This method setup the buffer values
 */
ConvolutionalCodesGenerator::ConvolutionalCodesGenerator(){

    this->reset();

}


bool ConvolutionalCodesGenerator::getBit(u_int16_t buf, int i) const {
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
/**
 * Method that generate the new output based on the input
 */
bool ConvolutionalCodesGenerator::next(bool a_k){

    bool c_k = this->getBit(this->cBuffer, 8) ^ this->getBit(this->cBuffer, 10) ^ a_k ^ this->getBit(this->aBuffer, 3) ^ this->getBit(this->aBuffer, 4);

    cout << "VALORE DI ck: " << c_k << endl;
    this->setBit(this->aBuffer, 0, a_k);
    this->setBit(this->cBuffer, 0, c_k);

    return c_k;

}

/**
 * Operator used to subscribe cout and print the value of the SHIFT REGISTER
 */
ostream& operator<<(ostream& os, const ConvolutionalCodesGenerator& gen) {
    os << "aBuffer (15..0): ";
    for (int i = 15; i >= 0; --i) {
        os << gen.getBit(gen.aBuffer, i);
    }

    os << " | cBuffer (15..0): ";
    for (int i = 15; i >= 0; --i) {
        os << gen.getBit(gen.cBuffer, i);
    }

    return os;
}