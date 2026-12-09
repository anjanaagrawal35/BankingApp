//
//  Apple_BankingAppTests.swift
//  Apple_BankingAppTests
//
//  Created by Anjana Agrawal on 08/12/26.
//

import XCTest
@testable import Apple_BankingApp

@MainActor
final class Apple_BankingAppTests: XCTestCase {

    private func makeVM(_ customers: FakeCustomerRepository) -> AccountSummaryViewModel {
        AccountSummaryViewModel(customerRepositary: customers, accountRepositary: FakeAccountRepository())
    }

    func test_load_success_producesLoadedState() async {
        let vm = makeVM(FakeCustomerRepository())
        await vm.loadIfNeeded()
        XCTAssertEqual(vm.state, .loaded(AccountSummary(customer: TestData.customer, accounts: TestData.accounts)))
    }

    func test_load_failure_producesFailedState() async {
        let repo = FakeCustomerRepository()
        repo.result = .failure(NetworkError.offline)
        let vm = makeVM(repo)
        await vm.loadIfNeeded()
        XCTAssertEqual(vm.state, .failed(NetworkError.offline.errorDescription!))
    }

    func test_loadIfNeeded_calledTwice_hitsNetworkOnce() async {
        let repo = FakeCustomerRepository()
        let vm = makeVM(repo)
        await vm.loadIfNeeded()
        await vm.loadIfNeeded()   // simulates switching tabs
        XCTAssertEqual(repo.calls, 1)
    }

    func test_retry_afterFailure_recovers() async {
        let repo = FakeCustomerRepository()
        repo.result = .failure(NetworkError.badStatus(500))
        let vm = makeVM(repo)
        await vm.loadIfNeeded()
        repo.result = .success(TestData.customer)
        await vm.retry()
        if case .loaded = vm.state {} else { XCTFail("Expected loaded, got \(vm.state)") }
    }

    func test_remoteRepository_usesFirstUser() async throws {
        let dtos = [
            try JSONDecoder().decode(CustomerDTO.self, from: Data(#"{"id":1,"name":"A","username":"a","email":"a@x.com"}"#.utf8)),
            try JSONDecoder().decode(CustomerDTO.self, from: Data(#"{"id":2,"name":"B","username":"b","email":"b@x.com"}"#.utf8))
        ]
        let repo = MockRemoteCustomerRepositary(client: StubHTTPClient(users: dtos))
        let customer = try await repo.fetchCustomer()
        XCTAssertEqual(customer.name, "A")
    }

    func test_remoteRepository_emptyList_throwsNoData() async {
        let repo = MockRemoteCustomerRepositary(client: StubHTTPClient(users: []))
        do { _ = try await repo.fetchCustomer(); XCTFail("Expected error") }
        catch { XCTAssertEqual(error as? NetworkError, .noData) }
    }

    func test_account_formatsBalanceInPounds() {
        XCTAssertEqual(Account(id: "x", type: .savings, lastFour: "5678", balance: 12_750).formattedBalance, "£12,750.00")
        XCTAssertEqual(Account(id: "x", type: .savings, lastFour: "5678", balance: 1).maskedNumber, "**** 5678")
    }
}

final class FakeAuthService: AuthService {
    var result: Result<Void, Error> = .success(())
    func login(_ username: String, _ password: String) async throws { try result.get() }
}

final class FakeCustomerRepository: CustomerRepositary, @unchecked Sendable {
    private let lock = NSLock()
    private var _calls = 0
    var result: Result<Customer, Error> = .success(TestData.customer)
    var calls: Int { lock.lock(); defer { lock.unlock() }; return _calls }

    func fetchCustomer() async throws -> Customer {
        lock.lock(); _calls += 1; lock.unlock()
        return try result.get()
    }
}

struct FakeAccountRepository: AccountRepositary {
    func fetchAccounts() async throws -> [Account] { TestData.accounts }
}

struct StubHTTPClient: HTTPClient {
    var users: [CustomerDTO] = []
    var error: Error?
    func get<T: Decodable>(_ url: URL) async throws -> T {
        if let error { throw error }
        return users as! T
    }
}

enum TestData {
    static let customer = Customer(id: 1, name: "Leanne Graham", email: "Sincere@april.biz", userName: "Bret")
    static let accounts = [Account(id: "a", type: .current, lastFour: "1234", balance: 5_250)]
}
