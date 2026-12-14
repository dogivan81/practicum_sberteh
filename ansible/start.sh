#!/bin/bash

cd /opt/hw_sber

nohup python3 __main__.py > app.log 2>&1 &
echo $! > app.pid