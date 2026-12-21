FROM public.ecr.aws/docker/library/nginx:alpine

# GitHub Actions가 커밋 번호를 넘겨줘요 (어떤 커밋이 배포됐는지 화면에 보여 주려고)
ARG COMMIT=local

COPY index.html version.txt /usr/share/nginx/html/
RUN echo "${COMMIT}" > /usr/share/nginx/html/commit.txt
