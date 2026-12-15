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
