# -------------------
# مرحله 1: Build
# -------------------
FROM node:18-alpine AS build

WORKDIR /app

# کپی فایل‌های پکیج
COPY package*.json ./

# نصب وابستگی‌ها
RUN npm ci

# کپی کل سورس پروژه
COPY . .

# اجرای build
RUN npm run build


# -------------------
# مرحله 2: Run with Nginx
# -------------------
FROM nginx:stable-alpine

# پاک کردن محتوای پیش‌فرض nginx
RUN rm -rf /usr/share/nginx/html/*

# کپی خروجی build از مرحله اول
COPY --from=build /app/dist /usr/share/nginx/html

# در صورت نیاز می‌تونی nginx.conf اختصاصی اضافه کنی
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

