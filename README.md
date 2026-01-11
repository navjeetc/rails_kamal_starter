# Rails + Kamal Starter Template

A production-ready Ruby on Rails 8 starter template with Kamal deployment configuration. This template includes modern Rails defaults with Hotwire, Tailwind CSS, and everything needed to deploy to any server using Docker.

## 🚀 Features

- **Rails 8.0** with modern defaults
- **Hotwire** (Turbo + Stimulus) for reactive interfaces
- **Tailwind CSS** for styling
- **Kamal** for zero-downtime Docker deployments
- **SQLite** optimized for production with Solid Queue, Cache, and Cable
- **Thruster** for HTTP caching and X-Sendfile acceleration
- Ready for deployment to any VPS (DigitalOcean, Linode, AWS, etc.)

## 📋 Prerequisites

- Ruby 3.3+ (check `.ruby-version` file)
- Node.js 18+ (for asset compilation)
- Docker (for Kamal deployment)
- A server with SSH access (for deployment)

## 🛠️ Local Development Setup

### 1. Clone and Setup

```bash
# Clone or copy this template
git init
git add .
git commit -m "Initial commit"

# Install dependencies
bundle install

# Setup database
bin/rails db:setup

# Start development server
bin/dev
```

Visit `http://localhost:3000` to see your app running.

### 2. Customize Your Application

1. **Update application name** throughout the codebase:
   - Search and replace "myapp" with your app name
   - Update `config/application.rb` module name
   - Update `config/deploy.yml` service and image names

2. **Customize the homepage**:
   - Edit `app/views/welcome/index.html.erb`
   - Update styles in `app/assets/stylesheets/application.tailwind.css`

3. **Add your features**:
   - Generate models: `bin/rails g model YourModel`
   - Generate controllers: `bin/rails g controller YourController`
   - Add routes in `config/routes.rb`

## 🚢 Deployment with Kamal

### 1. Prepare Your Server

Set up a VPS with:
- Ubuntu 22.04+ (recommended)
- Docker installed
- SSH access with key-based authentication
- A non-root user with sudo privileges

```bash
# On your server, create a deploy user
sudo adduser deploy
sudo usermod -aG docker deploy
sudo usermod -aG sudo deploy
```

### 2. Configure Deployment

1. **Update `config/deploy.yml`**:
   ```yaml
   service: your-app-name
   image: your-dockerhub-username/your-app-name
   servers:
     web:
       - YOUR_SERVER_IP
   proxy:
     ssl: true
     hosts:
       - yourdomain.com
       - www.yourdomain.com
   registry:
     username: your-dockerhub-username
     password:
       - KAMAL_REGISTRY_PASSWORD
   ssh:
     user: deploy
   ```

2. **Create `.kamal/secrets`** (copy from `.kamal/secrets-example`):
   ```bash
   cp .kamal/secrets-example .kamal/secrets
   ```

3. **Edit `.kamal/secrets`** with your actual values:
   ```bash
   KAMAL_REGISTRY_PASSWORD=your_docker_hub_password
   RAILS_MASTER_KEY=your_rails_master_key_from_config_master_key
   ```

### 3. Deploy

```bash
# First time setup (installs Docker, sets up server)
kamal setup

# Subsequent deployments
kamal deploy

# Check deployment status
kamal app logs
kamal app details
```

### 4. SSL Certificates

Kamal automatically provisions SSL certificates via Let's Encrypt when you deploy. Make sure:
- Your domain DNS points to your server IP
- Ports 80 and 443 are open on your server

## 📝 Common Tasks

### Update Dependencies

```bash
bundle update
bin/rails tailwindcss:build
```

### Run Tests

```bash
bin/rails test
bin/rails test:system
```

### Database Migrations

```bash
# Create migration
bin/rails g migration AddFieldToModel field:type

# Run migrations locally
bin/rails db:migrate

# Deploy with migrations
kamal deploy
```

### Rollback Deployment

```bash
kamal rollback
```

### View Logs

```bash
kamal app logs
kamal app logs --follow
```

## 🔧 Configuration Files

- **`config/deploy.yml`** - Kamal deployment configuration
- **`.kamal/secrets`** - Sensitive deployment credentials (gitignored)
- **`config/database.yml`** - Database configuration
- **`Dockerfile`** - Docker image definition
- **`config/tailwind.config.js`** - Tailwind CSS configuration

## 🗄️ Database

This template uses SQLite by default, which is suitable for small to medium applications. For production:

- SQLite databases are stored in `storage/` directory
- The `storage/` directory is mounted as a Docker volume for persistence
- Includes separate databases for cache, queue, and cable

To switch to PostgreSQL or MySQL, update `config/database.yml` and `Gemfile`.

## 🔐 Security

- Keep `.kamal/secrets` secure and never commit it
- Rotate your `RAILS_MASTER_KEY` regularly
- Use environment variables for sensitive data
- Keep dependencies updated: `bundle update`

## 📚 Additional Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Kamal Documentation](https://kamal-deploy.org/)
- [Hotwire Documentation](https://hotwired.dev/)
- [Tailwind CSS Documentation](https://tailwindcss.com/)

## 🤝 Contributing

This is a starter template. Fork it, customize it, and make it your own!

## 📄 License

This template is available as open source under the terms of the MIT License.
