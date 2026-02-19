YEAR ?= 2025
DAY  ?= 01

PADDED_DAY := $(shell printf "%02d" $$((10\#$(DAY))))

SCAFFOLD_SCRIPT := ./scripts/scaffold.sh

.PHONY: help scaffold scaffold-python scaffold-go scaffold-rust scaffold-typescript \
        run-python run-go run-rust run-typescript run-all

help:
	@echo "Advent of Code - Multi-Language Scaffold"
	@echo ""
	@echo "Scaffolding  (YEAR and DAY are optional, default: YEAR=2025 DAY=01)"
	@echo "  make scaffold              YEAR=2025 DAY=01   Scaffold all 4 languages"
	@echo "  make scaffold-python       YEAR=2025 DAY=01   Scaffold Python only"
	@echo "  make scaffold-go           YEAR=2025 DAY=01   Scaffold Go only"
	@echo "  make scaffold-rust         YEAR=2025 DAY=01   Scaffold Rust only"
	@echo "  make scaffold-typescript   YEAR=2025 DAY=01   Scaffold TypeScript only"
	@echo ""
	@echo "Running"
	@echo "  make run-python            YEAR=2025 DAY=01   Run Python solution (uv)"
	@echo "  make run-go                YEAR=2025 DAY=01   Run Go solution"
	@echo "  make run-rust              YEAR=2025 DAY=01   Run Rust solution (cargo)"
	@echo "  make run-typescript        YEAR=2025 DAY=01   Run TypeScript solution (bun)"
	@echo "  make run-all               YEAR=2025 DAY=01   Run all 4 languages"

scaffold:
	@bash $(SCAFFOLD_SCRIPT) all $(YEAR) $(PADDED_DAY)

scaffold-python:
	@bash $(SCAFFOLD_SCRIPT) python $(YEAR) $(PADDED_DAY)

scaffold-go:
	@bash $(SCAFFOLD_SCRIPT) go $(YEAR) $(PADDED_DAY)

scaffold-rust:
	@bash $(SCAFFOLD_SCRIPT) rust $(YEAR) $(PADDED_DAY)

scaffold-typescript:
	@bash $(SCAFFOLD_SCRIPT) typescript $(YEAR) $(PADDED_DAY)

run-python:
	@echo "==> Python  $(YEAR)/day$(PADDED_DAY)"
	@cd $(YEAR)/day$(PADDED_DAY)/python && uv run solution.py

run-go:
	@echo "==> Go      $(YEAR)/day$(PADDED_DAY)"
	@cd $(YEAR)/day$(PADDED_DAY)/go && go run main.go

run-rust:
	@echo "==> Rust    $(YEAR)/day$(PADDED_DAY)"
	@cd $(YEAR)/day$(PADDED_DAY)/rust && cargo run --quiet

run-typescript:
	@echo "==> TypeScript $(YEAR)/day$(PADDED_DAY)"
	@cd $(YEAR)/day$(PADDED_DAY)/typescript && bun run solution.ts

run-all: run-python run-go run-rust run-typescript
