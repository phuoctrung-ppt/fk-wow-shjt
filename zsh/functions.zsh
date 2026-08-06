killport() {
    local pid

    pid=$(sudo lsof -ti :"$1")

    if [[ -z "$pid" ]]; then
        echo "Nothing is using port $1"
        return
    fi

    sudo kill -9 "$pid"

    echo "Killed PID $pid"
}