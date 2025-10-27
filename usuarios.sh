#!/bin/bash

# Nombre del grupo
GRUPO="administradores"

# Cantidad de usuarios a crear
CANTIDAD=5

# Crear el grupo si no existe
if ! getent group "$GRUPO" > /dev/null; then
    echo "[*] Creando grupo $GRUPO..."
    sudo groupadd "$GRUPO"
fi

 # Array para guardar los usuarios creados
USUARIOS=()

echo "[*] Creando $CANTIDAD usuarios y agregándolos al grupo $GRUPO..."
for i in $(seq 1 $CANTIDAD); do
    # Generar nombre aleatorio
    USER="user$(openssl rand -hex 3)"

    # Crear usuario sin home y con shell /bin/false para que no pueda loguear
    sudo useradd -M -s /bin/false -G "$GRUPO" "$USER"

    if [ $? -eq 0 ]; then
        echo "[+] Usuario $USER creado y agregado al grupo $GRUPO"
        USUARIOS+=("$USER")
    else
        echo "[-] Error al crear usuario $USER"
    fi
done

echo
echo "[*] Verificando estado del grupo $GRUPO ANTES de borrar:"
getent group "$GRUPO"
echo

# Borrado automático
echo "[*] Borrando usuarios creados (con la opción -r)..."
for USER in "${USUARIOS[@]}"; do
    # Usamos -r para borrar también el grupo privado del usuario
    sudo userdel -r "$USER"
    echo "[-] Usuario $USER y su grupo privado eliminados"
done

echo
echo "[*] Verificando estado del grupo $GRUPO DESPUÉS de borrar:"
getent group "$GRUPO"

echo "[*] Proceso completado."
