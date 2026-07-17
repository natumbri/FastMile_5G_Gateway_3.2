#ifndef _RACC_API_H_
#define _RACC_API_H_

//int raccess_handleCommand(const char *jsonReq, char **jsonResp);
int raccess_handleCommand(unsigned char *jsonReq, unsigned char **jsonResp);
int raccess_handleWhitelistCommand(unsigned char *jsonReq, int reqLen,unsigned char **jsonResp, int *respLen);
#endif
