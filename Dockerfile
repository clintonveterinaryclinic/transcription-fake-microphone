FROM    golang:1.27.4-alpine3.24 AS build
WORKDIR /build
RUN     apk add --no-cache bash protoc protobuf-dev
RUN     go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@v1.6.2 && \
        go install google.golang.org/protobuf/cmd/protoc-gen-go@v1.36.12
COPY    . .
RUN     GO_MODULE=github.com/clintonveterinaryclinic/transcription-fake-microphone ./local-dev/apply-proto-go.sh
RUN     CGO_ENABLED=0 go build -o /app .

# Only the file, for make build
FROM    scratch AS binary
COPY    --from=build /app /transcription-fake-microphone
