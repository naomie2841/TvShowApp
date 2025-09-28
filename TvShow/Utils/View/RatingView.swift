//
//  RatingView.swift
//  TvShow
//
//  Created by Naomie Mimouni on 18/09/2025.
//
import SwiftUI

struct RatingView : View {
    let voteAverage: Double  // ex: 7.6
    
    private var percentage: Double {
        Double(voteAverage * 10) // 7.6 → 76%
    }
    
    private var color: Color {
        switch percentage {
        case 70...100: return .green
        case 40..<70:  return .yellow
        default:       return .red
        }
    }
    
    var body: some View {
        CircularProgressView(
            percentage: percentage,
            size: 35,
            lineWidth: 3,
            progressColor: color,
            backgroundColor: .black
        )
    }
}
struct CircularProgressView: View {
    let percentage: Double
    let size: CGFloat
    let lineWidth: CGFloat
    let progressColor: Color
    let backgroundColor: Color
    
    var body: some View {
        ZStack {
            // Fond du cercle avec léger relief
            Circle()
                .fill(backgroundColor)
                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 2, y: 2)
                .frame(width: size, height: size)
            
            // Cercle de progression avec effet glow
            Circle()
                .trim(from: 0, to: CGFloat(percentage / 100))
                .stroke(progressColor.opacity(0.9), style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .shadow(color: progressColor.opacity(0.6), radius: 3, x: 0, y: 0)
                .animation(.easeOut(duration: 0.5), value: percentage)
                .frame(width: size, height: size)
            
            // Texte centré
            HStack(alignment: .top, spacing: 0) {
                Text("\(Int(percentage))")
                    .font(.system(size: size * 0.28, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.8), radius: 1)
                Text("%")
                    .font(.system(size: size * 0.15, weight: .bold))
                    .foregroundColor(.white.opacity(0.95))
                    .baselineOffset(size * 0.07)
            }
        }
    }
}

