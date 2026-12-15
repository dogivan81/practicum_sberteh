#!/bin/bash

docker build -t "$1/hw_sber:1.0" .
docker push "$1/hw_sber:1.0"