#!/bin/bash

################################################################################
# Camera Surveillance System - Development Environment Setup Manager (macOS)
#
# This script sets up the complete development environment for the Camera
# Surveillance System project based on camera_surveillance_requirements.md,
# using Homebrew as the package manager for macOS.
#
# Usage: ./setup-dev-environment-macos.sh [--help] [--skip-docker] [--skip-vcpkg]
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
Camera Surveillance System - Development Environment Setup (macOS)

Usage: ./setup-dev-environment-macos.sh [OPTIONS]

Options:
    --help              Show this help message
    --skip-docker       Skip Docker Desktop installation
    --skip-vcpkg        Skip vcpkg installation

Examples:
    ./setup-dev-environment-macos.sh
    ./setup-dev-environment-macos.sh --skip-docker
    ./setup-dev-environment-macos.sh --skip-docker --skip-vcpkg

This script will install (via Homebrew):
    - Xcode Command Line Tools (clang/clang++, git, make)
    - Build tools (CMake)
    - Qt5 development libraries
    - OpenCV 4.x for video processing
    - RTSP/H.264 streaming libraries (live555, FFmpeg)
    - GDB debugger (note: requires manual code-signing on macOS)
    - Google Test framework
    - Docker Desktop (optional, cask)
    - vcpkg C++ package manager (optional)
    - Doxygen + Graphviz for documentation

Note: Valgrind is NOT supported on modern macOS (no Apple Silicon build).
      Use Xcode Instruments or AddressSanitizer (-fsanitize=address) instead.
EOF
}

# Check OS
check_os() {
    print_step "Checking operating system"

    if [[ "$OSTYPE" != "darwin"* ]]; then
        print_error "This script is designed for macOS only. Use setup-dev-environment.sh on Ubuntu/Debian."
        exit 1
    fi

    print_success "OS: $(sw_vers -productName) $(sw_vers -productVersion)"
}

# Check/install Homebrew
check_homebrew() {
    print_step "Checking Homebrew installation"

    if ! command -v brew &> /dev/null; then
        print_info "Homebrew not found, installing..."
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    print_success "Homebrew: $(brew --version | head -1)"
}

# Update Homebrew
update_system() {
    print_step "Updating Homebrew"
    brew update
    print_success "Homebrew updated"
}

# Install Xcode Command Line Tools (provides clang, git, make)
install_build_tools() {
    print_step "Installing Xcode Command Line Tools"

    if ! xcode-select -p &> /dev/null; then
        xcode-select --install
        print_info "A dialog may have opened to install Command Line Tools. Re-run this script after it completes."
    else
        print_success "Xcode Command Line Tools already installed"
    fi

    brew install cmake pkg-config wget curl
    print_success "Build tools installed"
}

# Install C++ compiler info (clang ships with Xcode CLT)
install_compiler() {
    print_step "Verifying C++ compiler (clang++ with C++17/C++20 support)"

    CLANG_VERSION=$(clang++ --version | head -1)
    print_success "Compiler available: $CLANG_VERSION"
}

# Install Qt5
install_qt() {
    print_step "Installing Qt5 development libraries"

    brew install qt@5
    print_success "Qt5 libraries installed"
}

# Install OpenCV
install_opencv() {
    print_step "Installing OpenCV 4.x libraries"

    brew install opencv
    print_success "OpenCV libraries installed"
}

# Install RTSP/H.264 libraries
install_rtsp_libraries() {
    print_step "Installing RTSP/H.264 streaming libraries"

    brew install ffmpeg
    print_info "live555 is not packaged in Homebrew; the project's requirements allow Live555 OR ffmpeg for RTSP/H.264, so ffmpeg alone is sufficient."
    print_info "If Live555 is specifically required, build it from source: http://live555.com/liveMedia/public/live555-latest.tar.gz"
    print_success "RTSP/H.264 libraries installed"
}

# Install debugger
install_debugger() {
    print_step "Installing GDB debugger"

    brew install gdb
    print_info "GDB on macOS requires a self-signed code-signing certificate to attach to processes."
    print_info "See: https://sourceware.org/gdb/wiki/PermissionsDarwin"
    print_success "GDB installed"
}

# Note on profiler (Valgrind unsupported on macOS)
install_profiler() {
    print_step "Memory profiler"

    print_info "Valgrind does not support modern macOS (especially Apple Silicon)."
    print_info "Use 'leaks', Xcode Instruments, or build with -fsanitize=address,undefined instead."
}

# Install Google Test
install_gtest() {
    print_step "Installing Google Test (gtest)"

    brew install googletest
    print_success "Google Test installed"
}

# Install Docker
install_docker() {
    if [ "$SKIP_DOCKER" = true ]; then
        print_info "Skipping Docker installation"
        return
    fi

    print_step "Installing Docker Desktop"

    brew install --cask docker
    print_success "Docker Desktop installed (launch it once from Applications to finish setup)"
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

        SHELL_RC="$HOME/.zshrc"
        if ! grep -q "vcpkg" "$SHELL_RC" 2>/dev/null; then
            echo 'export PATH="$HOME/vcpkg:$PATH"' >> "$SHELL_RC"
        fi

        print_success "vcpkg installed"
    else
        print_info "vcpkg already installed at $HOME/vcpkg"
    fi
}

# Install development utilities
install_dev_utilities() {
    print_step "Installing development utilities"

    brew install git vim nano tmux htop jq
    print_success "Development utilities installed"
}

# Install Doxygen
install_doxygen() {
    print_step "Installing Doxygen for documentation"

    brew install doxygen graphviz
    print_success "Doxygen installed: $(doxygen --version)"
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
    clang++ --version | head -1
    echo ""

    echo "CMake:"
    cmake --version | head -1
    echo ""

    echo "GDB Debugger:"
    gdb --version | head -1 2>/dev/null || print_info "gdb not found on PATH"
    echo ""

    echo "Doxygen:"
    doxygen --version
    echo ""

    if [ "$SKIP_DOCKER" = false ]; then
        echo "Docker:"
        docker --version 2>/dev/null || print_info "Docker Desktop installed but not yet launched"
        echo ""
    fi

    echo "Qt5 installation check:"
    brew list --versions qt@5 2>/dev/null || print_info "qt@5 not found"
    echo ""

    echo "OpenCV installation check:"
    pkg-config --modversion opencv4 2>/dev/null || brew list --versions opencv
    echo ""

    print_success "Verification complete!"
}

# Main execution
main() {
    print_header "Camera Surveillance System - Development Environment Setup (macOS)"

    parse_arguments "$@"

    check_os
    check_homebrew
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
    echo "  1. Restart your terminal (or 'source ~/.zshrc') to pick up vcpkg PATH changes"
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
