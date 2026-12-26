# Run "make help" to see what it can do

# The directory with the audio and video files, for run
DIR ?= $(HOME)/demo

export GO_MODULE ?= github.com/clintonveterinaryclinic/transcription-fake-microphone

.PHONY: build proto run check help

build: | local-dev/proto ## Build dist/transcription-fake-microphone, for this kind of computer. Only needs Docker.
	docker build --target binary --output dist .
	@echo "Built dist/transcription-fake-microphone"

proto: | local-dev/proto ## Generate the Go code for the protos
	./local-dev/apply-proto-go.sh

run: ## Start it with the files in ~/demo, or in another directory with DIR=
	go run . "$(DIR)"

check: ## Look for mistakes and wrong formatting
	go vet ./...
	@files=$$(gofmt -l main.go src); [ -z "$$files" ] || { echo "Run gofmt -w on:"; echo "$$files"; exit 1; }

help: ## Show this list
	@awk -F ':.*## ' '/^[a-z-]+:.*## / { printf "  make %-12s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

local-dev/proto:
	@echo "There are no protos. Run: git submodule update --init" >&2; exit 1
