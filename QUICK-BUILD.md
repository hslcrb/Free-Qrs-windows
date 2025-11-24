# 빠른 빌드 가이드

## 단일 .exe 파일 만들기 (가장 빠른 방법)

### 1단계: Launch4j 설치
- 다운로드: http://launch4j.sourceforge.net/
- 설치 (기본 경로 사용 권장)

### 2단계: 빌드 실행
```bash
build-exe-single.bat
```

### 3단계: 완료!
- 결과: `dist/FreeQrs_vfree1.exe`

---

## Launch4j 없이 수동 빌드

1. JAR 빌드:
   ```bash
   gradlew.bat clean build
   ```

2. Launch4j 실행 후:
   - Output file: `dist/FreeQrs_vfree1.exe`
   - Jar: `build/libs/FreeQrs-1.0.0.jar`
   - Icon: `src/main/resources/icon.ico`
   - Main class: `com.freeqrs.Main`
   - Min JRE version: `17`

3. Build wrapper 클릭

---

## 문제 해결

**Q: Launch4j를 찾을 수 없습니다**
A: Launch4j를 설치하고 PATH에 추가하거나, 수동으로 실행하세요.

**Q: WiX 오류가 발생합니다**
A: Launch4j를 사용하세요 (더 간단합니다).

**Q: Java 포함 .exe를 원합니다**
A: WiX Toolset을 재설치하고 `build-exe-with-java.bat`를 실행하세요.

