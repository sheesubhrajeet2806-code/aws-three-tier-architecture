
#!/bin/bash

dnf update -y
dnf install -y httpd

systemctl enable httpd
systemctl start httpd

cat <<'EOF' > /var/www/html/index.html
<html>
<head>
    <title>AWS Three Tier Architecture</title>
</head>
<body>
    <h1>Welcome to Project 1</h1>
    <h2>AWS Three Tier Architecture</h2>
    <p>EC2 Application Server is running successfully!</p>
</body>
</html>
EOF
