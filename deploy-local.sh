#!/bin/bash

echo "🚀 Iniciando deploy local no LocalStack..."

# 1. Limpar deploys antigos e criar pasta temporária para os zips
mkdir -p dist
rm -f dist/*.zip

# 2. Compactar as Lambdas
echo "📦 Compactando funções Lambda..."
cd lambdas/parser && zip -r ../../dist/parser.zip index.js && cd ../..
cd lambdas/validator && zip -r ../../dist/validator.zip index.js && cd ../..
cd lambdas/responder && zip -r ../../dist/responder.zip index.js && cd ../..

# Endpoint padrão do LocalStack
AWS_ENDPOINT="http://localhost:4566"

# 3. Criar as funções Lambda no LocalStack
echo "⚡ Criando funções Lambda no LocalStack..."

aws --endpoint-url=$AWS_ENDPOINT lambda create-function \
    --function-name delivery-parser \
    --runtime nodejs18.x \
    --role arn:aws:iam::000000000000:role/lambda-role \
    --handler index.handler \
    --zip-file fileb://dist/parser.zip

aws --endpoint-url=$AWS_ENDPOINT lambda create-function \
    --function-name delivery-validator \
    --runtime nodejs18.x \
    --role arn:aws:iam::000000000000:role/lambda-role \
    --handler index.handler \
    --zip-file fileb://dist/validator.zip

aws --endpoint-url=$AWS_ENDPOINT lambda create-function \
    --function-name delivery-responder \
    --runtime nodejs18.x \
    --role arn:aws:iam::000000000000:role/lambda-role \
    --handler index.handler \
    --zip-file fileb://dist/responder.zip

# 4. Criar a State Machine (Step Functions)
echo "🤖 Criando Máquina de Estados (Step Functions)..."
aws --endpoint-url=$AWS_ENDPOINT stepfunctions create-state-machine \
    --name DeliveryAssistant \
    --definition file://step-functions/state-machine.json \
    --role-arn arn:aws:iam::000000000000:role/stepfunctions-role

echo "✅ Deploy concluído com sucesso!"