#line 1 "C:/Users/Public/Documents/Mikroelektronika/mikroC PRO for PIC/Examples/MyProject.c"
sbit MTR_1 at PORTC.B0;
sbit MTR_2 at PORTC.B1;
sbit EN at PORTC.B2;

sbit SW at PORTD.B0;

void main() {
 TRISC.RC0 = 0;
 TRISC.RC1 = 0;
 TRISC.RC2 = 0;
 TRISC.RD0 = 1;
 EN = 0;
 MTR_1 = 0;
 MTR_2 = 0;
 while(1)
 {
 EN = 1;
 if (SW)
 {
 MTR_1 = 1;
 MTR_2 = 0;
 }
 else
 {
 MTR_1 = 0;
 MTR_2 = 1;
 }
 }

}
