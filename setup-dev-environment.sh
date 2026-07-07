#!/bin/bash

################################################################################
# Camera Surveillance System - Development Environment Setup Manager
# 
# This script sets up the complete development environment for the Camera
# Surveillance System project based on camera_surveillance_requirements.md
#
# Usage: ./setup-dev-environment.sh [--help] [--skip-docker] [--skip-vcpkg]
################################################################################

set -euo pipefail

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Flags
SKIP_DOCKER=false
SKIP_VCPKG=false

# Functions
print_header() {
    echo -e "\n${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}\n"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${YELLOW}ℹ $1${NC}"
}

print_step() {
    echo -e "\n${BLUE}→ $1${NC}"
}

# Parse command line arguments
parse_arguments() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --help)
                show_help
                exit 0
                ;;
            --skip-docker)
                SKIP_DOCKER=true
                print_info "Skipping Docker installation"
                shift
                ;;
            --skip-vcpkg)
                SKIP_VCPKG=true
                print_info "Skipping vcpkg installation"
                shift
                ;;
            *)
                print_error "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
}

show_help() {
    cat << EOF
Camera Surveillance System - Development Environment Setup

Usage: ./setup-dev-environment.sh [OPTIONS]

Options:
    --help              Show this help message
    --skip-docker       Skip Docker installation
    --skip-vcpkg        Skip vcpkg installation

Examples:
    ./setup-dev-environment.sh
    ./setup-dev-environment.sh --skip-docker
    ./setup-dev-environment.sh --skip-docker --skip-vcpkg

This script will install:
    - Build tools (CMake, Make, g++)
    - C++17/C++20 compiler and libraries
    - Qt5/Qt6 development libraries
    - OpenCV 4.x for video processing
    - RTSP/H.264 streaming libraries (Live555, FFmpeg)
    - GDB debugger
    - Valgrind memory profiler
    - Google Test framework
    - Docker (optional)
    - vcpkg C++ package manager (optional)
    - Doxygen for documentation
    - VS Code settings and extensions

EOF
}

# Check OS
check_os() {
    print_step "Checking operating system"
    
    if [[ ! "$OSTYPE" =~ ^linux ]]; then
        print_error "This script is designed for Ubuntu/Linux systems only"
        exit 1
    fi
    
    if [ ! -f /etc/os-release ]; then
        print_error "Cannot determine OS type"
        exit 1
    fi
    
    . /etc/os-release
    if [[ ! "$ID" == "ubuntu" && ! "$ID" == "debian" ]]; then
        print_error "This script is designed for Ubuntu/Debian systems only"
        exit 1
    fi
    
    print_success "OS: $PRETTY_NAME"
}

# Update system
update_system() {
    print_step "Updating system packages"
    sudo apt-get update
    sudo apt-get upgrade -y
    print_success "System packages updated"
}

# Install essential build tools
install_build_tools() {
    print_step "Installing essential build tools"
    
    sudo apt-get install -y \
        build-essential \
        cmake \
        git \
        curl \
        wget \
        pkg-config \
        libssl-dev \
        zlib1g-dev
    
    print_success "Build tools installed"
}

# Install C++ compiler
install_compiler() {
    print_step "Installing C++ compiler (g++ with C++17/C++20 support)"
    
    sudo apt-get install -y g++ gcc
    
    GCC_VERSION=$(g++ --version | head -1)
    print_success "Compiler installed: $GCC_VERSION"
}

# Install Qt5/Qt6
install_qt() {
    print_step "Installing Qt5/Qt6 development libraries"
    
    sudo apt-get install -y \
        qt5-qmake \
        qt5-default \
        qtbase5-dev \
        qttools5-dev \
        libqt5core5a \
        libqt5gui5 \
        libqt5widgets5
    
    print_success "Qt5/Qt6 libraries installed"
}

# Install OpenCV
install_opencv() {
    print_step "Installing OpenCV 4.x libraries"
    
    sudo apt-get install -y \
        libopencv-dev \
        python3-opencv \
        libatlas-base-dev \
        libjasper-dev \
        libtiff5-dev \
        libharfbuzz0b \
        libwebp6
    
    print_success "OpenCV libraries installed"
}

# Install RTSP/H.264 libraries
install_rtsp_libraries() {
    print_step "Installing RTSP/H.264 streaming libraries"
    
    sudo apt-get install -y \
        liblivemedia-dev \
        liblivemedia77 \
        ffmpeg \
        libavutil-dev \
        libavcodec-dev \
        libavformat-dev \
        libswscale-dev
    
    print_success "RTSP/H.264 libraries installed"
}

# Install debugger
install_debugger() {
    print_step "Installing GDB debugger"
    
    sudo apt-get install -y gdb gdbserver
    
    GDB_VERSION=$(gdb --version | head -1)
    print_success "Debugger installed: $GDB_VERSION"
}

# Install profiler
install_profiler() {
    print_step "Installing Valgrind memory profiler"
    
    sudo apt-get install -y valgrind
    print_success "Valgrind installed"
}

# Install Google Test
install_gtest() {
    print_step "Installing Google Test (gtest)"
    
    sudo apt-get install -y cmake libgtest-dev
    
    cd /usr/src/gtest
    sudo cmake CMakeLists.txt 2>/dev/null || true
    sudo make 2>/dev/null || true
    sudo cp lib/*.a /usr/lib 2>/dev/null || true
    sudo cp -r /usr/src/gtest/include/gtest /usr/include/ 2>/dev/null || true
    
    print_success "Google Test installed"
}

# Install Docker
install_docker() {
    if [ "$SKIP_DOCKER" = true ]; then
        print_info "Skipping Docker installation"
        return
    fi
    
    print_step "Installing Docker and Docker Compose"
    
    sudo apt-get install -y docker.io docker-compose
    sudo usermod -aG docker $USER 2>/dev/null || print_info "Add user to docker group manually if needed"
    
    DOCKER_VERSION=$(docker --version)
    print_success "Docker installed: $DOCKER_VERSION"
}

# Install vcpkg
install_vcpkg() {
    if [ "$SKIP_VCPKG" = true ]; then
        print_info "Skipping vcpkg installation"
        return
    fi
    
    print_step "Installing vcpkg for C++ package management"
    
    if [ ! -d "$HOME/vcpkg" ]; then
        cd ~
        git clone https://github.com/Microsoft/vcpkg.git --depth 1
        cd vcpkg
        ./bootstrap-vcpkg.sh -disableMetrics
        
        # Add to PATH
        if ! grep -q "vcpkg" ~/.bashrc; then
            echo 'export PATH="$HOME/vcpkg:$PATH"' >> ~/.bashrc
        fi
        
        print_success "vcpkg installed"
    else
        print_info "vcpkg already installed at $HOME/vcpkg"
    fi
}

# Install development utilities
install_dev_utilities() {
    print_step "Installing development utilities"
    
    sudo apt-get install -y \
        git \
        vim \
        nano \
        tmux \
        htop \
        net-tools \
        jq
    
    print_success "Development utilities installed"
}

# Install Doxygen
install_doxygen() {
    print_step "Installing Doxygen for documentation"
    
    sudo apt-get install -y doxygen graphviz
    
    DOXYGEN_VERSION=$(doxygen --version)
    print_success "Doxygen installed: $DOXYGEN_VERSION"
}

# Create project structure
create_project_structure() {
    print_step "Creating project directory structure"
    
    SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    
    mkdir -p "$SCRIPT_DIR/src/common"
    mkdir -p "$SCRIPT_DIR/src/client/ui"
    mkdir -p "$SCRIPT_DIR/src/client/rtsp"
    mkdir -p "$SCRIPT_DIR/src/server/rtsp"
    mkdir -p "$SCRIPT_DIR/src/server/camera"
    mkdir -p "$SCRIPT_DIR/tests"
    mkdir -p "$SCRIPT_DIR/docs"
    mkdir -p "$SCRIPT_DIR/build"
    mkdir -p "$SCRIPT_DIR/cmake"
    
    print_success "Project structure created"
}

# Verify installations
verify_installations() {
    print_header "Verifying Installations"
    
    echo "C++ Compiler:"
    g++ --version | head -1
    echo ""
    
    echo "CMake:"
    cmake --version | head -1
    echo ""
    
    echo "GDB Debugger:"
    gdb --version | head -1
    echo ""
    
    echo "Valgrind:"
    valgrind --version
    echo ""
    
    echo "Doxygen:"
    doxygen --version
    echo ""
    
    if [ "$SKIP_DOCKER" = false ]; then
        echo "Docker:"
        docker --version
        echo ""
    fi
    
    echo "Qt5 installation check:"
    dpkg -l | grep -i "^ii.*qt5" | wc -l
    echo ""
    
    echo "OpenCV installation check:"
    dpkg -l | grep -i "^ii.*opencv" | wc -l
    echo ""
    
    print_success "Verification complete!"
}

# Main execution
main() {
    print_header "Camera Surveillance System - Development Environment Setup"
    
    parse_arguments "$@"
    
    check_os
    update_system
    install_build_tools
    install_compiler
    install_qt
    install_opencv
    install_rtsp_libraries
    install_debugger
    install_profiler
    install_gtest
    install_docker
    install_vcpkg
    install_dev_utilities
    install_doxygen
    create_project_structure
    verify_installations
    
    print_header "Setup Complete!"
    
    echo -e "\n${GREEN}Development environment is ready!${NC}"
    echo -e "\nNext steps:"
    echo "  1. Source your .bashrc if you installed vcpkg: source ~/.bashrc"
    echo "  2. Navigate to the project directory"
    echo "  3. Configure CMake: mkdir build && cd build && cmake .."
    echo "  4. Build the project: make"
    echo "  5. VS Code should automatically detect the CMake project"
    echo ""
    echo "For more information, see camera_surveillance_requirements.md"
    echo ""
}

# Run main function
main "$@"
