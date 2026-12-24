<!-- Author: Vishal Bulbule -->
<!-- Date: 2026-12-24 -->

# Google BigQuery Tutorial: Beginner to Production

## Runnable SQL for every episode: architecture, partitioning, cost, time travel, BigQuery ML and Gemini

Hands-on Google Cloud BigQuery tutorial. Each folder holds the exact SQL run on camera, in order, so you can
reproduce the numbers yourself: what a query scans, what it costs, and how to bring both down.

[![Google Cloud](https://img.shields.io/badge/Google%20Cloud-4285F4?logo=googlecloud&logoColor=white)](https://cloud.google.com)
[![BigQuery](https://img.shields.io/badge/BigQuery-SQL-669DF6?logo=googlebigquery&logoColor=white)](https://cloud.google.com/bigquery)
[![License](https://img.shields.io/badge/License-Apache%202.0-0C56DC)](LICENSE)
[![Stars](https://img.shields.io/github/stars/vishal-bulbule/bigquery-tutorial?style=flat&color=0C56DC)](https://github.com/vishal-bulbule/bigquery-tutorial/stargazers)
[![YouTube](https://img.shields.io/badge/YouTube-TechTrapture-FF0000?logo=youtube&logoColor=white)](https://youtube.com/@techtrapture)

> **About me**
>
> - **Vishal Bulbule**, founder of [TechTrapture](https://www.techtrapture.com)
> - Google Developer Expert for Google Cloud and AI, enterprise architect
> - Teaching Google Cloud and Agentic AI at [TechTrapture Academy](https://academy.techtrapture.com)
> - 5 years of Google Cloud content on [YouTube](https://youtube.com/@techtrapture)

This is the companion repository for the **BigQuery 2027: Beginner to Production** series on the
TechTrapture YouTube channel. Every query was run live on Google Cloud during recording.

<details>
<summary><b>Topics covered</b></summary>

Google BigQuery tutorial for beginners, BigQuery architecture, Dremel, Colossus, slots and shuffle, columnar
storage, execution graph, datasets and tables, loading CSV, JSON and Parquet, partitioning and clustering, query cost,
on-demand vs editions pricing, query optimization, materialized views, BI Engine, search indexes, MERGE and upsert,
stored procedures, Python UDFs, Dataform pipelines, time travel, table snapshots and clones, fail-safe, BigQuery ML,
ARIMA_PLUS, TimesFM forecasting, Gemini in BigQuery, AI functions, data canvas, BigQuery cost optimization.

</details>

## What is covered

- **First query and its cost**: what BigQuery bills you for, before you run anything
- **Architecture**: slots, shuffle and columnar storage, read from the execution graph
- **Partitioning and clustering**: one query from 6.49 GB scanned down to 33 MB
- **Recovery**: time travel, snapshots and clones after a real `DELETE`
- **BigQuery ML**: ARIMA_PLUS and TimesFM forecasts compared in SQL
- **Coming next**: loading data, query tuning, materialized views, MERGE and procedures, Dataform, Gemini AI functions (SQL already here)

## Before you run anything

- A Google Cloud project with BigQuery enabled; the sandbox works for most episodes
- Run the files in each folder in number order (`01_`, `02_`, ...)
- Replace the dataset and project names with yours; `resources.txt` lists what each episode creates

## Code by episode

Each folder has a `resources.txt` listing what the demo creates, so you can clean up after.

| Episode | Folder | What it covers |
|---|---|---|
| 1 | [01-what-is-bigquery](01-what-is-bigquery/) | First query, seed data, and the cost of `SELECT *` |
| 2 | [02-architecture-slots-shuffle](02-architecture-slots-shuffle/) | Queries that show slots, shuffle and column pruning |
| 4 | [04-partitioning-and-clustering](04-partitioning-and-clustering/) | Partitioned and clustered tables, scan size measured |
| 9 | [15-time-travel-snapshots-clones](15-time-travel-snapshots-clones/) | Delete, recover, snapshot and clone |
| 10 | [16-bigquery-ml-forecasting](16-bigquery-ml-forecasting/) | ARIMA_PLUS and TimesFM forecasting |
| Next | [03-datasets-and-loading](03-datasets-and-loading/) | Load Parquet, JSON and CSV, find bad rows |
| Next | [06-execution-plan-five-killers](06-execution-plan-five-killers/) | Five query patterns that waste slots |
| Next | [07-mv-bi-engine-search-index](07-mv-bi-engine-search-index/) | Materialized views, BI Engine, search indexes |
| Next | [11-merge-procedures-python-udf](11-merge-procedures-python-udf/) | MERGE, scripting, procedures and Python UDFs |
| Next | [13-dataform-pipelines](13-dataform-pipelines/) | Dataform SQL pipeline with tests |
| Next | [17-gemini-ai-functions-canvas](17-gemini-ai-functions-canvas/) | Gemini AI functions and data canvas |

## Video walkthroughs


### BigQuery 2027: Beginner to Production

<div align="center">
<table><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=GyjdduntBto"><img src="https://i.ytimg.com/vi/GyjdduntBto/mqdefault.jpg" width="250" alt="What is Google Cloud BigQuery | Beginner Tutorial, Your First Query and Its Cost (Ep 1)"/><br/><b>What is Google Cloud BigQuery | Beginner Tutorial, Your First Query and Its Cost (Ep 1)</b></a><br/><sub>Dec 07, 2026</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=D97PkccXXkE"><img src="https://i.ytimg.com/vi/D97PkccXXkE/mqdefault.jpg" width="250" alt="Google Cloud BigQuery Slots and Shuffle Tutorial | Columnar Storage and the Execution Graph (Ep 2)"/><br/><b>Google Cloud BigQuery Slots and Shuffle Tutorial | Columnar Storage and the Execution Graph (Ep 2)</b></a><br/><sub>Dec 11, 2026</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=Kuik-atOv60"><img src="https://i.ytimg.com/vi/Kuik-atOv60/mqdefault.jpg" width="250" alt="Google Cloud BigQuery Partitioning and Clustering Tutorial | 6.49 GB Down to 33 MB (Ep 4)"/><br/><b>Google Cloud BigQuery Partitioning and Clustering Tutorial | 6.49 GB Down to 33 MB (Ep 4)</b></a><br/><sub>Dec 08, 2026</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=-eZ5eMVfGOc"><img src="https://i.ytimg.com/vi/-eZ5eMVfGOc/mqdefault.jpg" width="250" alt="Google Cloud BigQuery Time Travel Tutorial | Recover Deleted Data, Snapshots, Clones (Ep 9)"/><br/><b>Google Cloud BigQuery Time Travel Tutorial | Recover Deleted Data, Snapshots, Clones (Ep 9)</b></a><br/><sub>Dec 10, 2026</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=2q56sjmsVEY"><img src="https://i.ytimg.com/vi/2q56sjmsVEY/mqdefault.jpg" width="250" alt="Google Cloud BigQuery ML Forecasting Tutorial | ARIMA_PLUS and TimesFM Compared (Ep 10)"/><br/><b>Google Cloud BigQuery ML Forecasting Tutorial | ARIMA_PLUS and TimesFM Compared (Ep 10)</b></a><br/><sub>Dec 10, 2026</sub></td></tr></table>
</div>

## More BigQuery videos

From the earlier [Google Cloud BigQuery](https://www.youtube.com/playlist?list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG) playlist: federated queries, column- and row-level security, BigQuery Omni, BigLake, external tables, cost and MERGE.

<div align="center">
<table><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=QNiOyftpv2g&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/QNiOyftpv2g/mqdefault.jpg" width="250" alt="What is Google Cloud BigQuery | Introduction to Google Cloud Datawarehouse"/><br/><b>What is Google Cloud BigQuery | Introduction to Google Cloud Datawarehouse</b></a><br/><sub>Apr 03, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=BWdPz8uqhns&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/BWdPz8uqhns/mqdefault.jpg" width="250" alt="BigQuery Partitioning &amp; Clustering | Performance Optimization + Live Demo!"/><br/><b>BigQuery Partitioning &amp; Clustering | Performance Optimization + Live Demo!</b></a><br/><sub>Apr 03, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=XsfJPdOFxww&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/XsfJPdOFxww/mqdefault.jpg" width="250" alt="Query Cloud SQL Data in BigQuery using Federated Query | BigQuery Federated queries"/><br/><b>Query Cloud SQL Data in BigQuery using Federated Query | BigQuery Federated queries</b></a><br/><sub>Apr 07, 2025</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=Th2Md4mb-qU&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/Th2Md4mb-qU/mqdefault.jpg" width="250" alt="BigQuery Column-Level Security: Hide Sensitive Data with Policy Tags"/><br/><b>BigQuery Column-Level Security: Hide Sensitive Data with Policy Tags</b></a><br/><sub>Apr 07, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=og82TAbjOzk&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/og82TAbjOzk/mqdefault.jpg" width="250" alt="BigQuery Row-Level Security Explained (Real-World Example)"/><br/><b>BigQuery Row-Level Security Explained (Real-World Example)</b></a><br/><sub>Apr 09, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=50CcXvh_ehc&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/50CcXvh_ehc/mqdefault.jpg" width="250" alt="BigQuery Omni: Query AWS S3 Data Without Moving It (BigLake Demo)"/><br/><b>BigQuery Omni: Query AWS S3 Data Without Moving It (BigLake Demo)</b></a><br/><sub>Apr 14, 2025</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=oUdh0M6v7YU&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/oUdh0M6v7YU/mqdefault.jpg" width="250" alt="What is Google Cloud BigLake? Query GCS Files Like BigQuery Tables"/><br/><b>What is Google Cloud BigLake? Query GCS Files Like BigQuery Tables</b></a><br/><sub>Apr 09, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=Qr_uVT0Szzc&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/Qr_uVT0Szzc/mqdefault.jpg" width="250" alt="BigQuery External Tables | Query Data Directly from GCS (Demo)"/><br/><b>BigQuery External Tables | Query Data Directly from GCS (Demo)</b></a><br/><sub>Apr 04, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=SlbzU6gB51g&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/SlbzU6gB51g/mqdefault.jpg" width="250" alt="BigQuery Cost Optimization: Stop Overpaying for Queries"/><br/><b>BigQuery Cost Optimization: Stop Overpaying for Queries</b></a><br/><sub>Apr 22, 2025</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=M2VTwbqdoI8&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/M2VTwbqdoI8/mqdefault.jpg" width="250" alt="BigQuery MERGE Statement Explained | UPSERT in Google BigQuery Made Easy"/><br/><b>BigQuery MERGE Statement Explained | UPSERT in Google BigQuery Made Easy</b></a><br/><sub>Apr 24, 2025</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=wP48btmtwBM&list=PLLrA_pU9-Gz0huN-J7mV9azDeXFeAYddG"><img src="https://i.ytimg.com/vi/wP48btmtwBM/mqdefault.jpg" width="250" alt="8 Things to Consider Before Building a Production BigQuery Data Warehouse"/><br/><b>8 Things to Consider Before Building a Production BigQuery Data Warehouse</b></a><br/><sub>May 27, 2026</sub></td></tr></table>
</div>

## BigQuery quickstart

Short how-tos from the [Google BigQuery Quickstart](https://www.youtube.com/playlist?list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc) playlist.

<div align="center">
<table><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=1Rnyda8-5Q0&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/1Rnyda8-5Q0/mqdefault.jpg" width="250" alt="Google  BigQuery Introduction | What is BigQuery"/><br/><b>Google  BigQuery Introduction | What is BigQuery</b></a><br/><sub>Jun 15, 2023</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=SkxhtoCfaH0&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/SkxhtoCfaH0/mqdefault.jpg" width="250" alt="How to Create dataset &amp; Table in BigQuery | Google BigQuery"/><br/><b>How to Create dataset &amp; Table in BigQuery | Google BigQuery</b></a><br/><sub>Jun 15, 2023</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=uNhja85YNRc&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/uNhja85YNRc/mqdefault.jpg" width="250" alt="How to do partitioning in Bigquery  | Google BigQuery"/><br/><b>How to do partitioning in Bigquery  | Google BigQuery</b></a><br/><sub>Jun 15, 2023</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=cO86meG-Ntk&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/cO86meG-Ntk/mqdefault.jpg" width="250" alt="Bigquery federated queries | External Data source"/><br/><b>Bigquery federated queries | External Data source</b></a><br/><sub>Jun 15, 2023</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=lNSUpouCAHE&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/lNSUpouCAHE/mqdefault.jpg" width="250" alt="BigQuery Access Control"/><br/><b>BigQuery Access Control</b></a><br/><sub>Jun 15, 2023</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=kFQkuG1BqN4&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/kFQkuG1BqN4/mqdefault.jpg" width="250" alt="How to export billing data to BigQuery | BigQuery for Billing Analysis"/><br/><b>How to export billing data to BigQuery | BigQuery for Billing Analysis</b></a><br/><sub>Jun 15, 2023</sub></td></tr><tr><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=CP0nL7P9NMI&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/CP0nL7P9NMI/mqdefault.jpg" width="250" alt="How to Export GCP Logs to BigQuery | Explained in Easy Steps"/><br/><b>How to Export GCP Logs to BigQuery | Explained in Easy Steps</b></a><br/><sub>Jun 15, 2023</sub></td><td align="center" valign="top" width="33%"><a href="https://www.youtube.com/watch?v=mujgYuBfYBA&list=PLLrA_pU9-Gz3vqgIOf205JuHiMsFaJDdc"><img src="https://i.ytimg.com/vi/mujgYuBfYBA/mqdefault.jpg" width="250" alt="Restore deleted data in BigQuery in 2 Minutes !"/><br/><b>Restore deleted data in BigQuery in 2 Minutes !</b></a><br/><sub>Jul 10, 2023</sub></td></tr></table>
</div>

## Author

**Vishal Bulbule** - Google Developer Expert for Google Cloud and AI, founder of
[TechTrapture](https://www.techtrapture.com).

[YouTube](https://youtube.com/@techtrapture) |
[LinkedIn](https://www.linkedin.com/in/vishal-bulbule/) |
[Medium](https://vishalbulbule.medium.com/) |
[X](https://x.com/vishal__bulbule) |
[TechTrapture Academy](https://academy.techtrapture.com)

Issues and pull requests are welcome. If a step no longer matches the console,
open an issue with the episode and what you see.

## License

Apache License 2.0. See [LICENSE](LICENSE).

<img src="https://komarev.com/ghpvc/?username=vishal-bulbule-bigquery-tutorial&label=Repo%20Views&color=1E3A8A&style=for-the-badge" alt="repo views"/>
