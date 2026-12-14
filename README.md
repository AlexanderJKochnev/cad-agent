# cad-agent
    build123d-mcp
## см. docker-compose.yaml

## ПРОВЕРКА ВИДИМОСТИ vllm
    docker exec -it opencode opencode models

## ТЕСТОВЫЙ ЗАПРОС
    docker exec -it opencode sh -c 'curl -s http://vllm:8000/v1/models'

## Запуск и работа в TUI
    docker exec -it opencode opencode
