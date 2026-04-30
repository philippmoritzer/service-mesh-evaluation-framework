from .command import Command
from ..util.class_register import register_class
import subprocess
from ..config.conf import copy_edit_conf, set_default

@register_class
class Configure(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--input-file', type=str)
        self.parser.add_argument('--default', action='store_true')
    
    def execute(self, args):
        if args.input_file:
            self.process_input_file(args.input_file)
        if args.default:
            self.default()

    def process_input_file(self, file):
        copy_edit_conf(file)
        print("Configure with file: " + file)
    
    def default(self):        
        print("Configured with default configuration")
        set_default()