#!/usr/bin/bash
# usage: ./scale.sh 5


X="${1:?Usage: $0 <number_of_nodes>}"
IMAGE="images:ubuntu/24.04"

for i in $(seq 1 "$X"); do
  incus launch "$IMAGE" "node${i}" &
done
wait

for i in $(seq 1 "$X"); do
  until [ -n "$(incus list "node${i}" -c 4 --format csv | cut -d' ' -f1)" ]; do
    sleep 2
  done
done

printf "%-8s %s\n" "NAME" "IPV4"
for i in $(seq 1 "$X"); do
  ip=$(incus list "node${i}" -c 4 --format csv | cut -d' ' -f1)
  printf "%-8s %s\n" "node${i}" "$ip"
done
