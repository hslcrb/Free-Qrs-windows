# Free Qrs 개발 일지

이 문서는 Free Qrs 프로젝트의 상세한 개발 일지를 기록합니다.

## 개발 기간

**2025년 11월 23일 ~ 24일** (2일간)

---

## 2025년 11월 23일

### 초기 프로젝트 생성 및 기본 기능 구현
- Maven 프로젝트 구조 생성
- 기본 JavaFX 애플리케이션 프레임워크 설정
- 리퀴드 글래스 스타일 UI 구현
- 단순/고급 모드 패널 구현
- QR 코드 생성 기능 (ZXing 라이브러리 통합)
- PNG 및 SVG 내보내기 기능
- 타임스탬프 파일명 생성

### 빌드 시스템 마이그레이션
- Maven에서 Gradle로 마이그레이션
- build.gradle 파일 생성
- settings.gradle 파일 생성
- Gradle Wrapper 설정 (Gradle 8.5)
- run.bat 스크립트를 Gradle용으로 업데이트

### UI 개선 및 저장 기능 강화
- 창 내부 스크롤바 추가 (ScrollPane 구현)
- 리퀴드 글래스 효과 강화
- 저장 버튼 추가
- 파일 탐색기 통합 (DirectoryChooser)
- 저장 경로 입력창 추가

### UI 가독성 개선 및 창 크기 최적화
- 리퀴드 글래스 효과 롤백 (가독성 향상)
- 창 크기 축소 및 최적화

### 레이아웃 개편 및 테마 시스템 구현
- 레이아웃을 가로 방향으로 변경
- 좌측: 입력 및 옵션 패널
- 우측: 미리보기 및 내보내기
- Apache 2.0 라이선스 적용
- 도움말/저작권 정보 버튼 추가
- 라이트/다크 모드 토글 기능 (나중에 제거됨)

### 창 스타일 및 기능 개선
- Windows 네이티브 윈도우 스타일 적용
- QR 코드 미리보기 우클릭 이미지 복사 기능 추가
- 투명 배경 옵션 확인 및 검증

### UI/UX 개선 및 둥근 모서리 적용
- 내부 요소 둥근 모서리 적용
- 호버 효과 개선
- 시각적 피드백 개선

### 고급 옵션 개선 및 라이선스 모달 창 스타일 변경
- 고급 옵션 조정 개선
- 라이선스 모달 창 Windows 네이티브 스타일 적용

### 다크모드 텍스트 색상 개선 및 UI 크기 최적화
- 다크모드 텍스트 색상 개선
- 라이선스 창 텍스트 표시 개선
- 고급 옵션 패널 크기 최적화

### 다크모드 텍스트 색상 완전 개선 및 기능 추가
- 다크모드 모든 텍스트 흰색으로 변경
- 프로젝트 소개 및 라이선스 핵심 요약 별도 모달창 분리
- 실시간 미리보기 기능 추가

### 소개 창 개선 및 메인 창 크기 최적화
- 소개 창 모달 개선
- 개발자 연락처 추가
- 메인 창 요소 크기 균일하게 축소

### 주요 기능 개선 및 버그 수정
- 내보내기 버튼 크기 축소 및 이미지 복사 버튼 추가
- QR 크기 조절 기능 수정
- 투명 배경 기능 개선
- 기본 작업공간 설정 기능 추가

### 다크모드 제거 및 옵션 간소화
- 다크모드 기능 완전 제거
- QR 크기 옵션 제거 (기본값 300 고정)
- 여백 옵션 제거 (기본값 4 고정)

### 작업공간 설정 영구 저장 기능 추가
- WorkspaceManager 유틸리티 클래스 생성
- workspace.json 파일을 통한 작업공간 설정 저장/불러오기
- 프로그램 시작 시 자동 설정 불러오기
- 작업공간 설정 변경 시 자동 저장

### 모달 창 UI/UX 개선 및 로고 추가
- 소개 모달 창 레이아웃 개선
- 저작권 모달 창에 로고 추가
- 프로젝트 소개 모달 창 UX/UI 대폭 개선

---

## 2025년 11월 24일

### 실행 파일(.exe) 빌드 작업
- jpackage를 사용한 Windows 실행 파일 생성 시도
- WiX Toolset 오류로 인해 app-image 타입으로 빌드
- Launch4j를 통한 단일 .exe 빌드 옵션 제공
- 실행 파일 생성 스크립트 다수 작성:
  - `build-exe-alternative.bat`: app-image 타입 빌드
  - `build-exe-single.bat`: Launch4j 사용 (단일 .exe)
  - `build-exe-with-java.bat`: jpackage + WiX (Java 포함 단일 .exe)
  - `build-exe-fix-wix.bat`: WiX 오류 해결 시도
  - `build-exe-final.bat`: 최종 빌드 스크립트
  - `download-and-build.bat`: Launch4j 자동 다운로드 시도

### Inno Setup 설치 프로그램 생성
- `FreeQrs_Setup.iss` 스크립트 작성
- 한글 설치 인터페이스 설정
- 게시자 정보: "Rhee Creative" 설정
- 앱 이름: "Free Qrs" 설정
- 앱 버전: "vfree1" 설정
- 아이콘: icon.ico 사용
- 배너 이미지 문제 해결 (배너 없이 빌드)
- 다양한 설치 옵션 제공:
  - 바탕화면 바로가기
  - 시작 메뉴 바로가기
  - 설치 후 자동 실행
  - 파일 연결 옵션 (선택사항)
- `build-installer.bat` 스크립트 작성

### 배포 문서 작성
- `README-BUILD.md`: 실행 파일 빌드 가이드
- `BUILD-EXE-GUIDE.md`: 단일 .exe 빌드 가이드
- `QUICK-BUILD.md`: 빠른 빌드 가이드
- `README-INSTALLER.md`: 설치 프로그램 빌드 가이드
- `INSTALL-LAUNCH4J.md`: Launch4j 설치 가이드
- `RELEASE-NOTES-vfree1.md`: 릴리즈 노트

### 개발 기록 문서화
- `DEV_STATUS.md`: 개발 상태 및 기록 업데이트
- `CHANGELOG.md`: 변경 이력 업데이트
- `DEVELOPMENT-LOG.md`: 상세 개발 일지 작성 (이 파일)

### 최종 빌드 결과물
- `dist\FreeQrs_vfree1\FreeQrs_vfree1.exe`: 실행 파일 (Java 런타임 포함, 약 100MB)
- `dist\FreeQrs_Setup_vfree1.exe`: 설치 프로그램 (Inno Setup, 약 100MB)
- 모든 빌드 스크립트 및 설정 파일 준비 완료

---

## 개발 통계

### 코드 통계
- **주요 Java 파일**: 6개
  - MainWindow.java (약 1,500줄)
  - AdvancedPanel.java
  - SimplePanel.java
  - QRCodeGenerator.java
  - WorkspaceManager.java
  - FreeQrsApp.java, Main.java

### 빌드 시스템
- **Gradle**: 빌드 도구
- **jpackage**: 실행 파일 생성 (app-image 타입)
- **Inno Setup**: 설치 프로그램 생성

### 문서
- **README.md**: 프로젝트 소개 및 사용 가이드
- **DEV_STATUS.md**: 개발 상태 및 기능 목록
- **CHANGELOG.md**: 변경 이력
- **RELEASE-NOTES-vfree1.md**: 릴리즈 노트
- **DEVELOPMENT-LOG.md**: 개발 일지 (이 파일)
- **빌드 가이드 문서**: 5개

### 빌드 스크립트
- **실행 파일 빌드**: 6개
- **설치 프로그램 빌드**: 1개
- **기타 유틸리티**: 3개

---

## 주요 성과

1. ✅ 완전한 기능 구현
   - QR 코드 생성 및 커스터마이징
   - 다양한 내보내기 형식
   - 작업공간 설정 및 영구 저장

2. ✅ 사용자 경험 개선
   - 직관적인 UI/UX
   - 실시간 미리보기
   - 모달 창 개선

3. ✅ 배포 준비 완료
   - 실행 파일 생성
   - 설치 프로그램 생성
   - 배포 문서 작성

4. ✅ 문서화 완료
   - 개발 기록 상세 작성
   - 사용자 가이드 작성
   - 빌드 가이드 작성

---

## 기술적 도전과 해결

### 도전 1: WiX Toolset 오류
- **문제**: jpackage로 단일 .exe 생성 시 WiX 오류 발생
- **해결**: app-image 타입으로 빌드하여 폴더 구조로 제공

### 도전 2: 배너 이미지 오류
- **문제**: Inno Setup에서 배너 이미지 유효성 오류
- **해결**: 배너 이미지 제거 및 관련 설정 주석 처리

### 도전 3: 모달 창 레이아웃 문제
- **문제**: 소개 모달 창 레이아웃 정렬 문제 및 과도한 스크롤바
- **해결**: 레이아웃 구조 단순화 및 TextArea 통합

---

## 결론

**vfree1 버전 개발이 성공적으로 완료되었습니다!**

2일간의 집중 개발을 통해 완전한 기능을 갖춘 QR 코드 생성기를 만들었고, 사용자 친화적인 설치 프로그램까지 준비했습니다.

---

**개발자**: 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)  
**개발 기간**: 2025년 11월 23일 ~ 24일  
**버전**: vfree1 (Free1)  
**상태**: ✅ 릴리즈 완료

