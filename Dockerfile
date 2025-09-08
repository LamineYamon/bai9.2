# Dùng image Tomcat chính thức
FROM tomcat:9.0-jdk17

# Tác giả (tuỳ chọn)
LABEL maintainer="yourname@example.com"

# Xóa ứng dụng mặc định của Tomcat (ROOT)
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy file WAR vào webapps (Render sẽ tự chạy Tomcat)
COPY dist/ch09_ex2_cart.war /usr/local/tomcat/webapps/ROOT.war

# Cổng Tomcat mặc định
EXPOSE 8080
