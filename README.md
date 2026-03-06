# sinistros-fortaleza-spark-lab

Pipeline Big Data (Bronze/Silver/Gold) + Hotspots + Previsão com PySpark em Docker (Spark + Jupyter) usando dados abertos de Fortaleza (GeoJSON 2015–2024).

## Subir ambiente
```powershell
docker compose up -d
```

Acesse:
- Jupyter: http://localhost:8888
- Spark UI: http://localhost:4040

Shell no container:
```powershell
docker exec -it sinistros-spark-jupyter bash
```

## Dataset
- https://dados.fortaleza.ce.gov.br/dataset/76c32db6-97b4-439a-9f12-c0f6413b2013/resource/75f7e594-cab6-4907-b682-9b6af11ebc2c/download/sinistros-2015-2024.geojson