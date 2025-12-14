//
//  ListImageViewModel.swift
//  ElisoftSwiftUI
//
//  Created by Bé Gạo on 18/9/25.
//

import Foundation
import Combine

class ListImageViewModel: ObservableObject {
    private var cancellables: Set<AnyCancellable> = []
    @Published var reloadToken = UUID()   // 👈 changes every reload

    @Published var images: [[ImageItem]] = []
    var maxItemsInSection: Int = 70

    func addItem() {
        if !images.isEmpty && images[images.count - 1].count < maxItemsInSection {
            // add inside the last section
            let section = images.count - 1
            let newRow = images[section].count
            let newItem = ImageItem(id: "\(section)-\(newRow)", url: "https://picsum.photos/200")
            images[section].append(newItem)
            
        } else {
            // add a new section
            let newSection = images.count
            let newItem = ImageItem(id: "\(newSection)-0", url: "https://picsum.photos/200")
            images.append([newItem])
        }
    }
    private func reloadAllItems() {
        reloadToken = UUID()
        ImageCache.shared.removeAllObjects()
    }
    func initItems() {
        reloadAllItems()
        images.removeAll()
        var newArrayItems: [[ImageItem]] = []
        
        for index in 0..<140 {
            let section = index / self.maxItemsInSection
            let row = index % self.maxItemsInSection
            let item = ImageItem(id: "\(section)-\(row)", url: "https://picsum.photos/200")
            
            if var lastPage = newArrayItems.last, lastPage.count < self.maxItemsInSection {
                lastPage.append(item)
                newArrayItems[newArrayItems.count - 1] = lastPage
            } else {
                newArrayItems.append([item])
            }
        }
        self.images = newArrayItems
        
        var arrrr = [3, 4, 3, 2, 3, -1, 3, 3, 2, 9, 13, 3]
        print("solutionAA: \(solutionAA(&arrrr))")
    }
    
    public func solutionAA(_ A : inout [Int]) -> Int {
        let n = A.count
        if n == 0 { return -1 }
        
        // Step 1: Find candidate using Boyer-Moore
        var candidate = A[0]
        var count = 0
        for value in A { // [3, 4, 3, 2, 3, -1, 3, 3]
            print("value: \(value) - count: \(count)")
            if count == 0 { //Count = 0
                candidate = value
                count = 1
                print("count: \(count)")
            } else if value == candidate { // value == candidate, lúc này tăng count lên 1
                count += 1
                print("count +1: \(count)")
            } else { // count != 0
                count -= 1
                print("count -1: \(count)")
            }
            print("candidate: \(candidate) - count: \(count) - value: \(value)")
            print("--------")
        }
        print("=================================")
        print("candidate: \(candidate)")
        // Step 2: Verify candidate
        var occurrence = 0
        var index = -1
        for (i, value) in A.enumerated() {
            if value == candidate {
                occurrence += 1
                index = i   // keep last index (any index is fine)
            }
        }
        
        return occurrence > n / 2 ? index : -1
    }

}

struct ImageItem {
    let id: String
    let url: String
}
