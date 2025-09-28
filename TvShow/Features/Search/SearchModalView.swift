//
//  SearchModalView.swift
//  TvShow
//
//  Created by Naomie Mimouni on 21/09/2025.
//
import SwiftUI

struct SearchModalView : View {
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = SearchVM(service: TMDBService.shared)
    
    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    var body: some View {
        NavigationStack{
            VStack {
                Picker("Type", selection: $viewModel.selectedType) {
                    Text("All").tag(MediaType?.none)
                    Text("Movies").tag(MediaType?.some(.movie))
                    Text("TV Shows").tag(MediaType?.some(.tvShow))
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                TextField("Search...", text: $viewModel.query)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.error {
                    Text("Error: \(error)").foregroundColor(.red)
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 15) {
                            ForEach(viewModel.results) { media in
                                NavigationLink(destination: DetailsView(mediaItem: media)) {
                                    MediaCard(item: media)
                                    
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 12)
                    }
                    
                }
                Spacer()
            }
            
            .navigationTitle("Search")
        }
    }
    
}
