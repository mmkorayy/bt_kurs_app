# Bookpal mobil geliştirme ortamı: JDK 17 + Android SDK + Flutter.
# Bilgisayara hiçbir şey kurulmaz; kod host'ta kalır, bu container'a bağlanır.
FROM eclipse-temurin:17-jdk-jammy

ARG CMDLINE_TOOLS_VERSION=11076708
ARG ANDROID_PLATFORM=36
ARG ANDROID_BUILD_TOOLS=36.0.0
ARG FLUTTER_VERSION=3.50.0
ARG FLUTTER_SHA256=6ea2d806fd57269ae783e6788e2a81fc26eaad782f1e0d0ff38623bb765ff9f5
ARG USERNAME=vscode
ARG USER_UID=1000

ENV ANDROID_HOME=/opt/android-sdk \
    ANDROID_SDK_ROOT=/opt/android-sdk \
    PUB_CACHE=/home/vscode/.pub-cache \
    GRADLE_USER_HOME=/home/vscode/.gradle
ENV PATH=$PATH:/opt/flutter/bin:/opt/android-sdk/cmdline-tools/latest/bin:/opt/android-sdk/platform-tools

RUN apt-get update \
    && apt-get install -y --no-install-recommends git unzip xz-utils curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# UID 1000: container'ın yazdığı dosyalar host'ta Koray'ın kullanıcısına ait olur.
RUN useradd --uid ${USER_UID} --create-home --shell /bin/bash ${USERNAME} \
    && mkdir -p ${ANDROID_HOME} /opt/flutter /home/${USERNAME}/.gradle /home/${USERNAME}/.pub-cache \
    && chown -R ${USERNAME}:${USERNAME} ${ANDROID_HOME} /opt/flutter /home/${USERNAME}

USER ${USERNAME}

RUN curl -fsSL -o /tmp/cmdline-tools.zip \
        https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip \
    && unzip -q /tmp/cmdline-tools.zip -d ${ANDROID_HOME}/cmdline-tools \
    && mv ${ANDROID_HOME}/cmdline-tools/cmdline-tools ${ANDROID_HOME}/cmdline-tools/latest \
    && rm /tmp/cmdline-tools.zip \
    && yes | sdkmanager --licenses > /dev/null \
    && sdkmanager "platform-tools" "platforms;android-${ANDROID_PLATFORM}" "build-tools;${ANDROID_BUILD_TOOLS}"

RUN curl -fsSL -o /tmp/flutter.tar.xz \
        https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz \
    && echo "${FLUTTER_SHA256}  /tmp/flutter.tar.xz" | sha256sum -c - \
    && tar -xJf /tmp/flutter.tar.xz -C /opt \
    && rm /tmp/flutter.tar.xz \
    && git config --global --add safe.directory /opt/flutter \
    && flutter config --no-analytics \
    && dart --disable-analytics \
    && flutter precache --android --web

WORKDIR /workspaces/bookpal/mobile
