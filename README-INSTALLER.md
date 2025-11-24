# FreeQrs 설치 프로그램 빌드 가이드

## 개요

Inno Setup을 사용하여 FreeQrs 설치 프로그램을 생성합니다.

## 사전 요구사항

1. **Inno Setup 6** 설치
   - 다운로드: https://jrsoftware.org/isdl.php
   - 설치 (기본 경로: `C:\Program Files (x86)\Inno Setup 6\`)

2. **실행 파일 준비**
   - `dist\FreeQrs_vfree1\` 폴더가 있어야 함
   - `build-exe-alternative.bat` 실행으로 생성 가능

3. **배너 이미지 (선택사항)**
   - 위치: `dist\banner.bmp`
   - 크기: 164x314 픽셀 (권장)
   - 형식: BMP

## 빌드 방법

### 자동 빌드

```bash
build-installer.bat
```

### 수동 빌드

1. Inno Setup Compiler 실행
2. `FreeQrs_Setup.iss` 파일 열기
3. Build - Compile 클릭

## 빌드 결과

성공 시:
- `dist\FreeQrs_Setup_vfree1.exe` - 설치 프로그램

## 설치 프로그램 기능

- ✅ 한글 설치 인터페이스
- ✅ 배너 이미지 표시 (dist\banner.bmp)
- ✅ 아이콘 사용 (icon.ico)
- ✅ 바탕화면 바로가기 옵션
- ✅ 시작 메뉴 바로가기 옵션
- ✅ 설치 후 자동 실행 옵션
- ✅ 64비트 지원

## 배너 이미지 만들기

배너 이미지가 없으면 기본 이미지가 표시됩니다.

배너 이미지 요구사항:
- **위치**: `dist\banner.bmp`
- **크기**: 164x314 픽셀 (권장)
- **형식**: BMP (24비트)
- **용도**: 설치 화면 좌측에 표시

배너 이미지 예시:
- 프로그램 로고
- 프로그램 이름
- 버전 정보
- 간단한 설명

## 문제 해결

### Inno Setup을 찾을 수 없습니다
- Inno Setup을 설치하고 PATH에 추가
- 또는 `build-installer.bat`에서 경로 수정

### 배너 이미지가 표시되지 않습니다
- `dist\banner.bmp` 파일이 올바른 위치에 있는지 확인
- BMP 형식인지 확인
- 크기가 적절한지 확인

### 설치 프로그램이 생성되지 않습니다
- `dist\FreeQrs_vfree1\` 폴더가 있는지 확인
- `FreeQrs_Setup.iss` 파일이 올바른지 확인
- Inno Setup 컴파일러 오류 메시지 확인

