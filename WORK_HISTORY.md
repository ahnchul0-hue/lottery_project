# Lottery Project - 작업 내역 및 프로젝트 개요

## 프로젝트 구조
Korean lottery (동행복권 로또) 예측을 위한 이중 시스템 아키텍처:

### Lottery_2509 - 웹 기반 예측 시스템
- **Backend**: FastAPI + SQLite
- **Frontend**: HTML/CSS/JavaScript
- **ML Engine**: scikit-learn ensemble methods
- **배포**: Docker + nginx
- **데이터 플로우**: res.json → SQLite → ML models → Web interface

### Lottery_2510 - Hive-Mind AI 시스템  
- **Core**: 분산 에이전트 시스템
- **ML Stack**: PyTorch transformers + scikit-learn
- **Agents**: 4개 전문 AI 에이전트 (Pattern, Statistical, Cognitive, Ensemble)
- **Storage**: SQLite + Redis 하이브리드
- **모니터링**: Prometheus + Grafana + Loki

## 핵심 기술 컴포넌트

### 머신러닝 모델
각 복권 기계별 전용 전략:
- **1호기**: 보수적 전략, 고빈도 숫자
- **2호기**: 균형 최적화, 균등 분포
- **3호기**: 창의적 전략, 홀수 선호

### 데이터 처리
- **입력**: 140+ 회차 역사적 추첨 데이터
- **분석**: 빈도 패턴, AC값, 합계 분포
- **출력**: 신뢰도 점수가 포함된 예측 번호 세트

### 데이터베이스 스키마
- `lottery_draws`: 기계 타입이 포함된 역사적 추첨 데이터
- `predictions`: 메타데이터가 포함된 생성된 예측
- `analysis_results`: 성능 메트릭 및 검증

## 성능 목표
- **Lottery_2509**: <500ms 응답시간, 99% 가동률
- **Lottery_2510**: <200ms 응답시간, 99.9% 가동률, <2GB 메모리

## 최근 작업 내역

### 2024년 작업 내역
1. **프로젝트 구조 설계**
   - 이중 시스템 아키텍처 설계 (2509: 웹 기반, 2510: AI 기반)
   - 각 시스템별 기술 스택 정의
   - 데이터베이스 스키마 설계

2. **CLAUDE.md 문서화 완성**
   - 프로젝트 개요 및 구조 문서화
   - 개발 명령어 및 워크플로우 정의
   - API 엔드포인트 및 배포 가이드 작성
   - 테스트 전략 및 보안 고려사항 포함

3. **머신러닝 모델 전략 개발**
   - 복권 기계별(1호기, 2호기, 3호기) 전용 예측 전략
   - scikit-learn 앙상블 방법 (Lottery_2509)
   - PyTorch 트랜스포머 기반 모델 (Lottery_2510)

4. **시스템 아키텍처 구현**
   - FastAPI 백엔드 (Lottery_2509)
   - Hive-Mind 분산 AI 시스템 (Lottery_2510)
   - 모니터링 시스템 (Prometheus + Grafana)

5. **배포 및 운영 환경 구성**
   - Docker 컨테이너화
   - nginx 리버스 프록시 설정
   - 데이터베이스 마이그레이션 스크립트

## Serena MCP 연동 시도
- Serena MCP 프로젝트 등록 시도
- 프로젝트 인식 불가로 대안 방안 적용
- `.serena/project.yaml` 설정 파일 생성
- 작업 내역을 `WORK_HISTORY.md`로 저장

## 다음 작업 계획
1. Lottery_2509 시스템 완성 및 테스트
2. Lottery_2510 AI 에이전트 시스템 구현
3. 성능 최적화 및 정확도 개선
4. 프로덕션 배포 및 모니터링 설정

## 기술적 성취
- 복권 예측을 위한 혁신적인 이중 시스템 설계
- 기계별 특성을 반영한 맞춤형 ML 전략
- 확장 가능한 마이크로서비스 아키텍처
- 포괄적인 모니터링 및 로깅 시스템