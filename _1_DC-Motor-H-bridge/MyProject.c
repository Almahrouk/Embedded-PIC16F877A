sbit MTR_1 at PORTC.B0;
sbit MTR_2 at PORTC.B1;
sbit EN at PORTC.B2;

sbit SW at PORTD.B0;

void main() {
     TRISC.RC0 = 0;
     TRISC.RC1 = 0;
     TRISC.RC2 = 0;               // PORT C: PIN RC2 -> OUTPUT
     TRISC.RD0 = 1;               // PORT D: PIN RD0 -> INPUT
     EN = 0;                      // CLEAR EN PIN
     MTR_1 = 0;                   // CLEAR MTR_1 PIN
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