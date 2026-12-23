FROM registry.access.redhat.com/ubi9/go-toolset:1.27.5-1797856472@sha256:cfb2dba2b18fd85e41ef3ce024700d41ae63b7c20c4d70f60fd68b34320a56cc as builder
COPY LICENSE /licenses/LICENSE
WORKDIR /build
RUN git config --global --add safe.directory /build
COPY . .
RUN make build

FROM builder as test
RUN make test

FROM registry.access.redhat.com/ubi9-minimal@sha256:ef035740c07083958046691de352cf88de710866187d28116e9616afb55e8215
COPY --from=builder /build/aws-resource-exporter  /bin/aws-resource-exporter

EXPOSE      9115
ENTRYPOINT  [ "/bin/aws-resource-exporter" ]
