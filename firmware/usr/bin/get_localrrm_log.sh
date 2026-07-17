#!/bin/sh

echo "------------------- Get LocalRRM Log -------------------"

echo "************** Get Controller Config file **************"
cat /etc/localrrm/ai-configs.conf

echo "************** Get agent Config file **************"
cat /etc/localrrm/agent_scan.conf

echo "************** Get Controller historychan file **************"
cat /tmp/historychan.txt

echo "************** Get Controller old historychan file **************"
cat /tmp/historychan.txt.old

echo "************** Get Controller historychop file **************"
cat /tmp/historychop.txt

echo "************** Get Controller old historychop file **************"
cat /tmp/historychop.txt.old

echo "************** Get Controller log file **************"
cat /tmp/ai_controller.log

echo "************** Get Controller olg log file **************"
cat /tmp/ai_controller.log.old

echo "************** Get agent log file **************"
cat /tmp/ai-agent.log

echo "************** Get agent old log file **************"
cat /tmp/ai-agent.log.old

echo "************** Get agent init log file **************"
cat /tmp/ai-agent-init.log

echo "************** Get agent acs_report_ath0 log file **************"
cat /tmp/acs_report_ath0.txt

echo "************** Get agent acs_report_ath1 log file **************"
cat /tmp/acs_report_ath1.txt

echo "************** Get agent acs_report_ath2 log file **************"
cat /tmp/acs_report_ath2.txt




