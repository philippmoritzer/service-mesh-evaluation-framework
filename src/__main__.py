#! /usr/bin/python3

import argparse
from  .commands import Observability, Performance, Scalability, Security, Resilience, SetContext, Configure, Deploy
from  .util.options import Options
from  .util.class_register import *
from  .util.command_factory import create_option

class SMEvalFramework:
    def __init__(self):
        self.parser = argparse.ArgumentParser(prog='smevalframework')
        self.subparsers = self.parser.add_subparsers(dest='command')

    def add_command(self, command_name, help=None):
        return self.subparsers.add_parser(command_name, help=help)

def main():
    framework = SMEvalFramework()
    subparsers = {}
    for option in Options:        
        option_subparser = create_option(framework, option.value, option.value)
        subparsers[option.value] = option_subparser
      
    args = framework.parser.parse_args()
    subparsers[args.command].execute(args)

if __name__ == "__main__":
    main()
