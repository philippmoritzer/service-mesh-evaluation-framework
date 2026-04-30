FROM openjdk:11-jdk

ARG JMETER_VERSION="5.4.1"
ENV JMETER_HOME /opt/apache-jmeter-${JMETER_VERSION}
ENV JMETER_BIN  ${JMETER_HOME}/bin
ENV JMETER_DOWNLOAD_URL  https://archive.apache.org/dist/jmeter/binaries/apache-jmeter-${JMETER_VERSION}.tgz

RUN apt-get update && \
    apt-get install -y unzip curl bash && \
    rm -rf /var/lib/apt/lists/*


RUN mkdir -p /tmp/dependencies  \
    && curl -L --silent ${JMETER_DOWNLOAD_URL} >  /tmp/dependencies/apache-jmeter-${JMETER_VERSION}.tgz  \
    && mkdir -p /opt  \
    && tar -xzf /tmp/dependencies/apache-jmeter-${JMETER_VERSION}.tgz -C /opt  \
    && rm -rf /tmp/dependencies

RUN curl -L --silent https://jmeter-plugins.org/get/ > ${JMETER_HOME}/lib/ext/jmeter-plugins-manager.jar \
    && curl -L --silent https://repo1.maven.org/maven2/kg/apc/cmdrunner/2.3/cmdrunner-2.3.jar > ${JMETER_HOME}/lib/cmdrunner-2.3.jar \
    && java -cp ${JMETER_HOME}/lib/ext/jmeter-plugins-manager.jar org.jmeterplugins.repository.PluginManagerCMDInstaller

#RUN ${JMETER_BIN}/PluginsManagerCMD.sh install jmeter-grpc-request=1.2.6
COPY ./jmeter-grpc-request.jar ${JMETER_HOME}/lib/ext/
RUN keytool -genkey -keyalg RSA -alias rmi -keystore ${JMETER_BIN}/rmi_keystore.jks -storepass changeit -validity 360 -keysize 2048 -noprompt -dname "CN=localhost, OU=Test, O=Test, L=Test, S=Test, C=US"
RUN chmod 644 ${JMETER_BIN}/rmi_keystore.jks

ENV PATH $PATH:$JMETER_BIN

WORKDIR ${JMETER_BIN}
RUN mkdir ${JMETER_HOME}/proto && mkdir ${JMETER_HOME}/scripts && mkdir ${JMETER_HOME}/googleapis
COPY ./proto/demo.proto ${JMETER_HOME}/proto/
COPY ./scripts/* ${JMETER_HOME}/scripts/

EXPOSE 1099

CMD ["jmeter-server", "-Djava.rmi.server.hostname=0.0.0.0"]
