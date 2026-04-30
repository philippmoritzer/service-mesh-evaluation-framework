from .command import Command
from ..util.class_register import register_class
from ..config.conf import _config
from ..util.script_path import script_dir

@register_class
class Observability(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--all', action='store_true')
    
    def execute(self, args):
        print(args)
        if args.all:
            self.run_all()
        else:
            self.run_all()
            
    def run_all(self):
        print("[CLI]: Running observability all")
        for experiment in _config.config.observability.all.experiments:            
            arguments = [experiment.name, experiment.duration, script_dir]
            Command.run_experiment(self, "observability", "observability-all", arguments)
    