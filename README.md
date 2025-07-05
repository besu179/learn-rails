# Rails Book Project (Chapters 3+)

![Ruby Version](https://img.shields.io/badge/Ruby-3.2.2-red)
![Rails Version](https://img.shields.io/badge/Rails-7.1.3-blueviolet)
![Database](https://img.shields.io/badge/Database-SQLite3-lightgrey)

This repository contains my implementation of the Rails application developed while following **Chapters 3 through 14** of Ruby on Rails Tutorial_ Learn Web Development with Rails, -- Michael Hartl -- 7th, 2022. Unlike the book's examples, this project uses the **latest stable versions** of Ruby (3.2.2) and Rails (7.1.3), with modern practices and security updates applied throughout.

## 📖 Book Progress
```mermaid
journey
    title Learning Progress
    section Chapters Completed
      Chapter 3: 100% :done
      Chapter 4: 100% :done
      Chapter 5: 100% :done
      Chapter 6: 100% :done
      Chapter 7: 100% :done
      Chapter 8: 100% :done
      Chapter 9: 100% :done
      Chapter 10: 100% :done
      Chapter 11: 100% :done
      Chapter 12: 100% :done
      Chapter 13: 100% :done
      Chapter 14: 100% :done
```

## 🚀 Key Features Implemented
- **User Authentication System** (Chapter 6-8)
- **Microposts Functionality** (Chapter 11-12)
- **Following/Followers Relationships** (Chapter 13)
- **RESTful API Endpoints** (Chapter 14)
- **Modern Security Practices** (CSRF protection, encrypted credentials)
- **Responsive UI** with Hotwire/Turbo
- **Continuous Deployment** to Fly.io

## ⚙️ Technology Stack
| Component       | Version           | Notes                          |
|----------------|-------------------|--------------------------------|
| Ruby           | 3.2.2             | Latest stable release          |
| Rails          | 7.1.3             | With import maps              |
| Database       | SQLite3           | Default for development       |
| Testing        | Minitest          | Book's testing framework      |
| Frontend       | Hotwire/Turbo     | Modern Rails approach         |
| Deployment     | Fly.io            | Free tier hosting             |

## 🛠️ Setup Instructions

### Prerequisites
- Ruby 3.2.2 (`rbenv install 3.2.2`)
- Bundler (`gem install bundler`)
- SQLite3 (`sudo apt install sqlite3`)

### Installation
```bash
# Clone repository
git clone https://github.com/BESU179/rails-book-project.git
cd rails-book-project

# Install dependencies
bundle install
yarn install

# Setup database
rails db:migrate

# Load sample data
rails db:seed

# Start server
rails server
```

Visit `http://localhost:3000` to access the application.

### Default Login Credentials
```
Email: example@railstutorial.org
Password: foobar
```

## 🧪 Running Tests
```bash
rails test:all      # Run all tests
rails test:system   # Run system tests only
rails test:models   # Run model tests only
```

## 🌐 Deployment
This app is automatically deployed to Fly.io on every push to `main`:

```bash
# Access production app
fly open

# View logs
fly logs
```

Production URL: [https://your-app.fly.dev](https://your-app.fly.dev)

## 📚 Book vs. Implementation Differences
| Book Recommendation | My Implementation |
|----------------------|-------------------|
| Ruby 2.7+ | Ruby 3.2.2 |
| Rails 6.1+ | Rails 7.1.3 |
| Heroku | Fly.io |
| Sprockets | Import Maps |
| jQuery | Hotwire/Turbo |
| `render text:` | `render plain:` |

## 📈 Learning Milestones
```mermaid
gantt
    title Development Timeline
    dateFormat  YYYY-MM-DD
    section Core Concepts
    User Model/Auth      :done,    des1, 2023-10-01, 7d
    Microposts           :done,    des2, 2023-10-08, 5d
    Following/Followers  :done,    des3, 2023-10-13, 4d
    section Advanced
    API Development      :done,    des4, 2023-10-17, 6d
    Production Deployment :done,    des5, 2023-10-23, 2d
```

## 🤝 Contribution
While this is primarily a learning project, I welcome:
- Security vulnerability reports
- Suggestions for modernizing legacy patterns
- Documentation improvements

**Note**: This project follows a book's structure - please don't submit feature requests that deviate from the learning objectives.

## 📜 License
This educational project is MIT licensed, but the book content remains copyright of its original author.
