from .command import Command
from ..util.class_register import register_class
from ..util.script_path import script_dir, current_dir
import subprocess
import os
from ..config.conf import local_context, remote_context

@register_class
class SetContext(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--env', choices=['local', 'remote'])
    
    def execute(self, args):
        if args.env:
            self.set_context(args.env)

    def set_context(self, env):
        script = os.path.join(script_dir, 'context/set-context.sh')
        print(local_context)
        print(remote_context)
        subprocess.run(['bash', script, env, local_context, remote_context], check=True)