#include "Money.h"

#include <string>

Money::Money() {
}

Money::Money(long r, unsigned char k) {
    ruble = r;
    kopech = k;
}

Money::~Money() {
}

void Money::set_ruble(long r) {
    ruble = r;
}

void Money::set_kopech(unsigned char k) {
    ruble += k / 100;
    kopech = k % 100;
}

long Money::get_ruble() {
    return ruble;
}

unsigned char Money::get_kopech() {
    return kopech;
}

std::string Money::to_string() {
    return std::to_string(ruble) + "," + std::to_string(kopech);
}

Money Money::add(Money m) {
    long r = ruble + m.ruble;
    r += (kopech+m.kopech) / 100;
    unsigned char k = (kopech+m.kopech) % 100;
    return Money(r, k);
}

Money Money::sub(Money m) {
    return Money(abs(ruble-m.ruble), abs(kopech-m.kopech));
}

Money Money::mul(Money m) {
    double a = ruble + (((double) kopech) / 100);
    double b = m.ruble + (((double) m.kopech) / 100);
    double c = a * b; 
    return Money((long) c, (unsigned char) ((c - ((long) c)) * 100));
}

Money Money::mul(double v) {
    double a = ruble + (((double) kopech) / 100);
    double c = a * v;
    return Money((long) c, (unsigned char) ((c - ((long) c)) * 100));
}

Money Money::div(Money m) {
    double a = ruble + (((double) kopech) / 100);
    double b = m.ruble + (((double) m.kopech) / 100);
    double c = a / b;
    return Money((long) c, (unsigned char) ((c - ((long) c)) * 100));
}

Money Money::div(double v) {
    double a = ruble + (((double) kopech) / 100);
    double c = a / v;
    return Money((long) c, (unsigned char) ((c - ((long) c)) * 100));
}

bool Money::equ(Money m) {
    return ((ruble == m.ruble) && (kopech == m.kopech));
}
