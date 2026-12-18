# Architectural Decision Records (ADR)

**Author:** Dare Clement, O. | MarTech, Cloud & Systems Architect

## ADR-001: KV-Cache Aware Inference Gateway vs. Standard L7 Load Balancing
* **Decision:** Route LLM inference prompts through **GKE Inference Gateway** using real-time GPU KV-cache utilization and queue depth metrics rather than round-robin load balancing.
* **Trade-Off:** Requires custom telemetry sidecars, but eliminates head-of-line blocking from long-context prompts and achieves sub-second Time-To-First-Token (TTFT).

## ADR-002: Kueue + JobSet Atomic Gang-Scheduling vs. Standard Kubernetes Jobs
* **Decision:** Enforce all-or-nothing pod gang-scheduling via **Kueue** and **JobSet** for multi-node distributed GPU/TPU training runs.
* **Trade-Off:** Slightly longer queue wait times during peak capacity contention, but eliminates partial-node deadlocks and wasted accelerator hours.

## ADR-003: Dynamic Workload Scheduler (DWS) Flex-Start + NVIDIA MIG Partitioning
* **Decision:** Combine **DWS Flex-Start / Spot VMs** for fault-tolerant batch training with **NVIDIA Multi-Instance GPU (MIG)** partitioning for smaller inference models.
* **Trade-Off:** Spot preemption handling requires checkpointing to **Cloud Storage FUSE**, reducing overall GPU infrastructure spend by up to 60% and boosting density up to 7x.
