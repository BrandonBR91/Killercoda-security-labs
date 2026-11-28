#!/bin/bash
export DEBIAN_FRONTEND=noninteractive
apt-get update -y >/dev/null 2>&1 || true
apt-get install -y jq >/dev/null 2>&1 || true
mkdir -p /root
: > /root/winsec.json
for i in $(seq 1 20); do
  echo "{\"EventID\":4625,\"TargetUserName\":\"Administrator\",\"IpAddress\":\"45.133.1.77\",\"LogonType\":3}" >> /root/winsec.json
done
echo '{"EventID":4625,"TargetUserName":"jsmith","IpAddress":"10.0.0.9","LogonType":3}' >> /root/winsec.json
echo '{"EventID":4625,"TargetUserName":"jsmith","IpAddress":"10.0.0.9","LogonType":3}' >> /root/winsec.json
echo '{"EventID":4624,"TargetUserName":"Administrator","IpAddress":"45.133.1.77","LogonType":10}' >> /root/winsec.json
echo '{"EventID":4672,"TargetUserName":"Administrator","IpAddress":"45.133.1.77"}' >> /root/winsec.json
echo '{"EventID":4720,"TargetUserName":"svc_backup2","SubjectUserName":"Administrator"}' >> /root/winsec.json

# Tell the foreground script setup is finished.
touch /tmp/.lab-ready
