#!/bin/bash

docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Status}}" > containers.txt