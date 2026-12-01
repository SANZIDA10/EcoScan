import SwiftUI

struct QuizView: View {
    @EnvironmentObject var vm: WasteViewModel
    @State private var index = 0
    @State private var score = 0
    @State private var selected: Int? = nil
    @State private var finished = false

    var body: some View {
        NavigationStack {
            Group {
                if vm.questions.isEmpty {
                    Text("No quiz questions found").foregroundColor(.secondary)
                } else if finished {
                    resultView
                } else {
                    questionView
                }
            }
            .padding()
            .navigationTitle("Recycling Quiz")
            // LAB CONCEPT: onDisappear runs when the view leaves the screen.
            .onDisappear {
                if finished { resetQuiz() }
            }
        }
    }

    private func resetQuiz() {
        index = 0
        score = 0
        selected = nil
        finished = false
    }

    private var questionView: some View {
        let q = vm.questions[index]
        return VStack(alignment: .leading, spacing: 20) {
            Text("Question \(index + 1) of \(vm.questions.count)")
                .font(.caption)
                .foregroundColor(.secondary)

            Text(q.question)
                .font(.title3)
                .fontWeight(.semibold)

            QuizOptionsView(options: q.options, correctIndex: q.answerIndex, selected: $selected)

            Spacer()

            Button {
                if selected == q.answerIndex { score += 1 }
                if index + 1 < vm.questions.count {
                    index += 1
                    selected = nil
                } else {
                    finished = true
                }
            } label: {
                Text(index + 1 < vm.questions.count ? "Next" : "Finish")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(selected == nil)
            .opacity(selected == nil ? 0.5 : 1)
        }
    }

    private var resultView: some View {
        VStack(spacing: 16) {
            Image(systemName: score >= vm.questions.count / 2 ? "star.fill" : "leaf")
                .font(.system(size: 60))
                .foregroundColor(.green)
            Text("Your score")
                .font(.headline)
            Text("\(score) / \(vm.questions.count)")
                .font(.system(size: 48, weight: .bold))
            Button {
                resetQuiz()
            } label: {
                Text("Try Again")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}

/// Uses @Binding (Lab: State vs Binding): the child edits the parent's `selected`.
struct QuizOptionsView: View {
    let options: [String]
    let correctIndex: Int
    @Binding var selected: Int?

    var body: some View {
        VStack(spacing: 10) {
            ForEach(options.indices, id: \.self) { i in
                Button {
                    if selected == nil { selected = i }
                } label: {
                    HStack {
                        Text(options[i]).multilineTextAlignment(.leading)
                        Spacer()
                        if let s = selected {
                            if i == correctIndex {
                                Image(systemName: "checkmark.circle.fill").foregroundColor(.green)
                            } else if i == s {
                                Image(systemName: "xmark.circle.fill").foregroundColor(.red)
                            }
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(background(for: i))
                    .cornerRadius(10)
                }
                .foregroundColor(.primary)
            }
        }
    }

    private func background(for i: Int) -> Color {
        guard let s = selected else { return Color.gray.opacity(0.15) }
        if i == correctIndex { return Color.green.opacity(0.3) }
        if i == s { return Color.red.opacity(0.3) }
        return Color.gray.opacity(0.15)
    }
}
