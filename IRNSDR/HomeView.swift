//
//  HomeView.swift
//  IRNSDR
//
//  Created by Phil on 2025/6/21.
//

import SwiftUI

struct HomeView: View {
    
    @State var isAnimation = false
    
    var body: some View {
        VStack {
            Image(systemName: "chevron.right.2")
                .resizable()
                .scaledToFit()
                .padding()
                .offset(y: isAnimation ? 30 : -30)
                .animation(.easeInOut(duration: 4).repeatForever(), value: isAnimation)
                
        }.onAppear {
            isAnimation = true
        }
        
        Text("123")
        
        Button  {
            
        } label: {
            Text("Restart")
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
        .controlSize(.large)

    }
}

#Preview {
    HomeView()
}
