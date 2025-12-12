//
//  Store.swift
//  HPTrivia
//
//  Created by Lê Đức Anh on 2/11/25.
//

import StoreKit
import Foundation


@MainActor
@Observable
class Store {
    var products: [Product] = []
    var purchased: Set<String> = Set<String>()
    private var updates: Task<Void, Never>? = nil
    
    init () {
        updates = watchForUpdates()
    }
    
    // Nhiệm vụ 1: Tải thông tin sản phẩm từ StoreKit
    func loadProducts() async {
        do {
//            let productIDs = ["hp4", "hp5", "hp6", "hp7"]
//            let loadedProducts = try await Product.products(for: productIDs)
//
//            self.products = loadedProducts
//            
//            //  Sắp xếp lại mảng (cho chắc chắn)
//            //    để đảm bảo thứ tự là 4, 5, 6, 7
//            //    (dựa trên tên hiển thị "HP 4 Questions"...)
//            self.products.sort { $0.displayName < $1.displayName }
             products = try await Product.products(for: ["hp4", "hp5", "hp6", "hp7"])
            products.sort {
                $0.displayName < $1.displayName
            }
            
        } catch {
            print("Không thể tải sản phẩm: \(error)")
        }
    }
    
    // Nhiệm vụ 2: Xử lý khi người dùng nhấn nút mua
    func purchase(_ product: Product) async {
        do {
            let result = try await product.purchase()
            
            switch result {
            case .success(let verificationResult):
                switch verificationResult {
                case .unverified(let signedType, let verificationError):
                    print("Error on : \(signedType): \(verificationError)")
                case .verified(let signedType):
                    purchased.insert(signedType.productID)
                    
                    await signedType.finish()
                }
            case .userCancelled:
                break
            case .pending:
                break
            @unknown default:
                break
            }
        } catch {
            print("Không thể mua sản phẩm: \(error)")
        }
    }
    
    // Nhiệm vụ 3: Kiểm tra các sản phẩm đã mua
    
//    private func checkPurchased() async {
//        for product in products {
//            
//            guard let status = await product.currentEntitlement else {
//                continue
//            }
//            switch status {
//                
//            case .unverified(let signedType, let verificationError):
//                print("Error on : \(signedType): \(verificationError)")
//            case .verified(let signedType):
//                
//                if signedType.revocationDate == nil {
//                    // Thêm ID sản phẩm vào Set đã mua
//                    purchased.insert(signedType.productID)
//                } else {
//                    // Nếu `revocationDate` TỒN TẠI,
//                    // nghĩa là người dùng đã được hoàn tiền.
//                    // Xóa ID sản phẩm khỏi Set đã mua.
//                    purchased.remove(signedType.productID)
//                }
//                
//                //  Giao dịch KHÔNG HỢP LỆ (giả mạo)
////            case .unverified(_, let error):
////                print("Giao dịch không hợp lệ: \(error.localizedDescription)")
//            }
//        }
//    }
    private func checkPurchased() async {
        for product in products {
            // Duyệt qua các entitlement hiện tại
            for await entitlement in product.currentEntitlements {
                switch entitlement {
                case .verified(let transaction):
                    if transaction.revocationDate == nil {
                        purchased.insert(transaction.productID)
                    } else {
                        purchased.remove(transaction.productID)
                    }
                case .unverified(_, let error):
                    print(" Giao dịch không hợp lệ: \(error.localizedDescription)")
                }
            }
        }
    }


    
    // Nhiệm vụ 4: "Lắng nghe" các thay đổi giao dịch
    private func watchForUpdates() -> Task<Void, Never> {
        
        Task(priority: .background) {
            
            //    Đây là một vòng lặp đặc biệt sẽ "ngủ"
            //    cho đến khi Apple gửi một cập nhật (vd: phụ huynh duyệt mua)
            for await _ in Transaction.updates {
                
                //  Khi có cập nhật, chạy lại hàm checkPurchased
                //    để đồng bộ lại trạng thái (đã mua/đã hoàn tiền)
                await checkPurchased()
            }
        }
    }
}
