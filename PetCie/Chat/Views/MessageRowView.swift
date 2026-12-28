


import SwiftUI

struct messageRowView: View {
    
    let message: MessagesData
    @State private var isPressed = false
   
    
    var body: some View {
        
        VStack {
            
            HStack {
                
                NavigationLink {
                    
                    ChatView(item:message)
                } label: {
                    
                    Image(message.authorImage)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 47, height: 49)
                        .clipShape(Circle())
                    
                    VStack(alignment: .leading) {
                        Text(message.author)
                            .font(.body)
                            .bold()
                            .padding(.trailing, 180)
                        Text(message.lastMessage)
                            .lineLimit(1)
                            .padding(.trailing, 20)
                        
                    }
                    
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                }
                .buttonStyle(.plain)
                .scaleEffect(isPressed ? 0.96 : 1)
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in
                            isPressed = true
                        }
                        .onEnded { _ in
                            isPressed = false
                        }
                )
                
            }
            
            .padding(16)
            .frame(maxWidth: .infinity)
            .glassEffect()
            .background(
            RoundedRectangle(cornerRadius: 60)
                .fill(
                        LinearGradient(
                            colors: [.lightActive],
                            startPoint: .top,
                            endPoint: .bottom
                            
                        )
                        
                    )
                
            )
            
            .padding(.leading, 16)
            .padding(.trailing, 16)
            
        }
        
        .foregroundStyle(.black)
        
    }
    
}

#Preview {
    
    messageRowView(message: messages[0])
    
}
