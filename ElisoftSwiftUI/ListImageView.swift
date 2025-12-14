//
//  ListImageView.swift
//  ElisoftSwiftUI
//
//  Created by Bé Gạo on 18/9/25.
//

import SwiftUI

struct ImageCell: View {
    let item: ImageItem
    
    var body: some View {
        CachedAsyncImage(url: URL(string: String(item.url))!, cacheKey: item.id)
            .scaledToFit()
            .frame(maxWidth: .infinity) // fill available width from LazyVGrid column
            .aspectRatio(1, contentMode: .fit) // keep square
            .clipped()
    }
}

struct ListImageView: View {
    @StateObject private var viewModel = ListImageViewModel()
    @State private var selectedSection = 0
    
    let columns = Array(repeating: GridItem(.flexible(), spacing: 2), count: 7)
    
    var body: some View {
        NavigationView {
            TabView(selection: $selectedSection) {
                ForEach(viewModel.images.indices, id: \.self) { sectionIndex in
                    GeometryReader { geo in
                        VStack(spacing: 0) {
                            SectionView(items: viewModel.images[sectionIndex], columns: columns)
                            Spacer()
                        }
                        .id(viewModel.reloadToken)
                        .frame(width: geo.size.width, height: geo.size.height, alignment: .top)
                    }
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .always))
            .navigationTitle("Image Grid")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        withAnimation {
                            viewModel.addItem()
                            selectedSection = viewModel.images.count - 1 // 👈 jump to last section
                        }
                    }) {
                        Image(systemName: "plus")
                    }
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    Button(action: {
                        viewModel.initItems()
                        DispatchQueue.main.async {
                            withAnimation {
                                selectedSection = 0
                            }
                        }
                    }) {
                        Image(systemName: "repeat.circle")
                    }
                }
            }
            Text("This is MainView")
        }
        .navigationViewStyle(.stack)
        .onAppear {
            viewModel.initItems()
        }
    }
}

struct SectionView: View {
    let items: [ImageItem]
    let columns: [GridItem]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 2) {
                ForEach(items, id: \.id) { item in
                    ImageCell(item: item)
                }
            }
        }
    }
}

#Preview {
    ListImageView()
}
