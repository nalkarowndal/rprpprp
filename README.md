# Flutter Flame 2D JRPG Prototype

이 프로젝트는 Flutter와 Flame 엔진을 활용하여 개발된 고전 레트로 스타일(탑다운 2D)의 JRPG 프로토타입입니다. MVC 아키텍처와 전역 상태 관리를 통해 확장성을 고려하여 설계되었습니다.

## 🚀 현재 진행 사항 (Progress)

### 1. 코어 모델 및 상태 관리 (Core Models & State)
- **Character Model**: 플레이어 파티와 적의 능력치(HP, MP, Attack, Defense, Level) 및 데미지/회복 처리를 위한 객체 설계 완료 (`lib/models/character.dart`).
- **Item Model**: 소비 아이템(Consumable), 주요 아이템(KeyItem), 장비(Equipment)를 구분하는 아이템 시스템 뼈대 구현 (`lib/models/item.dart`).
- **GameStateProvider**: Provider 패턴을 활용하여 게임의 전역 상태(현재 Phase, 파티원 정보, 인벤토리 관리)를 제어하는 컨트롤러 구현 (`lib/providers/game_state_provider.dart`).

### 2. 타일맵 및 이동 시스템 (Tilemap & Movement)
- **JRPGGame (FlameGame)**: 게임의 메인 루프를 담당하며 `KeyboardEvents`를 통한 키보드 방향키 사용자 입력 감지 적용 (`lib/game/jrpg_game.dart`).
- **Player Component**: 32x32 사이즈의 2D 타일 기반 플레이어 이동(상하좌우 4방향) 로직 구현. 현재는 단색 사각형(Placeholder)으로 렌더링 (`lib/game/components/player.dart`).
- **Map Component**: 게임의 배경이 되는 격자 형태의 타일맵 Placeholder 환경 구현 (`lib/game/components/map_component.dart`).

### 3. 대화 시스템 (Dialogue System)
- **Dialogue Data**: 향후 다국어 확장이 용이하도록 NPC의 대사 데이터를 로직에서 분리하여 독립 관리 (`lib/data/dialogue_data.dart`).
- **Dialogue Overlay**: 화면 하단에 표시되는 텍스트 박스 UI. 터치/클릭 시 다음 대사로 넘어가며 대사가 끝나면 맵 탐색 페이즈로 자연스럽게 복귀 (`lib/ui/dialogue_overlay.dart`).

### 4. 전투 및 메뉴 시스템 (Combat & Menu)
- **Combat Overlay**: 턴제 전투 페이즈 시 화면을 덮는 JRPG 특유의 전투 UI 레이아웃 구성. 아군 파티의 상태(HP/MP)와 적(Slime) UI, 그리고 [Attack], [Flee] 액션 버튼 프레임워크 구현 (`lib/ui/combat_overlay.dart`).
- **Menu Overlay**: 탐색 중 언제든지 파티원의 전체 스탯(레벨, 체력, 마력, 공격력, 방어력)을 확인할 수 있는 일시정지/메뉴 창 연동 (`lib/ui/menu_overlay.dart`).

### 5. 메인 앱 통합 (App Integration)
- **Main Layer**: Flutter의 `Stack` 위젯을 사용하여 백그라운드에는 Flame 게임 뷰포트를 배치하고, 그 위 포그라운드에는 현재 게임 Phase(탐색, 대화, 전투, 메뉴)에 맞추어 UI 오버레이(Flutter 위젯)를 띄우도록 아키텍처 통합 완료 (`lib/main.dart`).

---

## 🛠 빌드 및 테스트 방법 (How to Run)

시스템에 [Flutter SDK](https://docs.flutter.dev/get-started/install)가 설치되어 있어야 합니다.

```bash
cd jrpg_prototype
flutter pub get
flutter run
```
