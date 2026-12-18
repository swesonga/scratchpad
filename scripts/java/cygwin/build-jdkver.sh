#!/bin/bash

# Detect current OS
OS_NAME=$(uname -s)
case $OS_NAME in
    CYGWIN*|MINGW*|MSYS*)
        OS="windows"
        PATHPREFIX="/cygdrive/c"
        OS_EXTRA_CONFIGURE_ARGS="--with-extra-ldflags=-profile"
        ;;
    Darwin)
        OS="macosx"
        PATHPREFIX="/Users/saint"
        ;;
    Linux)
        OS="linux"
        PATHPREFIX="/home/saint"
        ;;
    *)
        echo "Unsupported OS: $OS_NAME"
        exit 1
        ;;
esac

# Detect current architecture
BUILD_MACHINE=$(uname -m)
if [[ "$OS" == "windows" ]]; then
    # Match OpenJDK's config.guess when Cygwin runs under x64 emulation.
    case ${PROCESSOR_IDENTIFIER%% *} in
        ARMv8)
            BUILD_MACHINE="aarch64"
            ;;
        intel64|Intel64|INTEL64|em64t|EM64T|amd64|AMD64|8664|x86_64)
            BUILD_MACHINE="x86_64"
            ;;
    esac
fi
case $BUILD_MACHINE in
    x86_64)
        ARCH="x64"
        ;;
    aarch64)
        ARCH="aarch64"
        ;;
    arm64)
        BUILD_MACHINE="aarch64"
        ARCH="aarch64"
        ;;
    *)
        echo "Unsupported architecture: $BUILD_MACHINE" >&2
        exit 1
        ;;
esac

export jdk11u_BOOT_JDK_TAG=jdk-11.0.33.1+1
export jdk11u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/2026-11/$OS-jdk11u/$jdk11u_BOOT_JDK_TAG
export jdk11u_OPENJDK_REPO_PATH=$PATHPREFIX/java/ms/openjdk-jdk11u
# googletest branch: release-1.8.1

export jdk17u_BOOT_JDK_TAG=jdk-17.0.21.1+2
export jdk17u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/2026-11/$OS-jdk17u/$jdk17u_BOOT_JDK_TAG
export jdk17u_OPENJDK_REPO_PATH=$PATHPREFIX/java/ms/openjdk-jdk17u
# googletest branch: release-1.8.1

export jdk18u_BOOT_JDK_TAG=$jdk17u_BOOT_JDK_TAG
export jdk18u_BOOT_JDK_PATH=$jdk17u_BOOT_JDK_PATH
export jdk18u_OPENJDK_REPO_PATH=$PATHPREFIX/java/forks/openjdk/jdk
# googletest branch: release-1.8.1

export jdk19u_BOOT_JDK_TAG=jdk-19.0.2+7
export jdk19u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/adoptium/$jdk19u_BOOT_JDK_TAG
export jdk19u_OPENJDK_REPO_PATH=$PATHPREFIX/java/forks/openjdk/jdk
# googletest branch: release-1.8.1

export jdk20u_BOOT_JDK_TAG=jdk-20.0.2+9
export jdk20u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/adoptium/$jdk20u_BOOT_JDK_TAG
export jdk20u_OPENJDK_REPO_PATH=$PATHPREFIX/java/forks/openjdk/jdk
# googletest branch: release-1.8.1

export jdk21u_BOOT_JDK_TAG=jdk-21.0.13.1+2
export jdk21u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/2026-11/$OS-jdk21u/$jdk21u_BOOT_JDK_TAG
export jdk21u_OPENJDK_REPO_PATH=$PATHPREFIX/java/ms/openjdk-jdk21u
# googletest branch: v1.14.0

export jdk25u_BOOT_JDK_TAG=jdk-25.0.5.1+2
export jdk25u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/$ARCH/2026-11/$OS-jdk25u/$jdk25u_BOOT_JDK_TAG
export jdk25u_OPENJDK_REPO_PATH=$PATHPREFIX/java/ms/openjdk-jdk25u
# googletest branch: v1.14.0

export jdk27u_BOOT_JDK_TAG=jdk-27.0.1.1+4
export jdk27u_BOOT_JDK_PATH=$PATHPREFIX/java/binaries/jdk/x64/adoptium/$jdk27u_BOOT_JDK_TAG
export jdk27u_OPENJDK_REPO_PATH=$PATHPREFIX/java/forks/openjdk/jdk27u
# googletest branch: v1.14.0

export tip_BOOT_JDK_TAG=$jdk27u_BOOT_JDK_TAG
export tip_BOOT_JDK_PATH=$jdk27u_BOOT_JDK_PATH
export tip_OPENJDK_REPO_PATH=$PATHPREFIX/java/ms/openjdk-jdk
export tip_OPENJDK_REPO_PATH=$PATHPREFIX/java/forks/openjdk/jdk

# googletest branch: v1.14.0

TARGET_ARCH_SUFFIX=

# Set variables based on JDK version argument (default to jdk25u)
JDK_VERSION=${1:-jdk25u}

case $JDK_VERSION in
    jdk11u)
        export BOOT_JDK_TAG=$jdk11u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk11u_BOOT_JDK_PATH
        export JTREG_VER=7.3.1+1
        export OPENJDK_REPO_PATH=$jdk11u_OPENJDK_REPO_PATH
        TARGET_ARCH_SUFFIX="-normal"
        ;;
    jdk17u)
        export BOOT_JDK_TAG=$jdk17u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk17u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk17u_OPENJDK_REPO_PATH
        export JTREG_VER=7.5.2+1
        ;;
    jdk18u)
        export BOOT_JDK_TAG=$jdk18u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk18u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk18u_OPENJDK_REPO_PATH
        export JTREG_VER=
        ;;
    jdk19u)
        export BOOT_JDK_TAG=$jdk19u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk19u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk19u_OPENJDK_REPO_PATH
        export JTREG_VER=6.1+2
        ;;
    jdk20u)
        export BOOT_JDK_TAG=$jdk20u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk20u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk20u_OPENJDK_REPO_PATH
        export JTREG_VER=7.1.1+1
        ;;
    jdk21u)
        export BOOT_JDK_TAG=$jdk21u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk21u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk21u_OPENJDK_REPO_PATH
        export JTREG_VER=8.2.1+1
        ;;
    jdk25u)
        export BOOT_JDK_TAG=$jdk25u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk25u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk25u_OPENJDK_REPO_PATH
        export JTREG_VER=8.2.1+1
        ;;
    jdk27u)
        export BOOT_JDK_TAG=$jdk27u_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$jdk27u_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$jdk27u_OPENJDK_REPO_PATH
        export JTREG_VER=8.2.1+1
        ;;
    tip)
        export BOOT_JDK_TAG=$tip_BOOT_JDK_TAG
        export BOOT_JDK_PATH=$tip_BOOT_JDK_PATH
        export OPENJDK_REPO_PATH=$tip_OPENJDK_REPO_PATH
        export JTREG_VER=8.3+1
        ;;
    *)
        echo "Unknown JDK version: $JDK_VERSION"
        echo "Usage: $0 [jdk21u|jdk25u] [--configure]"
        exit 1
        ;;
esac

export JTREG_PATH=$PATHPREFIX/java/binaries/jtreg/jtreg-$JTREG_VER
export GTEST_PATH=$PATHPREFIX/repos/googletest
export OPENJDK_DEBUG_LEVEL=slowdebug
export OPENJDK_VARIANT=server
export BUILD_HSDIS=0

echo -e "\nChanging current directory to $OPENJDK_REPO_PATH\n"
cd "$OPENJDK_REPO_PATH" || exit 1

GITHUB_ACTIONS_CONF=make/conf/github-actions.conf
if ! REQUIRED_JTREG_VERSION=$(sed -n 's/[[:space:]]*$//; s/^JTREG_VERSION=//p' "$GITHUB_ACTIONS_CONF") ||
    [[ -z "$REQUIRED_JTREG_VERSION" ]]; then
    echo "Error: could not read JTREG_VERSION from '$OPENJDK_REPO_PATH/$GITHUB_ACTIONS_CONF'." >&2
    exit 1
fi

if [[ "${JTREG_PATH##*/}" != "jtreg-$REQUIRED_JTREG_VERSION" ]]; then
    echo "Error: JTREG_PATH '$JTREG_PATH' does not match JTREG_VERSION '$REQUIRED_JTREG_VERSION' in '$OPENJDK_REPO_PATH/$GITHUB_ACTIONS_CONF'." >&2
    exit 1
fi

LLVM_PATH=$PATHPREFIX/repos/llvm/llvm-project/build_llvm_AArch64/install_local_release_21.x
LLVM_EXTRA_CONFIGURE_ARGS="--with-hsdis=llvm --with-llvm=$LLVM_PATH"
WIN_AARCH64_CROSS_COMPILE_EXTRA_CONFIGURE_ARGS="--openjdk-target=aarch64-unknown-cygwin"
EXTRA_CONFIGURE_ARGS="$OS_EXTRA_CONFIGURE_ARGS"

# Change $TARGET_ARCH if you want to build for a different architecture than the current one
TARGET_ARCH="$BUILD_MACHINE"
#TARGET_ARCH="aarch64"

if [[ "$OS" == "windows" && "$BUILD_MACHINE" == "x86_64" && "$TARGET_ARCH" == "aarch64" ]]; then
    EXTRA_CONFIGURE_ARGS="$EXTRA_CONFIGURE_ARGS $WIN_AARCH64_CROSS_COMPILE_EXTRA_CONFIGURE_ARGS"
fi

if [[ "$2" == "--configure" ]]; then
    if [[ "$JDK_VERSION" == "jdk11u" ]]; then
        date; time bash configure                    \
            --with-debug-level=$OPENJDK_DEBUG_LEVEL  \
            --with-jtreg=$JTREG_PATH                 \
            --with-boot-jdk=$BOOT_JDK_PATH           \
            $EXTRA_CONFIGURE_ARGS
    else
        date; time bash configure                    \
            --with-debug-level=$OPENJDK_DEBUG_LEVEL  \
            --with-jtreg=$JTREG_PATH                 \
            --with-gtest=$GTEST_PATH                 \
            --with-boot-jdk=$BOOT_JDK_PATH           \
            $EXTRA_CONFIGURE_ARGS
    fi

    CONFIGURE_EXIT_CODE=$?
    if [[ $CONFIGURE_EXIT_CODE -ne 0 ]]; then
        echo -e "\nconfigure failed with exit code $CONFIGURE_EXIT_CODE" >&2
        exit $CONFIGURE_EXIT_CODE
    fi
fi

echo -e "\nStarting build-jdk script\n"
time $PATHPREFIX/repos/scratchpad/scripts/java/cygwin/build-jdk.sh \
    --os "$OS"                                     \
    --arch "$TARGET_ARCH$TARGET_ARCH_SUFFIX"       \
    --debug-level "$OPENJDK_DEBUG_LEVEL"           \
    --variant "$OPENJDK_VARIANT"                   \
    --build-hsdis "$BUILD_HSDIS"
BUILD_EXIT_CODE=$?

if [[ $BUILD_EXIT_CODE -ne 0 ]]; then
    echo -e "\nbuild-jdk.sh failed with exit code $BUILD_EXIT_CODE" >&2
    exit $BUILD_EXIT_CODE
fi

echo -e "\nbuild-jdk.sh completed successfully (exit code $BUILD_EXIT_CODE)"
