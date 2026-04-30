#! /bin/bash
nerdctl build -t philippmoritzer/jmeter-grpc:latest .
nerdctl push philippmoritzer/jmeter-grpc:latest