// Code adapted [https://docs.kubeshark.co/en/integrations_influxdb, 12 August 2023]
function onItemCaptured(data) {
    if (data.protocol.name !== "grpc") return;      
    vendor.influxdb(
      env.INFLUXDB_URL,
      env.INFLUXDB_TOKEN,
      "influxdata",                      
      "default",                         
      "traffic" ,                     
      {
        body:       data.response.content.text
      },                                        
      {
        service:    data.dst.name,
        path:       data.request.path,
        namespace:  data.namespace
      }                                         
    );
  }