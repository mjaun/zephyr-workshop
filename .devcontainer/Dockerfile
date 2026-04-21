FROM ghcr.io/zephyrproject-rtos/zephyr-build:v0.29.2
LABEL org.opencontainers.image.source=https://github.com/mjaun/zephyr-workshop

# Additional tools (udev is a dependency for the serial monitor VS code extension)
RUN sudo apt update \
 && sudo apt install -y curl udev less bash-completion \
 && sudo apt clean

# Configure bash completion
RUN mkdir -p $HOME/.bash_completion.d \
 && echo 'source <(cd /workdir && west completion bash)' > $HOME/.bash_completion.d/west-completion.bash

# PyOCD device pack for STM32U3. PYOCD_PROJECT_DIR makes pyocd load the pyocd.yaml
# that points to the pack, for every pyocd invocation (west flash, cortex-debug).
ARG DFP_URL=https://github.com/Open-CMSIS-Pack/STM32U3xx_DFP/releases/download/v1.3.0/Keil.STM32U3xx_DFP.1.3.0.pack
ARG DFP_SHA256=0e86ca5b3c6c7da3248303dc7818ca65552317369184d150f8599ec3d8963964
RUN curl -fsSL -o /tmp/STM32U3xx_DFP.pack "$DFP_URL" \
 && echo "$DFP_SHA256  /tmp/STM32U3xx_DFP.pack" | sha256sum -c - \
 && sudo install -D -m 644 /tmp/STM32U3xx_DFP.pack /opt/pyocd-packs/STM32U3xx_DFP.pack \
 && rm /tmp/STM32U3xx_DFP.pack \
 && echo "pack: /opt/pyocd-packs/STM32U3xx_DFP.pack" | sudo tee /opt/pyocd-packs/pyocd.yaml
ENV PYOCD_PROJECT_DIR=/opt/pyocd-packs

# Pre-release cortex-debug VS Code extension (the released version has a bug that breaks debugging).
ARG CORTEX_DEBUG_URL=https://github.com/Marus/cortex-debug/releases/download/v1.13.0-pre11/cortex-debug-1.13.0-pre11.vsix
ARG CORTEX_DEBUG_SHA256=e5218067e8b8846a86f317369e3f3239a58be3efff6ebc6b92f57195fb2a67c2
RUN curl -fsSL -o /tmp/cortex-debug.vsix "$CORTEX_DEBUG_URL" \
 && echo "$CORTEX_DEBUG_SHA256  /tmp/cortex-debug.vsix" | sha256sum -c - \
 && sudo install -D -m 644 /tmp/cortex-debug.vsix /opt/vscode-extensions/cortex-debug.vsix \
 && rm /tmp/cortex-debug.vsix
