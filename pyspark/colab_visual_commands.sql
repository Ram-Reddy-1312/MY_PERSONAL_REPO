# ==========================================
# INSTALL JAVA
# ==========================================
!apt-get install openjdk-11-jdk-headless -qq > /dev/null

# ==========================================
# DOWNLOAD SPARK
# ==========================================
!wget -q https://archive.apache.org/dist/spark/spark-3.5.1/spark-3.5.1-bin-hadoop3.tgz

# ==========================================
# EXTRACT SPARK
# ==========================================
!tar -xzf spark-3.5.1-bin-hadoop3.tgz

# ==========================================
# ENV VARIABLES
# ==========================================
import os

os.environ["JAVA_HOME"] = "/usr/lib/jvm/java-11-openjdk-amd64"
os.environ["SPARK_HOME"] = "/content/spark-3.5.1-bin-hadoop3"

# ==========================================
# INSTALL PYSPARK
# ==========================================
!pip install -q pyspark==3.5.1 py4j==0.10.9.7 findspark pyngrok

# ==========================================
# INITIALIZE SPARK
# ==========================================
import findspark
findspark.init()

from pyspark.sql import SparkSession

spark = SparkSession.builder \
    .master("local[*]") \
    .appName("SparkUI") \
    .config("spark.ui.port", "4040") \
    .getOrCreate()

print("✅ Spark Started Successfully")

# ==========================================
# SAMPLE JOB
# ==========================================
df = spark.range(1000000)

df.groupBy().sum().show()

# ==========================================
# OPEN SPARK UI
# ==========================================


from pyngrok import ngrok

ngrok.set_auth_token("3DkJlpoPgiiLeUVqTRnE2eR742P_3SwJwsgR41qVU5Bt92vwN")

public_url = ngrok.connect(4040)

print("\n✅ Spark UI URL:")
print(public_url)