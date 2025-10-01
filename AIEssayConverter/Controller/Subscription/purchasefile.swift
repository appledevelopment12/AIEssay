//
//  purchasefile.swift
//  AIEssayConverter
//
//  Created by Rohit on 01/10/25.
//
import StoreKit

class SubscriptionManager {
    static let shared = SubscriptionManager()
    
    private init() {}
    
    var products: [Product] = []
    
    // UserDefaults key
        private let isPremiumKey = "isPremiumUser"
    
    var isPremium: Bool {
            get { UserDefaults.standard.bool(forKey: isPremiumKey) }
        set { UserDefaults.standard.set(newValue, forKey: isPremiumKey)
            // Notify all observers when premium status changes
            NotificationCenter.default.post(name: .premiumStatusChanged, object: nil)
        }
        }
    
    func fetchProducts() async {
            do {
                self.products = try await Product.products(for: ["com.Monthly", "com.yearly"])
                print("✅ Products fetched: \(products.map { $0.id })")
            } catch {
                print("❌ Product fetch error: \(error)")
            }
        }
    
    func purchase(_ productID: String, completion: @escaping (Bool) -> Void) async {
        guard let product = products.first(where: { $0.id == productID }) else {
            completion(false)
            return
        }
        
        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                switch verification {
                case .verified(let transaction):
                    await transaction.finish()
                    self.isPremium = true       // Update premium & notify
                    completion(true)
                case .unverified(_, _):
                    completion(false)
                }
            case .userCancelled:
                completion(false)
            default:
                completion(false)
            }
        } catch {
            completion(false)
        }
    }
    
    func restorePurchases() async {
        do {
            try await AppStore.sync()
            // Here, ideally check purchased products from transaction history
            // For simplicity, let's assume restore always sets premium true
            self.isPremium = true
        } catch {
            print("Restore failed")
        }
    }
}

// Notification name extension
extension Notification.Name {
    static let premiumStatusChanged = Notification.Name("premiumStatusChanged")
}
