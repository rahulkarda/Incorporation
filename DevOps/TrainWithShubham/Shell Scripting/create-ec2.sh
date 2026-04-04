# This script automates EC2 provisioning using AWS CLI with proper error handling, polling mechanism, and modular functions
#It ensures reliability using strict bash settings and validates resource creation before proceeding

#!/bin/bash
set -euo pipefail

install_awscli() {
    echo "Installing AWS CLI..."
    curl -s "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
    sudo apt-get install -y unzip &> /dev/null
    unzip -q awscliv2.zip
    sudo ./aws/install
    rm -rf awscliv2.zip ./aws
}

check_aws() {
    if ! command -v aws &> /dev/null; then
        install_awscli
    fi

    if ! aws sts get-caller-identity &> /dev/null; then
        echo "AWS CLI not configured. Run: aws configure"
        exit 1
    fi
}

wait_for_instance() {
    local instance_id="$1"

    echo "Waiting for instance to run..."

    for i in {1..30}; do
        state=$(aws ec2 describe-instances \
            --instance-ids "$instance_id" \
            --query 'Reservations[0].Instances[0].State.Name' \
            --output text)

        if [[ "$state" == "running" ]]; then
            echo "Instance is running."
            return
        fi

        sleep 10
    done

    echo "Timeout waiting for instance."
    exit 1
}

create_ec2_instance() {
    instance_id=$(aws ec2 run-instances \
        --image-id "$AMI_ID" \
        --instance-type "$INSTANCE_TYPE" \
        --key-name "$KEY_NAME" \
        --subnet-id "$SUBNET_ID" \
        --security-group-ids $SECURITY_GROUP_IDS \
        --region "$REGION" \
        --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$INSTANCE_NAME}]" \
        --query 'Instances[0].InstanceId' \
        --output text)

    echo "Created instance: $instance_id"
    wait_for_instance "$instance_id"
}

main() {
    check_aws

    AMI_ID="ami-0abcdef12345"   # replace
    INSTANCE_TYPE="t2.micro"
    KEY_NAME="your-key"
    SUBNET_ID="subnet-xyz"
    SECURITY_GROUP_IDS="sg-xyz"
    REGION="ap-south-1"
    INSTANCE_NAME="Demo-Instance"

    create_ec2_instance
}

main "$@"