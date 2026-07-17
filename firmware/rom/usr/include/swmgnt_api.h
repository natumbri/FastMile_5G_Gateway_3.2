/*
 * =====================================================================================
 *
 *       Filename:  swmgnt_api.h
 *
 *    Description:  
 *
 *        Version:  1.0
 *        Created:  08/25/2018 01:09:45 PM
 *       Revision:  none
 *       Compiler:  gcc
 *
 *         Author:  xianminj (), Xianming.Jiang@alcatel-sbell.com.cn
 *   Organization:  
 *
 * =====================================================================================
 */

#ifndef	_SWMGNT_API_H
#define _SWMGNT_API_H

#include<stdint.h>

#ifndef CHAR
typedef char       CHAR;
#endif

#ifndef UINT8
typedef uint8_t    UINT8;
#endif

/*! This is to indicate IN parameter, This for documentation Purpose   */
#define IN 

/*! This is to indicate OUT parameter, This for documentation Purpose   */
#define OUT

#define DATA_BUFF 2048
typedef struct BeaconJsonText
{
    char data[DATA_BUFF];
}BeaconJsonText;

typedef enum
{
  OTA_RECONNECTBUE,
  OTA_CRC_CHECKFAILED,
  OTA_ACTIVATION_COMPLETE,
  OTA_ACTIVATION_FAILED,
  OTA_FLASH_WRITE_FAILED,
  OTA_COMMIT_FAILED,
  OTA_COMMIT_SUCCESS,
  OTA_DOWNLOAD_TIMEOUT
}NwaSwmgntEvent;

typedef struct
{
    NwaSwmgntEvent eventType;
}NwaSwmgntEventInfo_T;

//0: success, others: fail
int swmgnt_getAllBeacons(BeaconJsonText *text);
int swmgnt_getSwDownloadStatus(BeaconJsonText *text);
int nwa_getSwDownloadStatus(CHAR OUT *jsonData);
int nwa_notifyotaSwUpdate(UINT8  method,CHAR IN *jsonData);
int nwa_notifySwmgntEvent(NwaSwmgntEventInfo_T IN nwaswmgmtEvent);

#endif
