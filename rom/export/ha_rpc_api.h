#ifndef _HA_RPC_API_H_
#define _HA_RPC_API_H_

#define MAX_FILE_PATH_SIZE 64
#define MAX_LOG_TYPE_SIZE 32
#define UNUSED(x) (void)(x)
#define MAX_VALUE_STRING_LEN 64
#define HA_MAX_MAC_STR_LEN 33
#define HA_MAX_IP_STR_LEN 16
#define HA_MAX_IPV6_STR_LEN 41
#define HA_MAX_NODE_GLOBAL_IPV6_NUM 2
#define HA_MAX_HOST_NAME_LEN 64
#define HA_MAX_DEV_FNAME_LEN 64
#define MAX_OUTPUT_LEN 1024

typedef struct {
    char logfilepath[MAX_FILE_PATH_SIZE];
    char log_type[MAX_LOG_TYPE_SIZE]; 
} HALogURLRequest_t;

typedef enum
{
    HA_RET_OK = 0,             /**< Sucess case*/
    HA_RET_ERR = -1,
}HARet;

enum {
	UCI_VALUE,
	__UCI_VALUE_MAX
};

typedef enum
{
    HA_DEV_ADDR_SOURCE_NONE = 0, /**< Default*/
    HA_DEV_ADDR_SOURCE_DHCP, /**< DHCP address source*/
    HA_DEV_ADDR_SOURCE_STATIC, /**< STATIC address source*/
    HA_DEV_ADDR_SOURCE_INVALID /**< Invalid/Wrong address source*/
}HADevAddrSource;

typedef enum
{
    HA_DEV_IF_TYPE_NONE = 0, /**< Default*/
    HA_DEV_IF_TYPE_WIFI2G = 1, /**< 2.4Ghz Interface*/
    HA_DEV_IF_TYPE_WIFI5G = 2, /**< 5Ghz Interface*/
    HA_DEV_IF_TYPE_ETH = 3, /**< Ethernet Interface*/
    HA_DEV_IF_TYPE_MAX = 4, /**< MAX number of device interface types*/
    HA_DEV_IF_TYPE_WAN = 5, /**< Wan Interface*/
    HA_DEV_IF_TYPE_INVALID /**< Invalid/Wrong interface*/
}HAInterfaceType;

typedef struct {
    char macAddress [HA_MAX_MAC_STR_LEN];
    char ipAddress [HA_MAX_IP_STR_LEN];
    char ipv6LocalAddress [HA_MAX_IPV6_STR_LEN]; 
    char ipv6_global [HA_MAX_NODE_GLOBAL_IPV6_NUM][HA_MAX_IPV6_STR_LEN];
    HADevAddrSource addressSource;
    uint32_t leaseTimeRemaining;
    HAInterfaceType ifType;
    char hostName [HA_MAX_HOST_NAME_LEN];
    char friendlyName [HA_MAX_DEV_FNAME_LEN];
}HALanDeviceInfov4v6_T;

HARet ha_sendLogToServer(HALogURLRequest_t *log_url_request);
HARet ha_createL1Session(char *reason);
HARet ha_sendTZChange(char *tz);
HARet ha_notifyLanDeviceInfov4v6(HALanDeviceInfov4v6_T* devInfov6);

#endif
