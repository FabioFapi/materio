image_name := "materio"
default_tag := "latest"
bib_image := "quay.io/centos-bootc/bootc-image-builder:latest"

# Build the container image locally
build target_image=image_name tag=default_tag:
    podman build \
        --tag "localhost/{{ target_image }}:{{ tag }}" \
        --file Containerfile \
        .

# Build a QCOW2 VM image
build-qcow2 target_image=image_name tag=default_tag:
    sudo podman run \
        --rm \
        -it \
        --privileged \
        --pull=newer \
        --security-opt label=type:unconfined_t \
        -v $(pwd)/output:/output \
        -v /var/lib/containers/storage:/var/lib/containers/storage \
        {{ bib_image }} \
        build \
        --type qcow2 \
        --rootfs xfs \
        "localhost/{{ target_image }}:{{ tag }}"

# Build an ISO installer
build-iso target_image=image_name tag=default_tag:
    sudo podman run \
        --rm \
        -it \
        --privileged \
        --pull=newer \
        --security-opt label=type:unconfined_t \
        -v $(pwd)/output:/output \
        -v /var/lib/containers/storage:/var/lib/containers/storage \
        {{ bib_image }} \
        build \
        --type anaconda-iso \
        --rootfs xfs \
        "localhost/{{ target_image }}:{{ tag }}"

# Run a VM from the QCOW2 image
run-vm-qcow2 target_image=image_name tag=default_tag:
    qemu-system-x86_64 \
        -enable-kvm \
        -m 4G \
        -cpu host \
        -smp 4 \
        -drive file=output/qcow2/disk.qcow2,format=qcow2 \
        -display gtk

# Clean build artifacts
clean:
    rm -rf output/

# Check Justfile/script syntax
check:
    just --fmt --check --unstable
    shellcheck build_files/build.sh

# Fix Justfile formatting
fix:
    just --fmt --unstable

# Lint shell scripts
lint:
    shellcheck build_files/build.sh

# Format shell scripts
format:
    shfmt -w build_files/build.sh
