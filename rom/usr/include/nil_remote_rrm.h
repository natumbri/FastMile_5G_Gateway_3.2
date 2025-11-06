#ifndef __NIL__REMOTERRM_H__
#define __NIL__REMOTERRM_H__

#ifdef __cplusplus
extern "C"
{
#endif
typedef enum
{
    NIL_RET_OK = 0,       /* Sucess case*/
    NIL_RET_ERR = -1,     /* Unhandled Error */
}NwaRRMRet;

typedef struct remote_rrm_control_msg_t
{
    unsigned char is_enable;
}remote_rrm_control_msg;

NwaRRMRet nwa_remote_rrm_contrl(remote_rrm_control_msg *ctl);

#ifdef __cplusplus
}
#endif

#endif

