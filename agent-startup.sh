chmod +x agent-startup.sh
echo "Starting personal assistant agent..."

# docker start up and testing
echo "Starting database setup..."
docker compose up -d pgadmin

echo "Database setup complete!"

# python start up and initial testing