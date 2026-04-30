from .command import Command
from ..util.class_register import register_class
from ..util.script_path import script_dir
from ..config.conf import _config, _mesh

@register_class
class Security(Command):
    def __init__(self, parser):
        self.parser = parser
        self.parser.add_argument('--all', action='store_true')
        self.parser.add_argument('--authorization', action='store_true')
        self.parser.add_argument('--rate-limit', action='store_true')
        self.parser.add_argument('--audit-logging', action='store_true')
    
    def execute(self, args):
        if args.all:
            self.run_all()
        if args.authorization:
            self.authorization()
        if args.rate_limit:
            self.rate_limit()
        if args.audit_logging:
            self.audit_logging()

    def run_all(self):
        for experiment in _config.config.security.all.experiments:
            arguments = [experiment.name, experiment.duration, experiment.mtls, experiment.policies.allow_rule, experiment.policies.restrict_rule, experiment.rate_limit.enabled, _mesh, script_dir]
            Command.run_experiment(self, "security", "security-all", arguments)

    def authorization(self):
        for experiment in _config.config.security.authorization.experiments:
            auth_only = True 
            arguments = [experiment.name, experiment.duration, experiment.mtls, experiment.policies.allow_rule, experiment.policies.restrict_rule, experiment.rate_limit.enabled, _mesh, script_dir, auth_only]
            Command.run_experiment(self, "security", "security-authorization", arguments)

    def rate_limit(self):
        for experiment in _config.config.security.rate_limit.experiments:            
            arguments = [experiment.name, experiment.duration, experiment.mtls, experiment.policies.allow_rule, experiment.policies.restrict_rule, experiment.rate_limit.enabled, experiment.rate_limit.limit, experiment.rate_limit.threads, experiment.rate_limit.requests_per_second, _mesh, script_dir]
            Command.run_experiment(self, "security", "security-rate-limit", arguments)
    
    def audit_logging(self):
        for experiment in _config.config.security.audit_logging.experiments:
            arguments = [experiment.name, experiment.duration, experiment.mtls, experiment.policies.allow_rule, experiment.policies.restrict_rule, experiment.rate_limit.enabled, experiment.audit_logging, _mesh, script_dir]
            Command.run_experiment(self, "security", "security-audit-logging", arguments)
    