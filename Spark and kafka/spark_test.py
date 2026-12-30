import os
import sys

python_path = sys.executable

os.environ["PYSPARK_PYTHON"] = python_path
os.environ["PYSPARK_DRIVER_PYTHON"] = python_path

from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .master("local[1]") \
    .appName("SparkTest") \
    .config("spark.pyspark.python", python_path) \
    .getOrCreate()

print("Python:", python_path)
print("Spark:", spark.version)

result = spark.sparkContext.parallelize([1, 2, 3]).map(
    lambda x: x * 2
).collect()

print("RESULT:", result)

spark.stop()