from .command import Command
from ..util.class_register import register_class
from ..config.conf import _config, _mesh
from ..util.script_path import script_dir


@register_class
class Resilience(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--all', action='store_true')
        self.parser.add_argument('--circuit-breaker', action='store_true')
        self.parser.add_argument('--circuit-breaker-bulkhead-replica', action='store_true')
        self.parser.add_argument('--latency', action='store_true')
        self.parser.add_argument('--retry', action='store_true')
        self.parser.add_argument('--error-injection-partition', action='store_true')
        self.parser.add_argument('--error-injection-loss', action='store_true')
        self.parser.add_argument('--replica-fail-bulkhead', action='store_true')
        self.parser.add_argument('--pod-kill', action='store_true')        
    
    def execute(self, args):
        if args.all:
            self.run_all()
        if args.circuit_breaker:
            self.circuit_breaker()
        if args.circuit_breaker_bulkhead_replica:
            self.circuit_breaker_bulkhead_replica()
        if args.latency:
            self.latency()
        if args.retry:
            self.retry()
        if args.error_injection_partition:
            self.error_injection_partition()
        if args.error_injection_loss:
            self.error_injection_loss()
        if args.pod_kill:
            self.pod_kill()
        if args.replica_fail_bulkhead:
            self.replica_fail_bulkhead()       

    def run_all(self):
        print("[CLI]: Running resilience all..")
        for experiment in _config.config.resilience.all.experiments:            
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration, experiment.latency]
            Command.run_experiment(self, "resilience", "resilience-all", arguments)

    def circuit_breaker(self):
        print("[CLI]: Running resilience circuit-breaker..")
        for experiment in _config.config.resilience.circuit_breaker.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.circuit_breaker_bulkhead.ejection_time, experiment.circuit_breaker_bulkhead.tripping_time, experiment.circuit_breaker_bulkhead.trips_every, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-circuit-breaker", arguments)        

    def circuit_breaker_bulkhead_replica(self):
        print("[CLI]: Running resilience circuit-breaker-bulkhead-replica..")
        for experiment in _config.config.resilience.circuit_breaker_bulkhead_replica.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.circuit_breaker_bulkhead.ejection_time, experiment.circuit_breaker_bulkhead.tripping_time, experiment.circuit_breaker_bulkhead.trips_every, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration, experiment.replicas]
            Command.run_experiment(self, "resilience", "resilience-circuit-breaker-bulkhead-replica", arguments)        

    def latency(self):
        print("[CLI]: Running resilience latency..")
        for experiment in _config.config.resilience.latency.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration, experiment.latency]
            Command.run_experiment(self, "resilience", "resilience-latency", arguments)

    def retry(self):
        print("[CLI]: Running resilience retry..")
        for experiment in _config.config.resilience.retry.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, experiment.loss, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-retry", arguments)                    

    def error_injection_loss(self):
        print("[CLI]: Running resilience error-injection..")
        for experiment in _config.config.resilience.error_injection_loss.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, experiment.loss, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-error-injection-loss", arguments) 

    def error_injection_partition(self):
        print("[CLI]: Running resilience error-injection..")
        for experiment in _config.config.resilience.error_injection_partition.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-error-injection-partition", arguments) 

    def pod_kill(self):        
        print("[CLI]: Running resilience pod-kill..")
        for experiment in _config.config.resilience.pod_kill.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-pod-kill", arguments) 

    def replica_fail_bulkhead(self):
        print("[CLI]: Running resilience replica-fail..")
        for experiment in _config.config.resilience.replica_fail_bulkhead.experiments:
            arguments = [experiment.name, experiment.circuit_breaker_bulkhead.enabled, experiment.retry, experiment.timeout, script_dir, _mesh, experiment.duration]
            Command.run_experiment(self, "resilience", "resilience-replica-fail-bulkhead", arguments) 

 