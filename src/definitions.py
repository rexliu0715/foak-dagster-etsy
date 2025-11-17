"""Dagster definitions file for your data pipelines."""

from dagster import (
    Definitions,
    load_assets_from_modules,
    load_jobs_from_modules,
)

# Import your modules here
# from . import assets, jobs, schedules, sensors

defs = Definitions(
    # assets=load_assets_from_modules([assets]),
    # jobs=load_jobs_from_modules([jobs]),
    # schedules=schedules.all_schedules,
    # sensors=sensors.all_sensors,
)

if __name__ == "__main__":
    defs.get_all_defs()