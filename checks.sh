#!/bin/bash
# Проверки уровня 8, запускаются с домашнего компьютера
JUMP=lera@89.169.158.198
ALB=http://84.201.173.244
REQ="for i in \$(seq 10); do curl -sS -m 5 $ALB; done"

# 1. Отвечают обе ВМ
ssh $JUMP "$REQ"
# 2. Отказ vm-1
ssh -J $JUMP lera@vm-1 'sudo systemctl stop web'
sleep 20
ssh $JUMP "$REQ"
# 3. Прямой доступ закрыт (ожидается таймаут)
ssh $JUMP 'hostname; getent hosts vm-2; curl -sS -m 5 http://vm-2'
