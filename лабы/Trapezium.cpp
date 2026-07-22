#include "Trapezium.h"

Trapezium::Trapezium() : Figure() {
	b = new double(0.0);
	l1 = new double(0.0);
	l2 = new double(0.0);
	h = new double(0.0);
}

Trapezium::Trapezium(double _a, double _b, double _l1, double _l2, double _h) : Figure(_a) {
	b = new double(_b);
	l1 = new double(_l1);
	l2 = new double(_l2);
	h = new double(_h);
}

Trapezium::Trapezium(const Trapezium& oth_trap) : Figure(oth_trap)
{
	*b = *oth_trap.b;
	*l1 = *oth_trap.l1;
	*l2 = *oth_trap.l2;
	*h = *oth_trap.h;
}

Trapezium::~Trapezium()
{
	delete b;
	delete l1;
	delete l2;
	delete h;
}

Trapezium& Trapezium::operator=(const Trapezium& oth_trap)
{
	if (this != &oth_trap) {
		Figure::operator=(oth_trap);
		*b = *oth_trap.b;
		*l1 = *oth_trap.l1;
		*l2 = *oth_trap.l2;
		*h = *oth_trap.h;
	}
	return *this;
}

void Trapezium::set_a(double _a)
{
	Figure::set_a(_a);
}

void Trapezium::set_b(double _b)
{
	*b = _b;
}

void Trapezium::set_l1(double _l1)
{
	*l1 = _l1;
}

void Trapezium::set_l2(double _l2)
{
	*l2 = _l2;
}

void Trapezium::set_h(double _h)
{
	*h = _h;
}

double Trapezium::get_a()
{
	return Figure::get_a();
}

double Trapezium::get_b()
{
	return *b;
}

double Trapezium::get_l1()
{
	return *l1;
}

double Trapezium::get_l2()
{
	return *l2;
}

double Trapezium::get_h()
{
	return *h;
}

double Trapezium::ComputePerimetr()
{
	return *a + *b + *l1 + *l2;
}

double Trapezium::ComputeArea()
{
	return (*a + *b) * (*h) / 2;
}

string Trapezium::toString()
{
	return "Side 1: " + to_string(*a) + ", Side 2: " + to_string(*l2) + ", Side 3: " + to_string(*b) + ", Side 4: " + to_string(*l1) + ", Height: " + to_string(*h);
}

ostream& operator<<(ostream& out, Trapezium& my_trap)
{
	return out << my_trap.toString() << endl;
}

istream& operator>>(istream& in, Trapezium& my_trap)
{
	double _a, _b, _l1, _l2, _h;
	in >> _a >> _b >> _l1 >> _l2 >> _h;
	if (in) {
		my_trap.set_a(_a);
		my_trap.set_b(_b);
		my_trap.set_l1(_l1);
		my_trap.set_l2(_l2);
		my_trap.set_h(_h);
	}
	return in;
}
