//
//  ContentView.swift
//  IRNSDR
//
//  Created by Phil on 2025/6/17.
//

import SwiftUI

struct ContentView: View {
    
    @State var isAnimating: Bool = false
    @State var isOnboardingViewActive: Bool = false
    @State private var path = NavigationPath()
    
    var body: some View {
        if isOnboardingViewActive {
            NavigationStack(path: $path, root: {
                HomeView()
            })
            
        } else {
            VStack {
                // MARK: - Header
                Text("NSDR")
                    .font(.system(size: 60))
                    .fontWeight(.heavy)
                    .foregroundStyle(.red)
                
                Text("""
            It is good
            """)
                .font(.title3)
                .fontWeight(.light)
                .foregroundStyle(.red)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 10)
                
            } //: Header
            .padding()
            // MARK: - Center
            ZStack {
                ZStack {
                    Circle()
                        .stroke(Color.red.opacity(0.5), style: StrokeStyle())
                    Circle().stroke(.red.opacity(0.7), style: StrokeStyle())
                        .frame(width: 260, height: 260, alignment: .center)
                } //: ZStack
                .blur(radius: isAnimating ? 1 : 10)
                .opacity(isAnimating ? 1 : 0)
                .scaleEffect(isAnimating ? 1 : 0.5)
                .animation(.easeOut(duration: 1), value: 1)
                .onAppear {
                    isAnimating = true
                }
            }
            .onAppear {
                isAnimating = true
            }
            .padding()
            ZStack {
                Capsule()
                    .fill(.blue.opacity(0.5))
                Capsule()
                    .fill(.blue.opacity(0.7))
                    .padding(8)
                Image(systemName: "chevron.right.2")
                    .font(.system(size: 24, weight: .bold))
            }
            .foregroundStyle(.white)
            .frame(width: 260, height: 40, alignment: .center)
            //        .offset(x: buttonOffSet)
            .gesture(
                DragGesture()
                    .onChanged { gesture in
                        let a = gesture.location.x
                        if a > 50 {
                            isOnboardingViewActive = true
                            path.append("zzz")
                            
                        }
                    }
            )
        }
    }
}

#Preview {
    ContentView()
}
