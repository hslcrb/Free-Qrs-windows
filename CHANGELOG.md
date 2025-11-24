# 변경 이력 (Changelog)

이 파일은 FreeQrs 프로젝트의 모든 주요 변경 사항을 기록합니다.

형식은 [Keep a Changelog](https://keepachangelog.com/ko/1.0.0/)를 따르며,
이 프로젝트는 [Semantic Versioning](https://semver.org/lang/ko/)을 따릅니다.

## [Free1] - 2025-11-23 ~ 2025-11-24

### 추가됨 (Added)
- 초기 프로젝트 생성 및 기본 기능 구현
- 리퀴드 글래스 스타일 UI 구현
- 단순/고급 모드 패널 구현
- QR 코드 생성 기능 (ZXing 라이브러리 통합)
- PNG 및 SVG 내보내기 기능
- 타임스탬프 파일명 생성 (yyyyMMdd_HHmmss 형식)
- 고급 옵션 (색상, 투명 배경, 오류 수정 레벨)
- 실시간 미리보기 기능
- 작업공간 디렉토리 설정 기능
- 작업공간 설정 영구 저장 기능 (workspace.json)
- 이미지 복사 기능 (우클릭 컨텍스트 메뉴 및 버튼)
- 프로젝트 소개 모달창
- 저작권 및 라이선스 정보 모달창 (Apache 2.0)
- 로고 이미지 표시 및 링크 기능 (소개 모달, 저작권 모달)
- 실행 파일(.exe) 빌드 스크립트 및 설정 파일
- Inno Setup 설치 프로그램 생성 스크립트
- 배포 문서 (빌드 가이드, 설치 가이드 등)

### 변경됨 (Changed)
- Maven에서 Gradle로 빌드 시스템 마이그레이션
- Windows 네이티브 윈도우 스타일 적용 (StageStyle.DECORATED)
- UI 레이아웃을 가로 방향으로 변경 (좌측: 입력/옵션, 우측: 미리보기/내보내기)
- 다크모드 기능 제거 (라이트 모드만 지원)
- QR 크기 및 여백 옵션 제거 (기본값 고정)
- 프로젝트 소개 모달창 UX/UI 개선
  - 여러 TextArea를 하나의 큰 TextArea로 통합
  - 프로그램 정보를 Label로 변경
  - ScrollPane 제거하여 스크롤바 최소화
- 저작권 모달창에 로고 추가 및 레이아웃 개선

### 개선됨 (Improved)
- UI 가독성 향상 (리퀴드 글래스 효과 조정)
- 창 크기 최적화
- 고급 옵션 패널 크기 최적화
- 다크모드 텍스트 색상 개선 (제거 전)
- QR 코드 크기 조절 기능 정확도 향상
- 투명 배경 기능 개선
- 라이선스 창 텍스트 표시 개선
- 소개 모달 창 레이아웃 정렬 개선

### 수정됨 (Fixed)
- QR 코드 크기 조절 시 실제 크기와 요청한 크기가 다른 문제 해결
- 투명 배경일 때 QR 이미지 컨테이너 표시 문제 해결
- 소개 모달 창 레이아웃 정렬 문제 해결
- 프로젝트 소개 모달 창의 과도한 스크롤바 문제 해결
- 실행 파일 빌드 프로세스 정립
- 설치 프로그램 생성 및 배포 준비 완료

### 제거됨 (Removed)
- 다크모드 기능 (테마 토글 버튼, 관련 코드)
- QR 크기 슬라이더 옵션
- 여백 슬라이더 옵션
- 저장 버튼 (PNG/SVG 내보내기 버튼만 유지)
- 배너 이미지 (설치 프로그램에서 제거, 오류 방지)

---

## 버전 정보

- **현재 버전**: Free1 (vfree1)
- **릴리즈 날짜**: 2025년 11월 23일 ~ 24일
- **최초 개발일**: 2025년 11월 23일
- **저작자**: 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)
- **게시자**: Rhee Creative
- **라이선스**: Apache License 2.0
- **개발자 연락처**: rheehose@proton.me

## 배포 파일

- **실행 파일**: `dist\FreeQrs_vfree1\FreeQrs_vfree1.exe` (Java 런타임 포함)
- **설치 프로그램**: `dist\FreeQrs_Setup_vfree1.exe` (Inno Setup)
- **빌드 스크립트**: `build-exe-alternative.bat`, `build-installer.bat` 등

## 참고

자세한 개발 기록은 `DEV_STATUS.md` 파일을 참고하세요.

