📦 Shared Proto

shared-proto — это общий репозиторий, содержащий .proto файлы и сгенерированные gRPC-клиенты для всех микросервисов проекта ASR Wallet.
Он используется для обмена типами и контрактами между сервисами (auth, payment, card и т.д.).

📁 Структура проекта
shared-proto/
├── service/
│   ├── authpb/
│   │   ├── auth.proto
│   │   ├── auth.pb.go
│   │   └── auth_grpc.pb.go
│   ├── paymentpb/
│   │   ├── payment.proto
│   │   ├── payment.pb.go
│   │   └── payment_grpc.pb.go
├── generatepb.sh
├── go.mod
└── README.md

⚙️ Генерация gRPC файлов

Для каждого сервиса предусмотрен свой .proto файл в папке service/<name>pb/.

Чтобы сгенерировать Go-файлы для конкретного сервиса, используется скрипт generatepb.sh:

#!/bin/bash

SERVICE_NAME=$1

if [ -z "$SERVICE_NAME" ]; then
  echo "❌ Укажите название сервиса (например: auth, payment)"
  echo "Пример: ./generatepb.sh auth"
  exit 1
fi

PROTO_PATH="./service/${SERVICE_NAME}pb"
OUT_PATH="./service/${SERVICE_NAME}pb"
GO_PACKAGE="gitlab.kit.tj/asr-wallet/shared-proto/service/${SERVICE_NAME}pb"

mkdir -p $OUT_PATH

echo "🚀 Генерация gRPC для $SERVICE_NAME..."

protoc \
  --proto_path=$PROTO_PATH \
  --go_out=$OUT_PATH --go_opt=M${SERVICE_NAME}.proto=$GO_PACKAGE \
  --go-grpc_out=$OUT_PATH --go-grpc_opt=M${SERVICE_NAME}.proto=$GO_PACKAGE \
  $PROTO_PATH/${SERVICE_NAME}.proto

echo "✅ Генерация завершена: $OUT_PATH"

Пример использования
chmod +x generatepb.sh

# Сгенерировать код для Auth Service
./generatepb.sh auth

# Сгенерировать код для Payment Service
./generatepb.sh payment

🧩 Импорт в других сервисах

В любом другом микросервисе (например, api-gateway или auth-service) можно подключить общий пакет:

import authpb "gitlab.kit.tj/asr-wallet/shared-proto/service/authpb"


или

import paymentpb "gitlab.kit.tj/asr-wallet/shared-proto/service/paymentpb"




мне нужен эти тексты в одном markdown блоке