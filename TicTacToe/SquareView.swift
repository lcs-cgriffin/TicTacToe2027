//
//  SquareView.swift
//  TicTacToe
//
//  Draws one square of the board: empty, or with an X or an O in it.
//  You do not need to change this file, except to try the TRY below.
//

import SwiftUI

struct SquareView: View {

    // MARK: - Stored properties

    // What is in this square: "X", "O", or "" when the square is empty.
    let mark: String

    // MARK: - Computed properties

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                // A frosted fill: pale in Light Mode, dark grey in Dark Mode.
                .fill(.thickMaterial)
                .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 3)

            // TRY: Change the symbols or colours for X and O.
            //      The SF Symbols app shows the name of every symbol.
            if mark == "X" {
                Image(systemName: "xmark")
                    .font(.system(size: 56, weight: .black))
                    .foregroundStyle(Color.blue)
                    // When the mark appears, it grows from nothing to full size.
                    .transition(.scale)
            } else if mark == "O" {
                Image(systemName: "circle")
                    .font(.system(size: 56, weight: .black))
                    .foregroundStyle(Color.orange)
                    // When the mark appears, it grows from nothing to full size.
                    .transition(.scale)
            }
        }
        .aspectRatio(1.0, contentMode: .fit)
    }
}

#Preview {
    HStack {
        SquareView(mark: "X")
        SquareView(mark: "O")
        SquareView(mark: "")
    }
    .padding()
}
