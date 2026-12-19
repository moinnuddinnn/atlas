# Delivery plan

| Milestone | Work | Acceptance evidence |
|---|---|---|
| 0.0.1 | Request error budget baseline | Repeatable demo and unit tests |
| 0.1.0 | Local Observer | Repeatable request traces and metrics under normal and delayed responses |
| 0.2.0 | Anomaly detection | Compare autoencoder and statistical baseline on held-out incidents |
| 0.3.0 | Diagnosis | Compare graph model and simple ranking on unseen fault runs |
| 0.4.0 | Simulated control | Compare learned and threshold scaling under identical workloads |
| 1.0.0 | Restricted lab recovery | Verify policy rejection, rollback and post-action checks |

## Observer backlog in order

1. ATLAS-1 Build gateway, orders and inventory with Docker Compose. Verify one request traverses all three.
2. ATLAS-2 Instrument with OpenTelemetry and Prometheus. Verify trace continuity and request counts.
3. ATLAS-3 Add a repeatable inventory delay in the isolated lab. Record latency, request outcomes and fault timestamps separately from model inputs.
4. ATLAS-4 Publish an experiment report with resource usage and reproduction commands.

These are local planning IDs. Map to Jira keys when a site is connected. Keep architectural decisions in Git and link them from Confluence.

## Architecture decision 001

Run Python locally for the baseline and use GitHub Actions for CI. Delay Kubernetes and Go until controller experiments need them. Keep model training separate from the live observer to fit laptop memory. Keep all infrastructure access read-only until the lab controller has independent policy checks. No cloud resources required.
