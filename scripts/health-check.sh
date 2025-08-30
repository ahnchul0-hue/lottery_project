#!/bin/bash
# 🔍 Health Check Script for Both Lottery Systems
# Unified health monitoring for development and production

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
LOTTERY_2509_URL="http://localhost:8000"
LOTTERY_2510_URL="http://localhost:8001"
TIMEOUT=10

# Logging
log_info() {
    echo -e "${BLUE}[INFO] $1${NC}"
}

log_success() {
    echo -e "${GREEN}[OK] $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}[WARN] $1${NC}"
}

log_error() {
    echo -e "${RED}[ERROR] $1${NC}"
}

# Check HTTP endpoint
check_http() {
    local url=$1
    local name=$2
    local expected_code=${3:-200}
    
    log_info "Checking $name at $url"
    
    local response
    response=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout $TIMEOUT "$url" 2>/dev/null)
    
    if [[ "$response" -eq "$expected_code" ]]; then
        log_success "$name is responding (HTTP $response)"
        return 0
    else
        log_error "$name is not responding properly (HTTP $response)"
        return 1
    fi
}

# Check service with JSON response
check_json_endpoint() {
    local url=$1
    local name=$2
    local key=$3
    local expected_value=$4
    
    log_info "Checking $name JSON endpoint"
    
    local response
    response=$(curl -s --connect-timeout $TIMEOUT "$url" 2>/dev/null)
    
    if [[ -n "$response" ]]; then
        if command -v jq &> /dev/null; then
            local actual_value
            actual_value=$(echo "$response" | jq -r ".$key" 2>/dev/null)
            if [[ "$actual_value" == "$expected_value" ]]; then
                log_success "$name JSON endpoint is healthy"
                return 0
            else
                log_warning "$name JSON endpoint returned unexpected value: $actual_value"
                return 1
            fi
        else
            log_success "$name JSON endpoint is responding (jq not available for detailed check)"
            return 0
        fi
    else
        log_error "$name JSON endpoint is not responding"
        return 1
    fi
}

# Check database connectivity
check_database() {
    local db_path=$1
    local name=$2
    
    log_info "Checking $name database"
    
    if [[ -f "$db_path" ]]; then
        if command -v sqlite3 &> /dev/null; then
            local table_count
            table_count=$(sqlite3 "$db_path" ".tables" | wc -l 2>/dev/null || echo "0")
            if [[ "$table_count" -gt 0 ]]; then
                log_success "$name database is accessible ($table_count tables)"
                return 0
            else
                log_warning "$name database exists but has no tables"
                return 1
            fi
        else
            log_success "$name database file exists (sqlite3 not available for detailed check)"
            return 0
        fi
    else
        log_error "$name database file not found: $db_path"
        return 1
    fi
}

# Check Docker services
check_docker_services() {
    log_info "Checking Docker services"
    
    if ! command -v docker &> /dev/null; then
        log_warning "Docker not available"
        return 1
    fi
    
    local services
    services=$(docker ps --format "table {{.Names}}\t{{.Status}}" | grep -E "(lottery|hive)" | wc -l)
    
    if [[ "$services" -gt 0 ]]; then
        log_success "Found $services Docker services running"
        docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | grep -E "(lottery|hive)" | while read -r line; do
            log_info "  $line"
        done
        return 0
    else
        log_warning "No Docker services found"
        return 1
    fi
}

# Check system resources
check_system_resources() {
    log_info "Checking system resources"
    
    # Memory check
    if command -v free &> /dev/null; then
        local mem_usage
        mem_usage=$(free | awk '/^Mem:/{printf("%.1f"), $3/$2*100}')
        log_info "Memory usage: $mem_usage%"
    fi
    
    # Disk check
    if command -v df &> /dev/null; then
        local disk_usage
        disk_usage=$(df -h . | awk 'NR==2{printf("%s"), $5}')
        log_info "Disk usage: $disk_usage"
    fi
    
    # Load check
    if [[ -f /proc/loadavg ]]; then
        local load_avg
        load_avg=$(cat /proc/loadavg | cut -d' ' -f1)
        log_info "Load average: $load_avg"
    fi
}

# Main health check function
main_health_check() {
    echo -e "${GREEN}"
    echo "🔍 Lottery Systems Health Check"
    echo "==============================="
    echo -e "${NC}"
    
    local overall_status=0
    
    # System resources
    check_system_resources
    echo
    
    # Docker services
    check_docker_services
    echo
    
    # Lottery_2509 checks
    log_info "🎯 Checking Lottery_2509 (Web ML System)"
    
    # API health
    if check_http "$LOTTERY_2509_URL/docs" "Lottery_2509 API Docs"; then
        :
    else
        overall_status=1
    fi
    
    # Health endpoint if available
    if check_http "$LOTTERY_2509_URL/health" "Lottery_2509 Health" 200 2>/dev/null || 
       check_http "$LOTTERY_2509_URL/api/monitoring/health" "Lottery_2509 Health" 200; then
        :
    else
        overall_status=1
    fi
    
    # Database check
    if check_database "Lottery_2509/database/lottery.db" "Lottery_2509"; then
        :
    else
        overall_status=1
    fi
    
    echo
    
    # Lottery_2510 checks
    log_info "🤖 Checking Lottery_2510 (Hive-Mind AI)"
    
    # API health
    if check_http "$LOTTERY_2510_URL/docs" "Lottery_2510 API Docs"; then
        :
    else
        overall_status=1
    fi
    
    # Health endpoint
    if check_json_endpoint "$LOTTERY_2510_URL/api/monitoring/health" "Lottery_2510 Health" "status" "healthy"; then
        :
    else
        overall_status=1
    fi
    
    # Database check
    if check_database "Lottery_2510/data/lottery_hive.db" "Lottery_2510"; then
        :
    else
        overall_status=1
    fi
    
    echo
    
    # Overall status
    if [[ $overall_status -eq 0 ]]; then
        echo -e "${GREEN}✅ Overall Health: GOOD${NC}"
        echo -e "${GREEN}All systems are operational${NC}"
    else
        echo -e "${YELLOW}⚠️ Overall Health: DEGRADED${NC}"
        echo -e "${YELLOW}Some issues detected, check logs above${NC}"
    fi
    
    echo
    echo "🌐 Service URLs:"
    echo "• Lottery_2509: $LOTTERY_2509_URL"
    echo "• Lottery_2510: $LOTTERY_2510_URL"
    echo "• API Documentation: /docs (for both systems)"
    
    return $overall_status
}

# Script execution
case "${1:-full}" in
    "2509")
        log_info "Health check for Lottery_2509 only"
        check_http "$LOTTERY_2509_URL/docs" "Lottery_2509"
        check_database "Lottery_2509/database/lottery.db" "Lottery_2509"
        ;;
    "2510")
        log_info "Health check for Lottery_2510 only"
        check_http "$LOTTERY_2510_URL/docs" "Lottery_2510"
        check_database "Lottery_2510/data/lottery_hive.db" "Lottery_2510"
        ;;
    "docker")
        log_info "Docker services health check only"
        check_docker_services
        ;;
    "quick")
        log_info "Quick health check"
        check_http "$LOTTERY_2509_URL/docs" "Lottery_2509" 200 &
        check_http "$LOTTERY_2510_URL/docs" "Lottery_2510" 200 &
        wait
        ;;
    "full"|*)
        main_health_check
        ;;
esac