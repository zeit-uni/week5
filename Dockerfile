# 1. 基础镜像：用官方轻量版Python 3.11，给容器装极简系统+Python环境
FROM python:3.11-slim

# 2. 设置容器里的工作目录：后续所有命令都在/app文件夹里执行
WORKDIR /app

# 3. 把本地的依赖列表复制到容器里
# 先复制依赖是为了利用Docker缓存，改代码不用重新装依赖
COPY requirements.txt .

# 4. 在容器里安装Python依赖，--no-cache-dir减小镜像体积
RUN pip install --no-cache-dir -r requirements.txt

# 5. 把本地的Flask主程序复制到容器里
COPY app.py .

# 6. 把本地的静态文件（图片、PDF）复制到容器里
COPY static ./static

# 7. 暴露容器的8080端口，让外部能访问容器里的API
EXPOSE 8080

# 8. 容器启动时执行的命令：运行Flask API
CMD ["python", "app.py"]