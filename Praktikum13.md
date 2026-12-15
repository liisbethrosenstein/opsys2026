# PRAKTIKUM 13
Praktikumis harjutasin Linuxis skriptide loomist. Sain parema ülevaate, miks AI poolt tehtud koodist peaks päriselt aru saama ja mida seal kontrollima peab.

# 13.1-13.3
```
#!/bin/sh
echo "Tere, $1"
read -p "Sisesta nimi: " nimi
read -p "Sisesta eriala: " eriala
read -p "Sisesta matriklinumber: " matrikkel

echo "Nimi: $nimi"
echo "Eriala: $eriala"
echo "Matriklinumber: $matrikkel"
```
<img width="1372" height="999" alt="image" src="https://github.com/user-attachments/assets/090bd416-b287-4022-8d8e-77a2e47aa8af" />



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

<img width="1310" height="757" alt="image" src="https://github.com/user-attachments/assets/ea17e3df-25e6-455e-9847-94bf0d51cacb" />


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
<img width="1052" height="604" alt="image" src="https://github.com/user-attachments/assets/ad685187-bf94-4353-8e55-1a154850dc00" />

# 13.6

```
aste() {
        nr1=$1
        nr2=$2
        nr=1
        while [ "$nr2" -gt 0 ]
        do
                nr=$((nr1*nr))
                nr2=$((nr2-1))
        done
        echo $nr
}

aste "$1" "$2"

```
<img width="1314" height="730" alt="image" src="https://github.com/user-attachments/assets/81073851-ab5a-4189-b257-02922a7bb313" />


# 13.7
<img width="1900" height="962" alt="image" src="https://github.com/user-attachments/assets/dd071ebb-79c0-4a40-8f7d-0b3a6a38869f" />
<img width="1913" height="1114" alt="image" src="https://github.com/user-attachments/assets/cbfbf549-3b5e-4d17-be2c-e9b0cc826d8d" />
<img width="669" height="643" alt="image" src="https://github.com/user-attachments/assets/805482c7-eb81-499b-ba0f-4410013c3d26" />


# 13.8
<img width="1311" height="728" alt="Screenshot 2026-12-15 221726" src="https://github.com/user-attachments/assets/c60bd0a9-6fd3-4cd7-bf0a-f59010ca409f" />

# 13.9
<img width="1385" height="1017" alt="Screenshot 2026-12-15 225833" src="https://github.com/user-attachments/assets/8bbd82b6-fe16-4341-a187-f5e2dfa2e5c5" />


<img width="1377" height="1022" alt="image" src="https://github.com/user-attachments/assets/a4b03221-abf5-4bbc-8bd5-5aca0c0c3ecb" />

