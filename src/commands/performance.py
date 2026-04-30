from .command import Command
from ..util.class_register import register_class
from ..config.conf import _config
from ..util.script_path import script_dir



@register_class
class Performance(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--all', action='store_true')
        self.parser.add_argument('--pod-startup', action='store_true')

    def execute(self, args):
        if args.all:
            self.run_all()
        if args.pod_startup:
            self.pod_startup()
        else:
            self.run_all()

    def run_all(self):
        print("[CLI]: Running performance all..")
        for experiment in _config.config.performance.all.experiments:
            print(experiment)        
            arguments = [experiment.name, experiment.threads, experiment.requests_per_seconds, experiment.duration]
            Command.run_experiment(self, "performance", "performance-all", arguments)
    
    def pod_startup(self):
        print("[CLI]: Running performance pod startup..")
        for experiment in _config.config.performance.pod_startup.experiments:
            print(experiment)
            arguments = [experiment.name, experiment.duration, script_dir]
            Command.run_experiment(self, "performance", "performance-pod-startup", arguments)
