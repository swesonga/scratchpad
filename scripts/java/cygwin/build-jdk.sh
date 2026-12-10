#!/bin/bash
#
# Download and install Cygwin if running on Windows:
#  mkdir -p ~/cygwin
#  cd ~/cygwin
#  curl -Lo setup-x86_64.exe https://www.cygwin.com/setup-x86_64.exe
#  setup-x86_64.exe -q -P autoconf -P make -P unzip -P zip
#
# A boot JDK may be required if building the latest code from upstream.
# Download JDKs from https://adoptium.net/temurin/releases/?version=20 or
# https://learn.microsoft.com/en-us/java/openjdk/download e.g.
#
#  mkdir -p ~/java/binaries/jdk/x64
#  cd ~/java/binaries/jdk/x64
#  wget https://aka.ms/download-jdk/microsoft-jdk-17.0.7-linux-x64.tar.gz
#
# To download and set up jtreg, run these commands:
#
#  cd ~/java/binaries/jtreg/
#  curl -Lo jtreg-7.4+1.tar.gz https://ci.adoptium.net/view/Dependencies/job/dependency_pipeline/lastSuccessfulBuild/artifact/jtreg/jtreg-7.4+1.tar.gz
#  tar xzf jtreg-7.4+1.tar.gz
#  mv jtreg jtreg-7.4+1
#
#  curl -Lo jtreg-8.3+1.tar.gz https://builds.shipilev.net/jtreg/jtreg-8.3%2B1.zip
#  unzip -q jtreg-8.3+1.tar.gz
#  mv jtreg jtreg-8.3+1
#  export JTREG_VER=8.3+1
#
# To download googletest (use the "release-1.8.1" branch for JDK 17):
#
#  cd /c/repos
#  git clone -b v1.13.0 https://github.com/google/googletest
#
# For details on the options for configuring the build, see
# https://github.com/openjdk/jdk/blob/master/doc/building.md#running-configure
# Use jdk-17.0.6+10 as the boot JDK if building JDK 17. Otherwise,
# to configure the build on tip for:
#
# export JTREG_VER=8.3+1
# export BOOT_JDK_TAG=jdk-25+36
#
# Windows:
# export BOOT_JDK_PATH=/cygdrive/c/java/forks/jdk/build/windows-x86_64-server-slowdebug/jdk
# export BOOT_JDK_PATH=/cygdrive/c/java/binaries/jdk/aarch64/$BOOT_JDK_TAG
# export BOOT_JDK_PATH=/cygdrive/c/java/binaries/jdk/x64/$BOOT_JDK_TAG
# export BOOT_JDK_PATH=/cygdrive/d/java/binaries/jdk/x64/2025-09/windows-jdk25u/$BOOT_JDK_TAG
#
# export JTREG_PATH=/cygdrive/c/java/binaries/jtreg/jtreg-$JTREG_VER
# export GTEST_PATH=/cygdrive/c/repos/googletest
# export LLVM_PATH=/cygdrive/c/software/llvm/llvm-aarch64/
# export LLVM_PATH=/cygdrive/c/software/llvm/llvm-x86_64/
#
# Linux:
# export BOOT_JDK_PATH=~/java/binaries/jdk/x64/$BOOT_JDK_TAG
# export GTEST_PATH=/home/saint/repos/googletest
# export JTREG_PATH=/home/saint/java/binaries/jtreg/jtreg-$JTREG_VER
#
# x86_64 Debug (Windows):
#  bash configure --with-debug-level=slowdebug --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile
#  bash configure --with-debug-level=slowdebug --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile --with-hsdis=llvm --with-llvm=$LLVM_PATH
#
# x86_64 Debug (Linux):
#  bash configure --with-debug-level=slowdebug --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH
#
# x86_64 Release (Windows):
#  bash configure --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH
#  bash configure --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-hsdis=llvm --with-llvm=$LLVM_PATH
#
# x86_64 Release (Linux):
#  bash configure --with-boot-jdk=$BOOT_JDK_PATH --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH
#
# aarch64 Debug (native Windows)
#  bash configure --with-debug-level=slowdebug --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile --with-boot-jdk=$BOOT_JDK_PATH
#
# aarch64 Debug (Windows) (for cross compiling, otherwise replace x64 in boot jdk path):
#  bash configure --openjdk-target=aarch64-unknown-cygwin --with-debug-level=slowdebug --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile --with-boot-jdk=$BOOT_JDK_PATH
#  bash configure --openjdk-target=aarch64-unknown-cygwin --with-debug-level=slowdebug --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile --with-boot-jdk=$BOOT_JDK_PATH --with-hsdis=llvm --with-llvm=$LLVM_PATH
#  bash configure --openjdk-target=aarch64-unknown-cygwin --with-debug-level=slowdebug --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-extra-ldflags=-profile --with-boot-jdk=$BOOT_JDK_PATH --with-hsdis=llvm --with-llvm=$LLVM_PATH
#
# aarch64 Release (Windows) (for cross compiling, otherwise replace x64 in boot jdk path):
#  bash configure --openjdk-target=aarch64-unknown-cygwin --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-boot-jdk=$BOOT_JDK_PATH
#  bash configure --openjdk-target=aarch64-unknown-cygwin --with-jtreg=$JTREG_PATH --with-gtest=$GTEST_PATH --with-boot-jdk=$BOOT_JDK_PATH --with-hsdis=llvm --with-llvm=$LLVM_PATH
#
# Run this script as follows (flags may be given in any order):
#
#  time /cygdrive/c/repos/scratchpad/scripts/java/cygwin/build-jdk.sh --os windows --arch x86_64 --debug-level slowdebug
#  time ~/repos/scratchpad/scripts/java/cygwin/build-jdk.sh --os linux --arch x86_64 --debug-level slowdebug
#
# The legacy positional form is still supported:
#
#  time /cygdrive/c/repos/scratchpad/scripts/java/cygwin/build-jdk.sh windows x86_64 slowdebug
#

# Exit immediately if a command exits with a non-zero status. See
# https://unix.stackexchange.com/questions/22726/how-to-conditionally-do-something-if-a-command-succeeded-or-failed
# https://stackoverflow.com/questions/19622198/what-does-set-e-mean-in-a-bash-script
set -e

function log_message()
{
    current_time=`date +%Y-%m-%d%t%H:%M:%S`
    echo "$current_time $1"
}

function print_usage()
{
    echo -e "Usage: build-jdk.sh --os <os> --arch <architecture> --debug-level <debug_level> [--variant <variant>] [--build-hsdis <0|1>] [--create-zip-files <0|1>] [--skip-images <0|1>] [--skip-test-image <0|1>] [--skip-jtreg-native <0|1>] [--test-tier <1|2|3|4|1-N|all>]\n"
    echo -e "Arguments may be specified in any order. Positional arguments are also"
    echo -e "supported for backwards compatibility: build-jdk.sh os arch debug_level [variant] [build_hsdis]\n"
    echo -e "Use --test-tier to run tests after the build. '1-N' runs tiers 1 through N (1-4); 'all' is equivalent to '1-4'."
    echo -e "Selected tiers run in order, even if a tier fails.\n"
    echo -e "Examples:\n"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level release --variant server --build-hsdis 0"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level slowdebug --variant server --build-hsdis 1"
    echo "       build-jdk.sh --os windows --arch aarch64 --debug-level slowdebug --variant zero"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level release --create-zip-files 0"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level release --skip-test-image 1 --skip-jtreg-native 1"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level slowdebug --test-tier all"
    echo "       build-jdk.sh --os windows --arch x86_64 --debug-level slowdebug --test-tier 1-3"
    echo "       build-jdk.sh windows x86_64 slowdebug server 1"
}

timestamp=`date +%Y-%m-%d_%H%M%S`

# TODO: automatically detect current os and architecture if not specified.
# Select either the x86_64 or aarch64 architectures
os=""
arch=""
debug_level=""
variant="server"
build_hsdis=0
create_zip_files=0
skip_images=0
skip_test_image=0
skip_jtreg_native=0
test_tiers=()

# Parse arguments. Support both --prefixed flags (in any order) and the
# legacy positional form (os arch debug_level [variant] [build_hsdis]).
if [[ "$1" == --* || "$1" == "-h" ]]; then
    while [ $# -gt 0 ]; do
        opt="$1"
        case "$opt" in
            --os|--arch|--architecture|--debug-level|--variant|--build-hsdis|--create-zip-files|--skip-images|--skip-test-image|--skip-jtreg-native|--test-tier)
                if [ $# -lt 2 ]; then
                    echo "Error: option '$opt' requires a value." >&2
                    print_usage
                    exit 1
                fi
                val="$2"
                shift 2
                case "$opt" in
                    --os)                os="$val";;
                    --arch|--architecture) arch="$val";;
                    --debug-level)       debug_level="$val";;
                    --variant)           variant="$val";;
                    --build-hsdis)       build_hsdis="$val";;
                    --create-zip-files)  create_zip_files="$val";;
                    --skip-images)       skip_images="$val";;
                    --skip-test-image)   skip_test_image="$val";;
                    --skip-jtreg-native) skip_jtreg_native="$val";;
                    --test-tier)
                        case "$val" in
                            [1-4]) test_tiers=("$val");;
                            all)   test_tiers=(1 2 3 4);;
                            1-[1-4])
                                test_tiers=()
                                last_tier=${val#1-}
                                for (( tier=1; tier<=last_tier; tier++ )); do
                                    test_tiers+=("$tier")
                                done
                                ;;
                            *)
                                echo "Error: --test-tier requires 1, 2, 3, 4, a range from 1 through N (1-4), or all." >&2
                                print_usage
                                exit 1
                                ;;
                        esac
                        ;;
                esac
                ;;
            -h|--help)
                print_usage; exit 0;;
            *)
                echo "Unknown option: $opt" >&2
                print_usage; exit 1;;
        esac
    done
else
    os=$1
    arch=$2
    debug_level=$3
    if [ $# -gt 3 ]; then
        variant=$4
    fi
    if [ $# -gt 4 ]; then
        build_hsdis=$5
    fi
fi

if [ -z "$os" ] || [ -z "$arch" ] || [ -z "$debug_level" ]; then
    echo -e "Error: os, architecture and debug_level are required.\n"
    print_usage
    exit 1
fi

log_message "Parsed arguments:
  os                = $os
  arch              = $arch
  debug_level       = $debug_level
  variant           = $variant
  build_hsdis       = $build_hsdis
  create_zip_files  = $create_zip_files
  skip_images       = $skip_images
  skip_test_image   = $skip_test_image
  skip_jtreg_native = $skip_jtreg_native
  test_tiers        = ${test_tiers[*]}"

echo -e "\n"

llvm_path=/cygdrive/c/software/llvm/llvm-$arch
log_root="build/mylogs"
# use "debug" for a more detailed log
log_verbosity=cmdlines
redirect_output=1
build_conf="${os}-${arch}-${variant}-${debug_level}"

log_message "Starting $build_conf build with timestamp $timestamp for OS type $OSTYPE"
log_message "Latest commits:"
git log -2
log_message "Git repo status:"
git status
mkdir -p $log_root

images_log="$log_root/${build_conf}-${timestamp}-images.txt"
jtreg_native_log="$log_root/${build_conf}-${timestamp}-jtreg-native.txt"
test_image_log="$log_root/${build_conf}-${timestamp}-test-image.txt"

# Prompt: insert latest git commit hash before ${build_conf} in the images_zip variable
git_hash=$(git rev-parse --short HEAD)

images_zip="${build_conf}-${git_hash}-${timestamp}-jdk.zip"
support_test_zip="${build_conf}-${git_hash}-${timestamp}-support-test.zip"
images_test_zip="${build_conf}-${git_hash}-${timestamp}-images-test.zip"

# Alternative build command
# build_command="make product-images test-image CONF=$build_conf LOG=$log_verbosity"

build_command="make images CONF=$build_conf LOG=$log_verbosity"
if [ $skip_images -eq 0 ]; then
    log_message "Building images using command: $build_command"
    if [ $redirect_output -ne 0 ]; then
        $build_command > $images_log 2>&1
    else
        $build_command
    fi
else
    log_message "Skipping images build (--skip-images 1)"
fi

built_jdk="build/${build_conf}/images/jdk/"
build_conf_dir="build/${build_conf}"

if [ $skip_images -eq 0 ] && [ $build_hsdis -ne 0 ]; then
    hsdis_build_log="$log_root/hsdis_build-${timestamp}.txt"
    hsdis_install_log="$log_root/hsdis_install-${timestamp}.txt"

    build_command="make build-hsdis CONF=$build_conf LOG=$log_verbosity"
    log_message "Building hsdis using command: $build_command"
    if [ $redirect_output -ne 0 ]; then
        $build_command > $hsdis_build_log 2>&1
    else
        $build_command
    fi

    build_command="make install-hsdis CONF=$build_conf LOG=$log_verbosity"
    log_message "Installing hsdis using command: $build_command"
    if [ $redirect_output -ne 0 ]; then
        $build_command > $hsdis_install_log 2>&1
    else
        $build_command
    fi

    if [ -f "${llvm_path}/bin/LLVM-C.dll" ]; then
        cp "${llvm_path}/bin/LLVM-C.dll" "${built_jdk}/bin"
    fi
fi

if [ $skip_images -eq 0 ]; then
    cd $built_jdk
    git log -10 > repo_info.txt
    git status >> repo_info.txt
    git diff > repo_diff.txt

    if [ $create_zip_files -ne 0 ]; then
        log_message "Zipping the JDK in $built_jdk into $images_zip"
        zip -qru $images_zip .

        if [ -d "$JDK_ZIP_DEST" ]; then
            log_message "Copying $images_zip to $JDK_ZIP_DEST"
            cp $images_zip "$JDK_ZIP_DEST"
        fi

        mv $images_zip ../..
    else
        log_message "Skipping JDK zip creation (--create-zip-files 0)"
    fi
    cd -
fi

build_command="make test-image CONF=$build_conf LOG=$log_verbosity"
if [ $skip_test_image -eq 0 ]; then
    log_message "Building test image using command: $build_command"
    if [ $redirect_output -ne 0 ]; then
        $build_command > $test_image_log 2>&1
    else
        $build_command
    fi

    cd $build_conf_dir
    if [ $create_zip_files -ne 0 ]; then
        log_message "Zipping images/test into $images_test_zip"
        zip -qru $images_test_zip images/test

        if [ -d "$JDK_ZIP_DEST" ]; then
            log_message "Copying $images_test_zip to $JDK_ZIP_DEST"
            cp $images_test_zip "$JDK_ZIP_DEST"
        fi
    else
        log_message "Skipping images/test zip creation (--create-zip-files 0)"
    fi
    cd -
else
    log_message "Skipping test image build (--skip-test-image 1)"
fi

build_command="make build-test-jdk-jtreg-native CONF=$build_conf LOG=$log_verbosity"
if [ $skip_jtreg_native -eq 0 ]; then
    log_message "Building jtreg native binaries using command: $build_command"
    if [ $redirect_output -ne 0 ]; then
        $build_command > $jtreg_native_log 2>&1
    else
        $build_command
    fi

    cd $build_conf_dir
    if [ $create_zip_files -ne 0 ]; then
        log_message "Zipping support/test into $support_test_zip (switching from `pwd` to $build_conf_dir)"
        zip -qru $support_test_zip support/test
    else
        log_message "Skipping support/test zip creation (--create-zip-files 0)"
    fi
    cd -
else
    log_message "Skipping jtreg native build (--skip-jtreg-native 1)"
fi

log_message "export JAVA_HOME=`pwd`/${built_jdk}"
log_message "Build complete"
date

if [ "${#test_tiers[@]}" -gt 0 ]; then
    test_target_prefix=test-tier
    # Check the source checkout's version: JDK 11 uses run-test-tierN instead of test-tierN.
    if [ -f make/autoconf/version-numbers ] &&
        grep -qx 'DEFAULT_VERSION_FEATURE=11' make/autoconf/version-numbers; then
        test_target_prefix=run-test-tier
    fi

    test_exit_code=0
    for tier in "${test_tiers[@]}"; do
        test_target="${test_target_prefix}${tier}"
        test_log="$log_root/${build_conf}-${timestamp}-${test_target}.txt"
        test_command=(make "$test_target" "CONF=$build_conf" "LOG=$log_verbosity")
        log_message "Running tier $tier tests using command: ${test_command[*]}"
        tier_exit_code=0
        if [ $redirect_output -ne 0 ]; then
            log_message "Writing tier $tier output to $test_log"
            "${test_command[@]}" > "$test_log" 2>&1 || tier_exit_code=$?
        else
            "${test_command[@]}" || tier_exit_code=$?
        fi

        if [ $tier_exit_code -ne 0 ]; then
            log_message "Tier $tier tests failed with exit code $tier_exit_code" >&2
            if [ $test_exit_code -eq 0 ]; then
                test_exit_code=$tier_exit_code
            fi
        fi
    done
    exit "$test_exit_code"
fi
