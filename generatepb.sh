PROTO_PATH="./"
OUT_PATH="./service"

# Auth service
GO_PACKAGE_AUTH="gitlab.kit.tj/asr-wallet/shared-proto/service/authpb"
protoc \
  --proto_path=$PROTO_PATH \
  --go_out=$OUT_PATH --go_opt=Mauth.proto=$GO_PACKAGE_AUTH \
  --go-grpc_out=$OUT_PATH --go-grpc_opt=Mauth.proto=$GO_PACKAGE_AUTH \
  $PROTO_PATH/auth.proto

# Payment service
GO_PACKAGE_PAYMENT="gitlab.kit.tj/asr-wallet/shared-proto/service/paymentpb"
protoc \
  --proto_path=$PROTO_PATH \
  --go_out=$OUT_PATH --go_opt=Mpayment.proto=$GO_PACKAGE_PAYMENT \
  --go-grpc_out=$OUT_PATH --go-grpc_opt=Mpayment.proto=$GO_PACKAGE_PAYMENT \
  $PROTO_PATH/payment.proto

cp -r ./service/gitlab.kit.tj/asr-wallet/shared-proto/* .
rm -r ./service/gitlab.kit.tj

# Пауза на 10 секунд
sleep 10
