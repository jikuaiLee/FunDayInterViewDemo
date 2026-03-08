## 開發重點

採用 MVVM 搭配 Clean Architecture，分為 domain / data / presentation 三層。AudioUseCase 就是單純把 AudioRepository 的三個方法原封不動轉發出去，沒有加任何業務邏輯，主要展示設計模式。

## 技術選擇

- **Provider + ChangeNotifier** 狀態管理
- **GetIt** — 依賴注入
- **Dio** — API請求
- **Freezed** — Entity(data class)
- **just_audio** — 音訊播放

## 特殊設計考量

**DI 統一管理** — 依賴注入讓物件只認介面不認實作，方便抽換與測試，所有註冊集中在 injection.dart。
