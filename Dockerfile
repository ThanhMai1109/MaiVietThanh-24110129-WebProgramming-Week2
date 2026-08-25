# ---------- STAGE 1: Build file .war bằng Maven ----------
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

# Copy pom.xml trước để cache dependency (không phải tải lại mỗi lần sửa code)
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy toàn bộ source code rồi build
COPY src ./src
RUN mvn clean package -DskipTests

# DEBUG TẠM THỜI: in ra danh sách file bên trong .war để kiểm tra
# có index.html/WEB-INF hay không. Sau khi debug xong thì xoá dòng này.
RUN jar tf target/*.war

# ---------- STAGE 2: Chạy bằng Tomcat ----------
FROM tomcat:10.1-jdk21-temurin

# Xoá webapp mặc định của Tomcat cho gọn
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file .war vừa build ở stage 1 sang, đặt tên ROOT.war
# để app chạy ở domain gốc (vd: https://ten-app.onrender.com/)
# thay vì phải vào https://ten-app.onrender.com/TenProject/
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Render cấp port qua biến môi trường PORT, Tomcat mặc định chạy port 8080.
# Sed lệnh dưới sửa file server.xml để Tomcat lắng nghe đúng port Render yêu cầu.
CMD ["sh", "-c", "sed -i \"s/8080/${PORT:-8080}/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]