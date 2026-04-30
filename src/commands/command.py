from abc import ABC, abstractmethod
from ..util.script_path import script_dir
from ..util.dashboard_paths import ServiceHost, DashboardPathUid
import os 
import subprocess
import time
from ..config.conf import load_config


class Command(ABC):
    def __init__(self, parser):
        self.parser = parser
    
    @abstractmethod
    def execute(self, args):
        pass

    def run_experiment(self, type, script_name, arguments):
        load_config()
        script = os.path.join(script_dir, '{}/{}.sh'.format(type, script_name))
        start_time = round(time.time() * 1000)
        command = ['bash', script] + [str(arg) for arg in arguments]
        subprocess.run(command)
        end_time = round(time.time() * 1000)
        dashboard_path = "{}://{}:{}/d/{}/{}?orgId=1&from={}&to={}".format(
            ServiceHost.PROTOCOL.value,
            ServiceHost.GRAFANA_HOST.value,
            ServiceHost.GRAFANA_PORT.value,
            self.get_dashboard_path_value(type),
            type,            
            start_time,
            end_time)
        print("Access the results here: " + dashboard_path)
        

    def get_dashboard_path_value(self, type):
        if type == 'performance':
            return DashboardPathUid.PERFORMANCE.value
        if type == 'observability':
            return DashboardPathUid.OBSERVABILITY.value
        if type == 'scalability':
            return DashboardPathUid.SCALABILITY.value
        if type == 'security':
            return DashboardPathUid.SECURITY.value
        if type == 'resilience':
            return DashboardPathUid.RESILIENCE.value
