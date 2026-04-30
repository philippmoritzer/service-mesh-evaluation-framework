from .class_register import *

def create_option(framework, command, option_value):
    parser = framework.add_command(option_value)
    option = options_registry[command](parser)
    return option