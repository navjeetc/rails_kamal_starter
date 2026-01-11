# Deployment Checklist

This checklist will guide you through preparing and deploying your Rails app with Kamal.

## ✅ Pre-Deployment Steps

### 1. Create .kamal/secrets File

```bash
cp .kamal/secrets-example .kamal/secrets
```

Then edit `.kamal/secrets` with your actual values:

```bash
# Docker registry password (for Docker Hub)
KAMAL_REGISTRY_PASSWORD=your_docker_hub_password_here

# Rails master key (from config/master.key)
RAILS_MASTER_KEY=your_rails_master_key_here
```

**To get your Rails master key:**
```bash
cat config/master.key
```

### 2. Update config/deploy.yml

Edit `config/deploy.yml` and replace the following placeholders:

- **Line 5**: `image: your-dockerhub-username/myapp`
  - Replace `your-dockerhub-username` with your actual Docker Hub username
  
- **Line 10**: `- YOUR_SERVER_IP`
  - Replace with your actual server IP address (e.g., `192.168.1.100`)
  
- **Lines 16-17**: Domain names
  - Replace `yourdomain.com` with your actual domain
  - Replace `www.yourdomain.com` with your www subdomain (or remove if not needed)
  
- **Line 34**: `username: your-dockerhub-username`
  - Replace with your actual Docker Hub username (same as line 5)

### 3. Update Production Configuration

Edit `config/environments/production.rb` and update:

- **Lines 46-47**: Replace `yourdomain.com` with your actual domain
- **Line 56**: Replace `noreply@yourdomain.com` with your actual email
- **Line 61**: Update `config.hosts` array with your actual domains

### 4. Update Other Files (Optional)

- `app/mailers/application_mailer.rb` - Update default from email
- `app/views/layouts/application.html.erb` - Update canonical URL domain
- `public/robots.txt` - Update sitemap URL

## 🚀 Deployment Commands

### First Time Setup

```bash
# This will install Docker on your server and set everything up
kamal setup
```

### Subsequent Deployments

```bash
# Deploy updates
kamal deploy
```

### Useful Commands

```bash
# Check deployment status
kamal app details

# View logs
kamal app logs
kamal app logs --follow

# SSH into the server
kamal app exec -i bash

# Rollback to previous version
kamal rollback

# Stop the application
kamal app stop

# Start the application
kamal app start

# Restart the application
kamal app restart
```

## 🔍 Verification Steps

After deployment, verify:

1. **App is running**: Visit `https://yourdomain.com`
2. **SSL is working**: Check for HTTPS and valid certificate
3. **Health check**: Visit `https://yourdomain.com/up`
4. **Logs are clean**: Run `kamal app logs` and check for errors

## 🐛 Troubleshooting

### If deployment fails:

1. Check logs: `kamal app logs`
2. Verify secrets are correct: `.kamal/secrets`
3. Ensure server has Docker installed: `kamal server bootstrap`
4. Check server connectivity: `ssh deploy@YOUR_SERVER_IP`

### Common Issues:

- **Docker Hub authentication fails**: Check `KAMAL_REGISTRY_PASSWORD` in `.kamal/secrets`
- **App won't start**: Check `RAILS_MASTER_KEY` is correct
- **SSL certificate fails**: Ensure DNS points to server and ports 80/443 are open
- **Database errors**: Check storage volume is mounted correctly

## 📋 Server Requirements

Your server should have:
- Ubuntu 22.04+ (recommended)
- At least 1GB RAM (2GB+ recommended)
- Docker installed (Kamal can install this for you)
- SSH access with key-based authentication
- Ports 80 and 443 open
- A non-root user with sudo privileges (named `deploy` by default)

## 🔐 Security Notes

- **Never commit** `.kamal/secrets` to version control
- **Never commit** `config/master.key` to version control
- Keep your Docker Hub credentials secure
- Use strong passwords for all services
- Regularly update dependencies: `bundle update`

## 📝 Post-Deployment

After successful deployment:

1. Test all major features of your application
2. Set up monitoring (optional but recommended)
3. Configure backups for your SQLite databases
4. Set up a custom domain with your DNS provider
5. Consider setting up a staging environment

## ✨ Ready to Deploy?

Once you've completed steps 1-4 above, run:

```bash
kamal setup
```

Good luck! 🚀
