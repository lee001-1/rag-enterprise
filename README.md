# rag-enterprise

企业级 RAG 原型：文档入库、向量/混合检索、带引用回答、权限控制、审计、评测与发布治理。

## Repo structure
- apps/api: FastAPI 服务（query/ingest/admin/auth）
- apps/worker: 异步任务（解析、chunk、embedding、索引）
- infra/k8s: k3s 部署清单
- libs: RAG 核心模块、评测、安全策略
- docs: HLD/LLD/PoC/Runbook 等
- datasets: demo 文档与评测集
- scripts: load_docs/run_eval/load_test 等脚本

## Quickstart (scaffold)
1) Create env:
   cp .env.example .env

2) Next steps:
   - Week02: add FastAPI skeleton and metrics
   - Week03: add worker and ingest pipeline
   - infra/k8s will be used for k3s deployment
