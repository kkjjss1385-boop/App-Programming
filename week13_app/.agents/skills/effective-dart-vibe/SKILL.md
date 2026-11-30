---
name: effective-dart-vibe
description: >-
  Effective Dart 가이드라인(Style, Documentation, Usage, Design)을 기반으로 고품질 Dart/Flutter 코드를 작성하는 바이브코딩 스킬. Dart/Flutter 코드 작성, 리팩토링, 프로토타이핑 시 자동으로 활성화됩니다.
---

# Effective Dart Vibe Coding Skill

이 스킬은 **Effective Dart(Style, Documentation, Usage, Design)** 철학을 바탕으로 빠른 프로토타이핑과 견고한 엔지니어링을 동시에 달성하는 바이브코딩 지침서입니다.

---

## 1. Visual Activation Indicator (스킬 동작 시각적 알림)

> **[IMPORTANT] 스킬 발동 규칙**
> Dart 또는 Flutter 코드를 작성/수정/리팩토링할 때 본 스킬이 적용되면, **반드시 응답의 가장 첫 줄에 아래 시각적 배지(Visual Badge)를 출력**합니다.

```markdown
> 🎯 **[Effective Dart Vibe Mode: ACTIVE]**
> ✨ *Following Style • Documentation • Usage • Design Guidelines*
```

---

## 2. Core Vibe Coding Philosophy (핵심 철학)

1. **Flow & Velocity (바이브 코딩의 속도감)**
   - 아이디어를 신속하게 동작하는 Flutter 위젯과 Dart 로직으로 변환합니다.
   - 불필요한 보일러플레이트를 줄이고, 직관적이고 읽기 쉬운 선언형 UI를 작성합니다.
   - Flutter Hot Reload에 친화적인 위젯 분할 구조를 채택합니다.

2. **Idiomatic Dart (Effective Dart 원칙 준수)**
   - 단순한 동작에 만족하지 않고 Dart 공식 관용구(Idiomatic Dart)에 맞게 정제합니다.
   - `flutter analyze` 무경고(Zero warning / Zero error)를 기본 보장합니다.

---

## 3. Effective Dart 4대 원칙 가이드

### ① Style (스타일 & 네이밍)
- **UpperCamelCase**: 클래스(`class UserProfile`), 열거형(`enum AuthStatus`), 확장, typedef, 타입 파라미터.
- **lowerCamelCase**: 변수, 파라미터, 메서드, getter/setter, 상수(`const defaultPadding = 16.0;`).
- **lowercase_with_underscores**: 파일명(`user_profile_card.dart`), 패키지, 디렉터리, import prefix.
- **제어문 중괄호**: `if`, `else`, `for`, `while`에는 항상 중괄호 `{}` 사용.
- **import 정렬**: `dart:` ➔ `package:` ➔ 상대 경로 순으로 정렬.

### ② Documentation (문서화 & 주석)
- **`///` 사용**: 모든 공개 클래스 및 주요 멤버는 `///` doc comment로 설명. (`/* ... */` 금지)
- **문장형 포맷**: 대문자로 시작하고 마침표(`.`)로 끝마침.
- **식별자 링크**: 스코프 내 타입이나 메서드를 참조할 때는 `[ClassName]` 대괄호 표기법 활용.

### ③ Usage (언어 기능 & 관용구)
- **불필요한 new 지양**: 생성자 호출 시 `new` 생략.
- **const 적극 활용**: 변하지 않는 위젯 및 객체는 항상 `const` 키워드 부여 (Flutter 리빌드 성능 최적화).
- **Collection 문법**:
  - `List.from()` 대신 리터럴 및 Spread 연산자(`...`, `...?`) 활용.
  - 조건부 요소 추가 시 Collection `if`, 반복 추가 시 Collection `for` 사용.
- **Null Safety & 비동기**:
  - `late`는 초기화가 보장된 경우에만 제한적 사용.
  - 원시 `Future.then()` 체이닝 대신 가독성 높은 `async`/`await` 선호.
  - 불필요한 `async` 래핑 지양.

### ④ Design (설계 & 아키텍처)
- **단일 책임 원칙**: 비대해진 위젯(`build` 메서드가 100줄 이상)은 즉시 작고 재사용 가능한 하위 위젯으로 분리.
- **불변성(Immutability)**:
  - 위젯 필드는 `final`로 선언.
  - 단순 데이터 홀더는 불변 데이터 모델 지향.
- **자연스러운 API**: Flutter Material 3 디자인 가이드와 조화를 이루는 테마, 색상, 타이포그래피 설계.

---

## 4. Execution Workflow (작업 체크리스트)

1. **Visual Badge 표시**: 첫 줄에 활성화 배지 출력.
2. **코드 구현/리팩토링**: Effective Dart 4대 원칙 반영.
3. **무결성 검증**: 코드 작성 후 변경된 코드가 `flutter analyze`를 통과하는지 확인.
4. **결과 요약**: 적용된 Effective Dart 포인트와 개선점을 명확하게 설명.
