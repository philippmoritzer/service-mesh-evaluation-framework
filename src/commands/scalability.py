from .command import Command
from ..util.class_register import register_class
from ..config.conf import _config
from ..util.script_path import script_dir

@register_class
class Scalability(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--vertical', action='store_true')        
        self.parser.add_argument('--horizontal', action='store_true')
        self.parser.add_argument('--pod-startup', action='store_true')
    
    def execute(self, args):
        if args.vertical:
            self.vertical()
        if args.horizontal:
            self.horizontal()
        if args.pod_startup:
            self.pod_startup()

    def vertical(self):
        print("[CLI]: Running scalability vertical..")
        for experiment in _config.config.scalability.vertical.experiments:
            arguments = [experiment.name, experiment.duration, experiment.cpu, experiment.memory, experiment.threads, experiment.requests_per_seconds, script_dir]
            Command.run_experiment(self, "scalability", "scalability-vertical", arguments)

    def horizontal(self):
        print("[CLI]: Running scalability horizontal..")
        for experiment in _config.config.scalability.horizontal.experiments:
            arguments = [experiment.name, experiment.duration, experiment.replicas, experiment.threads, experiment.requests_per_seconds, script_dir]
            Command.run_experiment(self, "scalability", "scalability-horizontal", arguments)
    
    def pod_startup(self):
        print("[CLI]: Running scalability pod startup..")
        for experiment in _config.config.scalability.pod_startup.experiments:
            arguments = [experiment.name, experiment.duration, experiment.cpu, experiment.memory, experiment.replicas, script_dir]
            Command.run_experiment(self, "scalability", "scalability-pod-startup", arguments)