Start-Process powershell -ArgumentList "go run cmd/scheduler/main.go --port=8081"
Start-Process powershell -ArgumentList "go run cmd/scheduler/main.go --port=8082"
Start-Process powershell -ArgumentList "go run cmd/scheduler/main.go --port=8083"

Start-Process powershell -ArgumentList "go run cmd/gateway/main.go --port=8000 --schedulers=8081,8082,8083"

Start-Process powershell -ArgumentList "go run cmd/exchange/main.go --port=2001 --normal=7001 --high=7101"

Start-Process powershell -ArgumentList "go run cmd/queue_service/main.go --port=7001 --type=normal --index=0"
Start-Process powershell -ArgumentList "go run cmd/queue_service/main.go --port=7101 --type=high --index=0"

Start-Process powershell -ArgumentList "go run cmd/coordinator/main.go --port=3000 --normal=7001 --high=7101"

Start-Process powershell -ArgumentList "go run cmd/watcher/main.go --port=9001 --exchanges=2001"

Start-Process powershell -ArgumentList "go run cmd/worker/main.go --port=10001 --coordinator=3000 --concurrency=5"
