from datetime import datetime
import time
from airflow.sdk import dag, task
from airflow.providers.standard.operators.bash import BashOperator
from databricks.sdk import WorkspaceClient
from databricks.sdk.service.jobs import RunLifeCycleState, RunResultState


DBT_PROJECT = "opt/airflow/Olist_Ecommerce"


@dag(
    dag_id="Olist_Ecommerce_Orchestration",
    start_date=datetime(2026, 1, 1),
    schedule="0 12 * * *",
    catchup=False
)
def orchestrate():

    @task
    def ingest_cdc():
        ws = WorkspaceClient(
        host = "DATABRICKS_HOST",
        token = "DATABRICKS_ACCESS_TOKEN"
        )

        job_trigger = ws.jobs.run_now(job_id="INGESTION_JOB_ID")

        while True:

            job_run = ws.jobs.get_run(job_trigger.run_id)

            if job_run.state.life_cycle_state in [RunLifeCycleState.TERMINATED, RunLifeCycleState.SKIPPED, RunLifeCycleState.INTERNAL_ERROR]:
                if job_run.state.result_state == RunResultState.SUCCESS:
                    return "Ingestion job completed successfully!"
                else:
                    raise Exception(f"Job failed with state: {job_run.state.result_state}")
                    
            time.sleep(10)
    
    clean_up = BashOperator(
        task_id="clean_up",
        cwd=DBT_PROJECT,
        bash_command="dbt clean"
    )

    refresh_source = BashOperator(
        task_id="refresh_source",
        cwd=DBT_PROJECT,
        bash_command="dbt source freshness"
    )

    silver_layer = BashOperator(
        task_id='silver_layer',
        cwd=DBT_PROJECT,
        bash_command='dbt run --select silver'
    )

    silver_layer_tests = BashOperator(
        task_id='silver_layer_tests',
        cwd=DBT_PROJECT,
        bash_command='dbt test --select silver'
    )

    obt_layer = BashOperator(
            task_id='obt_layer',
            cwd=DBT_PROJECT,
            bash_command='dbt run --select obt'
        )

    gold_layer_dimensions = BashOperator(
        task_id='gold_dimensions',
        cwd=DBT_PROJECT,
        bash_command='dbt run --select gold/dimensions'
    )

    gold_layer_dimensions_scd2 = BashOperator(
        task_id='gold_dimensions_scd2',
        cwd=DBT_PROJECT,
        bash_command='dbt snapshot'
    )

    gold_layer_facts = BashOperator(
        task_id='gold_facts',
        cwd=DBT_PROJECT,
        bash_command='dbt run --select gold/facts'
    )

    ingest_cdc() >> clean_up >> refresh_source >> silver_layer >> silver_layer_tests >> obt_layer >> gold_layer_dimensions >> gold_layer_dimensions_scd2 >> gold_layer_facts


orchestrate_dag = orchestrate()