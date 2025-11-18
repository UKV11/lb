.PHONY: check-uv
check-uv: ## check uv installation (errors if not ok)
	@which uv > /dev/null 2>&1 || (echo "Error: uv is not installed. Please install it before proceeding." && exit 1)
	@echo "uv is installed and ready to use."

.PHONY: run-terminal
run-terminal: check-uv ## run the terminal loop
	clear && PYTHONPATH=src uv run -m conversation_main
