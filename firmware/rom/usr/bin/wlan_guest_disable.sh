#!/bin/sh
cfgcli -s InternetGatewayDevice.LANDevice.1.WLANConfiguration.$1.Enable 0
#cfgcli del InternetGatewayDevice.LANDevice.1.X_ALU_WLANForGuest.$2.
