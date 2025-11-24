# Launch4j 설치 및 단일 .exe 빌드 가이드

## 현재 상황

WiX Toolset 오류로 인해 jpackage로 완전한 단일 .exe를 만들 수 없습니다.
현재 생성된 `dist\FreeQrs_vfree1.exe`는 런타임 폴더(`dist\FreeQrs_vfree1\`)를 필요로 합니다.

완전한 단일 .exe를 만들려면 Launch4j가 필요합니다.

## Launch4j 설치 방법

### 방법 1: 공식 웹사이트에서 다운로드 (권장)

1. **Launch4j 다운로드**
   - 웹사이트: http://launch4j.sourceforge.net/
   - 최신 버전 다운로드 (현재: 3.50)
   - Windows 설치 프로그램 선택

2. **설치**
   - 다운로드한 설치 프로그램 실행
   - 기본 경로로 설치 (권장: `C:\Program Files\Launch4j\`)
   - 설치 완료

3. **빌드 실행**
   ```bash
   build-exe-single.bat
   ```

### 방법 2: 포터블 버전 사용

1. **포터블 버전 다운로드**
   - http://launch4j.sourceforge.net/ 에서 ZIP 버전 다운로드
   - 압축 해제

2. **수동 빌드**
   - Launch4j 실행
   - `launch4j-config.xml` 파일 열기
   - "Build wrapper" 클릭

## 빌드 후 결과

성공 시:
- `dist/FreeQrs_vfree1.exe` - 완전한 단일 실행 파일
- 파일 크기: 약 5-10MB
- Java 런타임 불필요 (JAR만 포함)

## 참고

- Launch4j로 만든 .exe는 사용자 시스템에 Java 17+가 필요합니다
- Java 포함 .exe를 원하면 WiX 오류를 해결해야 합니다
- 현재 생성된 `dist\FreeQrs_vfree1.exe`도 작동하지만 런타임 폴더가 필요합니다

