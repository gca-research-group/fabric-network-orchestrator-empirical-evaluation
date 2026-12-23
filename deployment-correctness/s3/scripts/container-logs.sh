mkdir -p container-logs

for container in $(docker ps --format '{{.Names}}'); do
    docker logs "$container" 2>&1 \
        | sed -E 's/\x1B\[[0-9;]*m//g' \
        > "container-logs/$container.log"
done