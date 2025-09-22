#include <avr/io.h>
#include "main.h"
#define delay(ms) _delay_ms(ms)
UartInit uart;

int main(void)
{
    uart.BoudRate = boud_9600;
    uart.ModeUart = TX;
    uart.WordLength = MODE_8BIT;
    HAL_UartInit(&uart);
    DDRB |=(1<<5);
    delay(200);
    char sayHello[10] = "Hello\n";
    while (1)
    {
        HAL_UART_Transmit_number(100);
        UART_transmit('\n');
        HAL_UART_Transmit(sayHello, 6);
        delay(200);
        PORTB ^= (1<<5);
    }
}
