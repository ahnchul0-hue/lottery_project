# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains **two distinct lottery prediction systems** for Korean lottery (동행복권 로또) analysis:

### Lottery_2509 - Web-Based Prediction System
A complete web application with FastAPI backend, database storage, and ML-powered predictions.

### Lottery_2510 - Hive-Mind AI System
An advanced distributed AI system using PyTorch transformers and multiple specialized agents for collaborative prediction.

## Project Structure

```
Lottery_project/
├── Lottery_2509/          # Web-based system (SQLite + FastAPI)
│   ├── backend/           # FastAPI application
│   ├── frontend/          # HTML/JS web interface
│   ├── ml_models/         # ML prediction engines
│   ├── database/          # SQLite database and migrations
│   └── tests/            # Test suites
└── Lottery_2510/          # Hive-Mind AI system (PyTorch + Redis)
    ├── src/              # Source code
    ├── config/           # YAML configurations
    ├── scripts/          # Startup and utility scripts
    └── monitoring/       # Grafana/Prometheus setup
```

## Common Development Commands

### Lottery_2509 System
```bash
# Backend development
cd Lottery_2509/backend
uvicorn main:app --reload --host 0.0.0.0 --port 8000

# Run ML predictions
cd Lottery_2509/ml_models
python enhanced_predictor.py

# Database migration
cd Lottery_2509
python database/migrate.py

# Run tests
pytest tests/ -v

# Frontend access
# Open Lottery_2509/frontend/index.html in browser
```

### Lottery_2510 System
```bash
# Quick start with auto-setup
cd Lottery_2510
./scripts/quick_start.sh

# Manual development server
python scripts/startup.py server --env development

# Docker full stack
docker-compose up -d

# Database initialization
python scripts/init_database.py init

# System verification
python scripts/init_database.py verify
```

## Architecture Overview

### Lottery_2509 Architecture
- **Backend**: FastAPI with SQLite database
- **ML Engine**: scikit-learn ensemble methods
- **Frontend**: Vanilla HTML/CSS/JavaScript
- **Data Flow**: res.json → SQLite → ML models → Web interface
- **Deployment**: Docker with nginx

### Lottery_2510 Architecture  
- **Core**: Hive-Mind distributed agent system
- **ML Stack**: PyTorch transformers + scikit-learn ensembles
- **Agents**: 4 specialized AI agents (Pattern, Statistical, Cognitive, Ensemble)
- **Storage**: Hybrid SQLite + Redis architecture
- **Monitoring**: Prometheus + Grafana + Loki
- **Communication**: Advanced message bus with priority queues

## Key Technical Components

### Machine Learning Models
Both systems implement machine-specific strategies for lottery machines (호기):

- **1호기 (Machine 1)**: Conservative strategy, high-frequency numbers
- **2호기 (Machine 2)**: Balanced optimization, even distribution
- **3호기 (Machine 3)**: Creative strategy, odd number preference

### Data Processing
- **Input**: Historical lottery draw data (140+ records)
- **Analysis**: Frequency patterns, AC values, sum distributions
- **Output**: Predicted number sets with confidence scores

### Database Schema
Core tables across both systems:
- `lottery_draws`: Historical draw data with machine types
- `predictions`: Generated predictions with metadata
- `analysis_results`: Performance metrics and validation

## Development Workflows

### Lottery_2509 Development
1. **Backend changes**: Modify FastAPI routes in `backend/api/`
2. **ML improvements**: Update models in `ml_models/`
3. **Frontend updates**: Edit HTML/JS in `frontend/`
4. **Database changes**: Create migrations in `database/`

### Lottery_2510 Development
1. **Agent modifications**: Update agents in `src/hive_mind/agents/`
2. **ML model changes**: Modify `src/hive_mind/models/`
3. **Configuration**: Update YAML files in `config/`
4. **Services**: Modify `src/hive_mind/services/`

## Testing

### Lottery_2509 Testing
```bash
# Unit tests
pytest tests/unit/

# Integration tests  
pytest tests/integration/

# Performance tests
python test_performance.py

# ML system validation
python test_ml_system.py
```

### Lottery_2510 Testing
```bash
# Full test suite
pytest tests/

# System demo
python scripts/startup.py demo

# Performance benchmarks
curl http://localhost:8000/api/monitoring/metrics
```

## Deployment

### Lottery_2509 Deployment
```bash
# Production Docker
docker-compose -f docker-compose.production.yml up -d

# Check status
curl http://localhost:8000/docs
```

### Lottery_2510 Deployment
```bash
# Full stack deployment
docker-compose up -d

# Health check
curl http://localhost:8000/api/monitoring/health

# Grafana dashboard
# http://localhost:3000 (admin/hivemind2024)
```

## API Endpoints

### Common Prediction API
Both systems expose similar core endpoints:

```bash
# Generate predictions
POST /api/predictions/generate
{
  "machine_type": "2호기",
  "sets_count": 5,
  "algorithm": "ensemble"
}

# System health
GET /api/monitoring/health

# Performance metrics  
GET /api/monitoring/metrics
```

## Configuration Files

### Lottery_2509 Configuration
- `backend/config/settings.py`: FastAPI settings
- `requirements.txt`: Python dependencies
- `docker-compose.yml`: Container orchestration

### Lottery_2510 Configuration
- `config/development.yaml`: Development environment
- `config/production.yaml`: Production environment  
- `requirements.txt`: Comprehensive ML dependencies
- `docker-compose.yml`: Full stack with monitoring

## Important Considerations

### Data Requirements
- Both systems require `res.json` with historical lottery data
- Minimum 100+ historical draws for stable predictions
- Machine type classification is critical for accuracy

### Performance Targets
- **Lottery_2509**: <500ms response time, 99% uptime
- **Lottery_2510**: <200ms response time, 99.9% uptime, <2GB memory

### Security Notes
- API keys required in production environments
- Database access restricted to application layer
- CORS properly configured for web interfaces

### Prediction Accuracy
- Systems use statistical analysis, not guaranteed predictions
- Each machine (호기) has distinct behavioral patterns
- Regular model retraining improves accuracy over time

## Choosing Between Systems

### Use Lottery_2509 When:
- Need simple web interface for predictions
- Prefer traditional ML approaches (scikit-learn)
- Want SQLite-based data storage
- Require lightweight deployment

### Use Lottery_2510 When:
- Need advanced AI with explainable predictions  
- Want distributed agent collaboration
- Require real-time monitoring and metrics
- Need production-grade scalability with Redis caching

Both systems are actively maintained and provide different approaches to the same core problem of lottery number prediction analysis.