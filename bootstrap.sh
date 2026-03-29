#!/bin/bash
sudo apt update
sudo apt install apache2 -y

# Зміна порту на 8008
sudo sed -i "s/Listen 80/Listen ${port}/" /etc/apache2/ports.conf

# Створення папки та index.html
sudo mkdir -p ${doc_root}
echo "<h1>Hello from Terraform!</h1><p>Variant: 15</p><p>Student: Novakovskyi Vitalii</p>" | sudo tee ${doc_root}/index.html
sudo chown -R www-data:www-data ${doc_root}

# Налаштування VirtualHost
cat <<EOF | sudo tee /etc/apache2/sites-available/000-default.conf
<VirtualHost *:${port}>
    ServerName ${srv_name}
    DocumentRoot ${doc_root}
    <Directory ${doc_root}>
        AllowOverride None
        Require all granted
    </Directory>
</VirtualHost>
EOF

sudo systemctl restart apache2