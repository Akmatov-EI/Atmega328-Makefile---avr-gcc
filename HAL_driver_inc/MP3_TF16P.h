#include <avr/io.h>
#ifndef MP3_TF16P_H_
#define MP3_TF16P_H_

#define Start_Byte 0x7E
#define Version_Byte 0xFF
#define Command_Length 0x06
#define End_Byte 0xEF
#define Acknowledge 0x00


void PlayMusic(uint8_t number);
void stopPlayback();
void pausePlayback();
void setVolume(unsigned char volume);

#endif