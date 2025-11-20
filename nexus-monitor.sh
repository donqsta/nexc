#!/bin/bash

# Script để tự động khởi động lại nexus-network khi bị dừng
PROCESS_NAME="nexus-network"
START_COMMAND="nexus-network start --node-id 5388438 --max-threads 32 --max-difficulty EXTRA_LARGE_5 --gpu --headless"
CHECK_INTERVAL=10  # Kiểm tra mỗi 10 giây

echo "Bắt đầu giám sát tiến trình $PROCESS_NAME..."
echo "Lệnh khởi động: $START_COMMAND"
echo "Kiểm tra mỗi ${CHECK_INTERVAL} giây"
echo "---"

while true; do
    # Kiểm tra xem tiến trình có đang chạy không
    if ! pgrep -f "$PROCESS_NAME start" > /dev/null; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] Phát hiện $PROCESS_NAME đã dừng!"
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] Đang khởi động lại..."

        # Khởi động lại tiến trình
        $START_COMMAND &

        # Đợi một chút để tiến trình khởi động
        sleep 3

        # Kiểm tra xem khởi động thành công chưa
        if pgrep -f "$PROCESS_NAME start" > /dev/null; then
            NEW_PID=$(pgrep -f "$PROCESS_NAME start")
            echo "[$(date '+%Y-%m-%d %H:%M:%S')] Khởi động lại thành công! PID: $NEW_PID"
        else
            echo "[$(date '+%Y-%m-%d %H:%M:%S')] CẢNH BÁO: Không thể khởi động lại tiến trình!"
        fi
    fi

    sleep $CHECK_INTERVAL
done
