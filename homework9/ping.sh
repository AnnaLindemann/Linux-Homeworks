#!/bin/bash

HOST="example.com"
FAILS=0

echo "Start ping ${HOST}"
echo

while true; do
    OUTPUT=$(ping -c 1 -W 1 "$HOST")

    if [[ $? -ne 0 ]]; then
        ((FAILS++))
        echo "No answer (${FAILS}/3)"
    else
        PING_TIME=$(echo "$OUTPUT" | grep 'time=' | sed -E 's/.*time=([0-9.]+) ms.*/\1/')
        echo "Answer: ${PING_TIME} ms"

        if (( $(echo "$PING_TIME > 100" | bc -l) )); then
            echo "Ping is longer than 100 ms!"
        fi

        FAILS=0
    fi

    if [[ $FAILS -ge 3 ]]; then
        echo "No answer 3 times in a row!"
        FAILS=0
    fi

    sleep 1
done

