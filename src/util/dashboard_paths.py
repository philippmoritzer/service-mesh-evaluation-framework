from enum import Enum 

class ServiceHost(Enum):
    PROTOCOL = "http"
    GRAFANA_HOST = "localhost"
    GRAFANA_PORT = "<port>"
class DashboardPathUid(Enum):    
    OBSERVABILITY = "aa35ccee-5f57-4cbd-99a3-e52ffc7e9982"
    PERFORMANCE = "d707e116-2702-4e04-90ec-410cd22bfbe3"
    SCALABILITY = "ad3daf41-c5a6-4462-8448-4a2d5529b674"
    RESILIENCE = "fd325d6a-ca12-4918-bee6-e4689a4382fe"
    SECURITY = "f5d48435-6a9c-42a1-b666-dabefca316ad"
