# TJ Windows Sandbox — 공유 폴더

이 폴더는 **호스트 PC ↔ 샌드박스** 간 파일을 주고받는 공유 폴더입니다.

---

## 경로 안내

| 위치 | 경로 |
|------|------|
| 호스트 PC | `C:\Users\techjuice\Documents\dev\windows_sandbox\Share` |
| 샌드박스 내부 | `C:\Users\WDAGUtilityAccount\Desktop\WinPro2024` |

---

## 폴더 구성

```
Share/
├── README.md       # 이 파일
└── Scripts/        # 자동 설치 스크립트 (setup.cmd)
```

---

## 사용 방법

- 호스트에서 이 폴더에 파일을 넣으면 샌드박스 바탕화면에서 바로 접근할 수 있습니다.
- 샌드박스에서 작업한 결과물을 이 폴더에 저장하면 호스트에서 꺼낼 수 있습니다.

> **주의:** 샌드박스를 종료하면 이 폴더 외의 모든 데이터는 사라집니다.
> 보존이 필요한 파일은 반드시 이 폴더에 저장하세요.

---

## 프로필별 쓰기 권한

| 프로필 | 쓰기 가능 |
|--------|:---------:|
| 기본 (`techjuice_sandbox.wsb`) | ✅ |
| 개발 (`techjuice_sandbox_dev.wsb`) | ✅ |
| 보안 격리 (`techjuice_sandbox_bunker.wsb`) | ❌ 읽기 전용 |
