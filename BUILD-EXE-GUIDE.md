# FreeQrs 단일 .exe 파일 빌드 가이드

## 현재 상황

WiX Toolset 오류가 발생하여 jpackage로 단일 .exe를 만들 수 없습니다.

## 해결 방법

### 방법 1: Launch4j 사용 (권장 - 가장 간단)

**장점:**
- 빠른 빌드
- 작은 파일 크기
- 설정 파일 제공됨 (`launch4j-config.xml`)

**단점:**
- 사용자 시스템에 Java 17+ 필요

**단계:**

1. **Launch4j 다운로드 및 설치**
   - 다운로드: http://launch4j.sourceforge.net/
   - 설치 (기본 경로: `C:\Program Files\Launch4j\`)

2. **자동 빌드 (설치 후)**
   ```bash
   build-exe-single.bat
   ```

3. **수동 빌드**
   - Launch4j 실행
   - `launch4j-config.xml` 파일 열기
   - "Build wrapper" 버튼 클릭
   - 결과: `dist/FreeQrs_vfree1.exe`

### 방법 2: WiX Toolset 재설치 (jpackage 사용)

**장점:**
- Java 런타임 포함 (별도 Java 설치 불필요)

**단점:**
- 큰 파일 크기 (50-100MB)
- WiX 설정 문제 해결 필요

**단계:**

1. **WiX Toolset 재설치**
   - 다운로드: https://wixtoolset.org/
   - 최신 버전 설치 (3.14 이상 권장)
   - 설치 후 재부팅

2. **빌드 실행**
   ```bash
   build-exe-with-java.bat
   ```

### 방법 3: 수동 WiX 오류 해결

WiX 오류 311은 보통 다음 원인:
- WiX 파일 손상
- 권한 문제
- 경로 문제

**해결 시도:**
1. WiX Toolset 재설치
2. 관리자 권한으로 실행
3. WiX 경로 확인: `C:\Program Files (x86)\WiX Toolset v3.14\bin\`

## 추천 방법

**가장 빠르고 간단한 방법: Launch4j 사용**

1. Launch4j 설치 (약 5분)
2. `build-exe-single.bat` 실행
3. 완료!

## 빌드 결과

성공 시:
- `dist/FreeQrs_vfree1.exe` - 단일 실행 파일
- 아이콘: `icon.ico` 포함
- 파일 크기: 약 5-10MB (Launch4j) 또는 50-100MB (jpackage)

## 참고

- Launch4j로 만든 .exe는 Java가 설치된 시스템에서만 실행됩니다
- Java 포함 .exe를 원하면 jpackage + WiX가 필요합니다
- 현재 WiX 오류가 있으므로 Launch4j를 권장합니다

