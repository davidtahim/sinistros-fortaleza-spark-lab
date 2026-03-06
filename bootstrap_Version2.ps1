$ErrorActionPreference = "Stop"

$repoName = "sinistros-fortaleza-spark-lab"
$repoUrl  = "https://github.com/davidtahim/sinistros-fortaleza-spark-lab.git"

mkdir $repoName | Out-Null
cd $repoName

mkdir jobs, notebooks, data | Out-Null
mkdir data\bronze\sinistros, data\bronze\sinistros_flat, data\silver\sinistros, data\gold | Out-Null

@'
services:
  spark-jupyter:
    image: jupyter/pyspark-notebook:spark-3.5.0
    container_name: sinistros-spark-jupyter
    ports:
      - "8888:8888"
      - "4040:4040"
    environment:
      - JUPYTER_ENABLE_LAB=yes
      - CHOWN_HOME=yes
      - CHOWN_HOME_OPTS=-R
    volumes:
      - ./:/home/jovyan/work
    working_dir: /home/jovyan/work
    command: >
      bash -lc "
      pip install -r requirements.txt &&
      start-notebook.sh --NotebookApp.token='' --NotebookApp.password=''
      "
'@ | Set-Content -Encoding UTF8 docker-compose.yml

@'
ijson==3.3.0
requests==2.32.3
'@ | Set-Content -Encoding UTF8 requirements.txt

@'
data/bronze/**
data/silver/**
data/gold/**
.ipynb_checkpoints/
__pycache__/
*.pyc
.venv/
.env
.DS_Store
Thumbs.db
'@ | Set-Content -Encoding UTF8 .gitignore

@'
# sinistros-fortaleza-spark-lab

Spark + Jupyter (Docker) + pipeline Bronze/Silver/Gold + ML (hotspots e previsão) usando GeoJSON de sinistros de trânsito de Fortaleza (2015–2024).

## Subir ambiente
```powershell
docker compose up -d