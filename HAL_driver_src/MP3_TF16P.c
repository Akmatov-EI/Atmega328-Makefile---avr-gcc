#include "main.h"

void PlayMusic(uint8_t number)
{
    UART_transmit(0x7E);   // Начало кадра
    UART_transmit(0xFF);   // Версия
    UART_transmit(0x06);   // Общее число байт
    UART_transmit(0x03);   // Команда воспроизведения
    UART_transmit(number); // Номер файла (1-255)
    UART_transmit(0xEF);   // Конец кадра
}

void stopPlayback()
{
    UART_transmit(0x7E);
    UART_transmit(0xFF);
    UART_transmit(0x05);
    UART_transmit(0x16);
    UART_transmit(0xEF);
}

void pausePlayback()
{
    UART_transmit(0x7E);
    UART_transmit(0xFF);
    UART_transmit(0x05);
    UART_transmit(0x0E);
    UART_transmit(0xEF);
}

void setVolume(unsigned char volume)
{
    UART_transmit(0x7E);
    UART_transmit(0xFF);
    UART_transmit(0x06);
    UART_transmit(0x06);
    UART_transmit(volume);
    UART_transmit(0xEF);
}
