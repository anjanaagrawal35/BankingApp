# Apple Banking iOS App Demo

A simplified retail banking app: splash, mock login, account summary, and bottom tab navigation.

## Build and Run
- Requires Xcode 15+ and an iOS 17+ simulator.
- Open the `.xcodeproj` file, choose an iPhone simulator, and press Cmd+R.
- Run the tests with Cmd+U.
- Mock login: `testuser` / `Password123`

## Architecture
MVVM with a light Clean Architecture, in three layers:
- **Domain**: models and protocols (`AuthService`, `CustomerRepository`, `AccountRepository`). No UI or networking code.
- **Data**: `URLSession` HTTP client, DTO mapping, repositories, and mock account data.
- **Presentation**: SwiftUI views and `@Observable` view models.

`AppContainer` is the composition root. It is the only place that creates concrete types (dependency injection).

## Libraries
None. Only Apple frameworks: SwiftUI, Observation, Foundation, XCTest.

## Key Decisions
- **SwiftUI + @Observable**: less boilerplate and fine-grained view updates.
- **URLSession + async/await**: there is only one GET request, so Alamofire is not needed.
- **Protocol-based dependencies**: unit tests use fakes, so they never call the live network.
- **One shared view model for Home and Profile**: `loadIfNeeded()` fetches once, so switching tabs makes no repeat network calls.
- **Launch**: system launch screen, then a splash that fades to Login as soon as the app is ready. No artificial delay.
- **Session**: mock session in memory only. No password is stored, and the password field is cleared after login.

## API and Mock Data
- Customer: `GET https://jsonplaceholder.typicode.com/users` (first user is the signed-in customer).
- Accounts (Current, Savings, Credit Card) are mocked locally.

## Tests
- Login: valid credentials, wrong password, empty input, view model states.
- Account summary: success, failure, retry, and single network call across tab switches.
- Repository: first user mapping and empty response.
- One UI test for the login flow.

## Bonus Features
Logout, pull to refresh, account details, retry on error, in-memory session, dark mode, accessibility labels and Dynamic Type, one XCUITest.

## Limitations
- Mock login only: no real authentication and no Keychain.
- Only the customer comes from the API. Accounts are local mock data.
- The session is lost when the app closes.
- Payments and Cards are placeholder screens.
- No caching or offline mode.
- Requires iOS 17+ because of `@Observable`.
