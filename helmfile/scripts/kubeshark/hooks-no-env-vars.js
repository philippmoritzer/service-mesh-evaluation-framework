function onItemCaptured(data) {
    if (data.protocol.name !== "grpc" && data.response.content === undefined) return;  // ignore non-HTTP traffic
    vendor.influxdb(
      "http://influxdb2.observability.svc.cluster.local",
      "admin",
      "influxdata",                            // Organization
      "default",                         // Bucket
      "responses" ,                       // Measurement
      {
        latency:    data.elapsedTime,
        status:     data.response.status,
        body:       data.response.content.text
      },                                        // Key-Value Metrics
      {
        service:    data.dst.name,
        path:       data.request.path,
        namespace:  data.namespace
      }                                         // Key-Value Tags
    );
  }