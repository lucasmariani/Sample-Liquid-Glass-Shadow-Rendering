//
//  GlassEffectContainerView.swift
//  Sample-Liquid-Shadow-issue
//
//  Created by Lucas Mariani on 13/1/26.
//

import SwiftUI

struct GlassEffectContainerView: View {
    let tintColor: Color?
    let width: CGFloat
    let height: CGFloat
    
    init(tintColor: Color? = nil, width: CGFloat = 250, height: CGFloat = 250) {
        self.tintColor = tintColor
        self.width = width
        self.height = height
    }
    
    var body: some View {
        if #available(iOS 18.0, *) {
            Rectangle()
                .fill(Color.clear)
                .frame(width: width, height: height)
                .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 0))
                .tint(tintColor)
        } else {
            Rectangle()
                .fill(Color.clear)
                .frame(width: width, height: height)
                .background(.ultraThinMaterial)
        }
    }
}
