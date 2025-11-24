# FreeQrs 실행 파일(.exe) 빌드 가이드

이 문서는 FreeQrs를 Windows 실행 파일(.exe)로 빌드하는 방법을 설명합니다.

## 사전 요구사항

### 필수 요구사항
1. **Java 17 이상** (JDK)
   - Oracle JDK 또는 OpenJDK
   - `java -version`으로 확인

2. **Gradle** (또는 Gradle Wrapper)
   - 프로젝트에 포함된 `gradlew.bat` 사용 가능

### Windows .exe 빌드를 위한 추가 요구사항

#### 방법 1: jpackage 사용 (권장)
- **Java 14 이상** (jpackage 포함)
- **WiX Toolset 3.11 이상** (Windows에서 .exe 생성에 필요)
  - 다운로드: https://wixtoolset.org/
  - 설치 후 PATH에 추가

#### 방법 2: Launch4j 사용 (대안)
- **Launch4j** 설치
  - 다운로드: http://launch4j.sourceforge.net/
  - GUI 도구로 JAR를 .exe로 변환

## 빌드 방법

### 방법 1: 단일 .exe 파일 생성 (권장)

#### 옵션 A: Launch4j 사용 (Java 필요, 작은 파일 크기)
```bash
# Launch4j가 설치되어 있어야 합니다
build-exe-single.bat
```
- **결과**: `dist/FreeQrs_vfree1.exe` (단일 파일)
- **장점**: 작은 파일 크기, 빠른 빌드
- **단점**: 사용자 시스템에 Java 17+ 필요

#### 옵션 B: jpackage 사용 (Java 포함, 큰 파일 크기)
```bash
# WiX Toolset이 필요합니다
build-exe-with-java.bat
```
- **결과**: `dist/FreeQrs_vfree1.exe` (단일 파일, Java 포함)
- **장점**: 별도 Java 설치 불필요
- **단점**: 큰 파일 크기 (50-100MB), WiX 필요

### 방법 2: 폴더 구조로 빌드 (WiX 불필요)
```bash
# app-image 타입 (WiX 불필요)
build-exe-appimage.bat
```
- **결과**: `dist/FreeQrs_vfree1/FreeQrs_vfree1.exe` (폴더 구조)

### 방법 2: Gradle 태스크 사용

```bash
# JAR 빌드 및 실행 파일 생성
gradlew.bat buildExe
```

### 방법 3: 수동 빌드

#### 1단계: JAR 파일 빌드
```bash
gradlew.bat clean build
```

#### 2단계: jpackage로 실행 파일 생성
```bash
jpackage ^
    --input build/libs ^
    --name FreeQrs_vfree1 ^
    --main-jar FreeQrs-1.0.0.jar ^
    --main-class com.freeqrs.Main ^
    --type exe ^
    --dest dist ^
    --icon src\main\resources\icon.ico ^
    --app-version 1.0.0 ^
    --vendor "Rhee Creative" ^
    --copyright "Copyright © 2025 이호세 (Lee Ho Se / Rhee Hose / Rhee Creative)" ^
    --description "FreeQrs - 무료 QR 코드 생성기" ^
    --java-options "-Dfile.encoding=UTF-8" ^
    --win-dir-chooser ^
    --win-menu ^
    --win-menu-group "FreeQrs" ^
    --win-shortcut
```

## 빌드 결과

빌드가 성공하면 다음 위치에 실행 파일이 생성됩니다:
```
dist/FreeQrs_vfree1.exe
```

## 문제 해결

### jpackage를 찾을 수 없습니다
- Java 14 이상이 설치되어 있는지 확인
- `java -version`으로 확인
- JDK가 설치되어 있는지 확인 (JRE만으로는 부족)

### WiX Toolset 오류
- WiX Toolset 3.11 이상 설치 필요
- 설치 후 PATH에 추가되었는지 확인
- 또는 `--type app-image`를 사용하여 설치 프로그램 없이 빌드

### JavaFX 모듈 오류
- build.gradle의 JavaFX 의존성 확인
- fat JAR에 모든 의존성이 포함되어 있는지 확인

### Launch4j 수동 사용
1. Launch4j 다운로드 및 설치: http://launch4j.sourceforge.net/
2. Launch4j 실행
3. `launch4j-config.xml` 파일 열기 (프로젝트 루트에 있음)
4. 또는 다음 설정:
   - Output file: `dist/FreeQrs_vfree1.exe`
   - Jar: `build/libs/FreeQrs-1.0.0.jar`
   - Icon: `src/main/resources/icon.ico`
   - Main class: `com.freeqrs.Main`
   - Min JRE version: `17`
5. Build wrapper 클릭하여 .exe 생성

## 참고

- 실행 파일에는 Java 런타임이 포함되어 있어 별도 Java 설치가 필요 없습니다
- 파일 크기는 약 50-100MB 정도입니다 (Java 런타임 포함)
- 첫 빌드는 시간이 오래 걸릴 수 있습니다

