# PRAKTIKUM 13

# 13.1-13.3
```
#!/bin/sh
read -p "Sisesta nimi: " nimi
read -p "Sisesta eriala: " eriala
read -p "Sisesta matriklinumber: " matrikkel

echo "Nimi: $nimi"
echo "Eriala: $eriala"
echo "Matriklinumber: $matrikkel"
```


# 13.4

```
#!/bin/sh

for f in ./*
do
        case $f in
                *"$1") [ -f "$f" ] && mv "$f" "${f%"$1"}$2";;
        esac
done
```

# 13.5

```
#!/bin/bash


if [ -z "$1" ]; then
    echo "Kasutus: $0 protsessi_nimi"
    exit 1
fi

IFS=$'\n'


for line in $(ps -A)
do
    pid=$(echo " $line" | tr -s ' ' | cut -d ' ' -f2)
    nimi=$(echo " $line" | tr -s ' ' | cut -d ' ' -f5)

    if [ "$nimi" = "$1" ]; then
        echo "PID: $pid  Nimi: $nimi"
    fi
done

```
