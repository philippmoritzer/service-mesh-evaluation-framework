#!/bin/bash

python3 setup.py sdist
pip3 install dist/evaluation-framework-0.1.tar.gz --no-cache-dir