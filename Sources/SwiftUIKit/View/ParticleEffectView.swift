import SwiftUI

/// 粒子效果视图，用于创建并显示粒子动画效果
struct ParticleEffectView: View {
    /// 存储所有粒子信息的数组
    @State private var particles: [Particle] = []
    
    var body: some View {
        // 使用 ZStack 进行视图的层叠布局
        ZStack {
            // 遍历 `particles` 数组，为每个粒子创建对应的视图
            ForEach(particles) { particle in
                Circle()
                    .fill(Color.white)
                    .frame(width: 5 * particle.scale, height: 5 * particle.scale)
                    .position(particle.position)
                    .opacity(particle.opacity)
            }
        }
        .onAppear {
            // 视图出现时，启动一个定时器，每隔 0.1 秒更新一次粒子状态
            Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
                // 添加一个新的粒子
                self.particles.append(Particle(position: CGPoint(x: 100, y: 100), opacity: 1, scale: 1))
                // 过滤掉透明度小于等于 0 的粒子
                self.particles = self.particles.filter { $0.opacity > 0 }
                // 更新每个粒子的位置、透明度和缩放比例
                for i in 0..<self.particles.count {
                    self.particles[i].position.x += CGFloat.random(in: -5...5)
                    self.particles[i].position.y += CGFloat.random(in: -5...5)
                    self.particles[i].opacity -= 0.05
                    self.particles[i].scale -= 0.01
                }
            }
        }
    }
}

/// 粒子结构体，用于存储粒子的位置、透明度和缩放比例
struct Particle: Identifiable {
    /// 粒子的唯一标识符
    let id = UUID()
    /// 粒子的位置
    var position: CGPoint
    /// 粒子的透明度
    var opacity: Double
    /// 粒子的缩放比例
    var scale: CGFloat
}
