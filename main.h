#ifndef MAIN_H_
#define MAIN_H_
#include <avr/io.h>
#include <util/delay.h>
#include <avr/interrupt.h>
#include "HAL_driver_inc/GPIO.h"
#include "HAL_driver_inc/ADC.h"
#include "HAL_driver_inc/UART.h"
#include "HAL_driver_inc/I2c.h"
#include "HAL_driver_inc/MP3_TF16P.h"
void Timer0_Init(void);
uint32_t HAL_GetTick();

#endif