//
//  HanZiWonderLabApp.swift
//  HanZiWonderLab
//
//  主应用入口 - 流线型设计
//  设计理念：STEM + 语文启蒙，趣味学习体验
//

import SwiftUI

@main
struct HanZiWonderLabApp: App {
    @StateObject private var learningProgress = LearningProgressManager()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(learningProgress)
        }
    }
}

// MARK: - 学习进度管理
class LearningProgressManager: ObservableObject {
    @Published var completedCharacters: Set<Int> = []
    @Published var stars: [Int: Int] = [:] // characterId -> star count (1-3)
    @Published var currentGrade: Int = 1
    @Published var selectedCategory: HanZi.Category?
    
    func markCompleted(_ characterId: Int, stars: Int) {
        completedCharacters.insert(characterId)
        self.stars[characterId] = min(max(stars, 1), 3)
    }
    
    func progressForGrade(_ grade: Int) -> Double {
        let db = HanZiDatabase.shared
        let characters = db.charactersByGrade(grade)
        guard !characters.isEmpty else { return 0 }
        let completed = characters.filter { completedCharacters.contains($0.id) }.count
        return Double(completed) / Double(characters.count)
    }
    
    func totalStars() -> Int {
        return stars.values.reduce(0, +)
    }
}

// MARK: - 主界面
struct ContentView: View {
    @EnvironmentObject var progress: LearningProgressManager
    @State private var selectedTab = 0
    @State private var showOnboarding = true
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // 首页 - 探索中心
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }
                .tag(0)
            
            // 一年级汉字
            GradeLevelView(grade: 1)
                .tabItem {
                    Label("一年级", systemImage: "number.circle.fill")
                }
                .tag(1)
            
            // 二年级汉字
            GradeLevelView(grade: 2)
                .tabItem {
                    Label("二年级", systemImage: "number.circle.fill")
                }
                .tag(2)
            
            // 分类探索
            CategoryExplorationView()
                .tabItem {
                    Label("分类", systemImage: "square.grid.2x2.fill")
                }
                .tag(3)
            
            // 我的成就
            AchievementView()
                .tabItem {
                    Label("成就", systemImage: "star.fill")
                }
                .tag(4)
        }
        .accentColor(.purple)
        .sheet(isPresented: $showOnboarding) {
            OnboardingView(showOnboarding: $showOnboarding)
        }
    }
}

// MARK: - 欢迎引导页
struct OnboardingView: View {
    @Binding var showOnboarding: Bool
    @State private var currentPage = 0
    
    let pages = [
        OnboardingPage(
            title: "欢迎来到汉字奇妙屋！",
            description: "一起探索汉字的奥秘，像科学家一样观察，像工程师一样建造！",
            image: "🏠",
            color: Color.purple
        ),
        OnboardingPage(
            title: "STEM 学习方法",
            description: "科学观察 • 技术互动 • 工程构建 • 数学规律\n让学习变得更有趣！",
            image: "🔬",
            color: Color.blue
        ),
        OnboardingPage(
            title: "开始冒险吧！",
            description: "完成每个汉字的学习，收集星星，成为汉字小达人！",
            image: "⭐",
            color: Color.orange
        )
    ]
    
    var body: some View {
        VStack {
            TabView(selection: $currentPage) {
                ForEach(0..<pages.count, id: \.self) { index in
                    OnboardingPageView(page: pages[index])
                        .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
            
            HStack {
                ForEach(0..<pages.count, id: \.self) { index in
                    Circle()
                        .fill(currentPage == index ? Color.purple : Color.gray.opacity(0.3))
                        .frame(width: 10, height: 10)
                }
            }
            .padding()
            
            Button(action: {
                if currentPage < pages.count - 1 {
                    currentPage += 1
                } else {
                    showOnboarding = false
                }
            }) {
                Text(currentPage < pages.count - 1 ? "下一步" : "开始探索")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .cornerRadius(15)
            }
            .padding(.horizontal, 40)
            .padding(.bottom, 50)
        }
    }
}

struct OnboardingPage {
    let title: String
    let description: String
    let image: String
    let color: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text(page.image)
                .font(.system(size: 120))
            
            Text(page.title)
                .font(.title.bold())
                .foregroundColor(page.color)
                .multilineTextAlignment(.center)
            
            Text(page.description)
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Spacer()
        }
        .padding()
    }
}

// MARK: - 首页视图
struct HomeView: View {
    @EnvironmentObject var progress: LearningProgressManager
    @State private var selectedCharacter: HanZi?
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 25) {
                    // 欢迎横幅
                    WelcomeBanner()
                    
                    // 快速开始
                    QuickStartSection(selectedCharacter: $selectedCharacter)
                    
                    // 学习进度
                    ProgressSection()
                    
                    // 今日推荐
                    FeaturedCharacterSection(selectedCharacter: $selectedCharacter)
                    
                    // STEM 实验室入口
                    STEMLabEntrySection()
                }
                .padding()
            }
            .navigationTitle("汉字奇妙屋")
            .navigationBarHidden(true)
            .sheet(item: $selectedCharacter) { character in
                CharacterDetailView(character: character)
            }
        }
    }
}

struct WelcomeBanner: View {
    var body: some View {
        VStack(spacing: 15) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("小朋友，你好呀！👋")
                        .font(.title2.bold())
                    
                    Text("今天想学哪个汉字呢？")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "sparkles")
                    .font(.title)
                    .foregroundColor(.yellow)
            }
        }
        .padding(20)
        .background(
            LinearGradient(
                colors: [Color.purple.opacity(0.8), Color.blue.opacity(0.6)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .foregroundColor(.white)
        .cornerRadius(20)
        .shadow(color: .purple.opacity(0.3), radius: 10, x: 0, y: 5)
    }
}

struct QuickStartSection: View {
    @Binding var selectedCharacter: HanZi?
    
    let quickActions: [(String, String, Color)] = [
        ("魔法书写", "pencil.tip.crop.circle.badge.plus", .pink),
        ("汉字积木", "cube.box.fill", .orange),
        ("AR 寻宝", "arkit", .green),
        ("象形演变", "circle.lefthalf.filled", .blue)
    ]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("快速开始")
                .font(.title2.bold())
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: 4), spacing: 15) {
                ForEach(quickActions, id: \.0) { action in
                    QuickActionButton(
                        title: action.0,
                        icon: action.1,
                        color: action.2,
                        action: {
                            // TODO: Navigate to respective feature
                        }
                    )
                }
            }
        }
    }
}

struct QuickActionButton: View {
    let title: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .frame(width: 50, height: 50)
                    .background(color)
                    .clipShape(Circle())
                
                Text(title)
                    .font(.caption2)
                    .foregroundColor(.primary)
                    .lineLimit(1)
            }
        }
    }
}

struct ProgressSection: View {
    @EnvironmentObject var progress: LearningProgressManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Text("学习进度")
                    .font(.title2.bold())
                
                Spacer()
                
                Text("\(Int(progress.progressForGrade(progress.currentGrade) * 100))%")
                    .font(.title3.bold())
                    .foregroundColor(.purple)
            }
            
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 20)
                    
                    RoundedRectangle(cornerRadius: 10)
                        .fill(
                            LinearGradient(
                                colors: [.purple, .pink],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geometry.size.width * progress.progressForGrade(progress.currentGrade), height: 20)
                }
            }
            .frame(height: 20)
            
            HStack {
                Label("\(progress.completedCharacters.count)个汉字", systemImage: "checkmark.circle.fill")
                    .foregroundColor(.green)
                
                Spacer()
                
                Label("\(progress.totalStars())颗星星", systemImage: "star.fill")
                    .foregroundColor(.yellow)
            }
            .font(.caption)
        }
    }
}

struct FeaturedCharacterSection: View {
    @Binding var selectedCharacter: HanZi?
    
    let db = HanZiDatabase.shared
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("今日推荐")
                .font(.title2.bold())
            
            HStack(spacing: 15) {
                ForEach(db.grade1Characters.prefix(3)) { character in
                    FeaturedCharacterCard(character: character) {
                        selectedCharacter = character
                    }
                }
            }
        }
    }
}

struct FeaturedCharacterCard: View {
    let character: HanZi
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 10) {
                Text(character.character)
                    .font(.system(size: 50, weight: .bold))
                    .foregroundColor(.purple)
                
                Text(character.pinyin)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Text(character.meaning)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
        }
    }
}

struct STEMLabEntrySection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("STEM 实验室")
                .font(.title2.bold())
            
            HStack(spacing: 15) {
                STEMLabCard(
                    title: "科学观察",
                    description: "探索汉字起源",
                    icon: "microscope.fill",
                    color: .blue
                )
                
                STEMLabCard(
                    title: "工程构建",
                    description: "拼搭汉字积木",
                    icon: "hammer.fill",
                    color: .orange
                )
            }
        }
    }
}

struct STEMLabCard: View {
    let title: String
    let description: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(.white)
                .padding(12)
                .background(color)
                .cornerRadius(10)
            
            Text(title)
                .font(.headline)
            
            Text(description)
                .font(.caption)
                .foregroundColor(.gray)
            
            Spacer()
        }
        .frame(maxWidth: .infinity, minHeight: 120)
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: color.opacity(0.3), radius: 8, x: 0, y: 4)
    }
}

// MARK: - 年级视图
struct GradeLevelView: View {
    let grade: Int
    @State private var selectedCharacter: HanZi?
    @State private var selectedCategory: HanZi.Category?
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // 分类筛选
                CategoryFilterBar(selectedCategory: $selectedCategory, grade: grade)
                
                // 汉字网格
                ScrollView {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 5), spacing: 20) {
                        ForEach(filteredCharacters) { character in
                            CharacterGridCell(character: character) {
                                selectedCharacter = character
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("小学\(grade)年级")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedCharacter) { character in
                CharacterDetailView(character: character)
            }
        }
    }
    
    var filteredCharacters: [HanZi] {
        let db = HanZiDatabase.shared
        let characters = db.charactersByGrade(grade)
        
        if let category = selectedCategory {
            return characters.filter { $0.category == category }
        }
        return characters
    }
}

struct CategoryFilterBar: View {
    @Binding var selectedCategory: HanZi.Category?
    let grade: Int
    
    var categories: [HanZi.Category] {
        let db = HanZiDatabase.shared
        let characters = db.charactersByGrade(grade)
        return Array(Set(characters.map { $0.category }))
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                FilterChip(title: "全部", isSelected: selectedCategory == nil) {
                    selectedCategory = nil
                }
                
                ForEach(categories, id: \.self) { category in
                    FilterChip(title: category.rawValue, isSelected: selectedCategory == category) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 10)
        }
        .background(Color.gray.opacity(0.1))
    }
}

struct FilterChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption.bold())
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.purple : Color.white)
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isSelected ? Color.purple : Color.gray.opacity(0.3), lineWidth: 1)
                )
        }
    }
}

struct CharacterGridCell: View {
    let character: HanZi
    let action: () -> Void
    @EnvironmentObject var progress: LearningProgressManager
    
    var isCompleted: Bool {
        progress.completedCharacters.contains(character.id)
    }
    
    var stars: Int {
        progress.stars[character.id] ?? 0
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                ZStack {
                    Text(character.character)
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(isCompleted ? .purple : .primary)
                    
                    if isCompleted {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.caption)
                            .foregroundColor(.green)
                            .offset(x: 25, y: -25)
                    }
                }
                
                Text(character.pinyin)
                    .font(.caption2)
                    .foregroundColor(.gray)
                
                // 星星显示
                HStack(spacing: 2) {
                    ForEach(0..<3, id: \.self) { index in
                        Image(systemName: index < stars ? "star.fill" : "star")
                            .font(.caption2)
                            .foregroundColor(index < stars ? .yellow : .gray.opacity(0.3))
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
        }
    }
}

// MARK: - 分类探索视图
struct CategoryExplorationView: View {
    @State private var selectedCategory: HanZi.Category?
    @State private var selectedCharacter: HanZi?
    
    let categoriesWithIcons: [(HanZi.Category, String)] = [
        (.nature, "🌿"),
        (.numbers, "🔢"),
        (.family, "👨‍👩‍👧"),
        (.animals, "🐾"),
        (.actions, "🏃"),
        (.emotions, "😊"),
        (.objects, "🎒"),
        (.directions, "🧭")
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 20), count: 2), spacing: 20) {
                    ForEach(categoriesWithIcons, id: \.0) { category, icon in
                        CategoryCard(
                            category: category,
                            icon: icon,
                            isSelected: selectedCategory == category
                        ) {
                            selectedCategory = category
                        }
                    }
                }
                .padding()
                
                if let category = selectedCategory {
                    Text("\(category.rawValue)类别的汉字")
                        .font(.title2.bold())
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 15), count: 4), spacing: 15) {
                        ForEach(HanZiDatabase.shared.charactersByCategory(category)) { character in
                            CharacterGridCell(character: character) {
                                selectedCharacter = character
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("分类探索")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedCharacter) { character in
                CharacterDetailView(character: character)
            }
        }
    }
}

struct CategoryCard: View {
    let category: HanZi.Category
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var characterCount: Int {
        HanZiDatabase.shared.charactersByCategory(category).count
    }
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 12) {
                Text(icon)
                    .font(.system(size: 50))
                
                Text(category.rawValue)
                    .font(.headline)
                
                Text("\(characterCount)个汉字")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(isSelected ? Color.purple.opacity(0.1) : Color.white)
            .cornerRadius(15)
            .overlay(
                RoundedRectangle(cornerRadius: 15)
                    .stroke(isSelected ? Color.purple : Color.gray.opacity(0.2), lineWidth: isSelected ? 2 : 1)
            )
        }
    }
}

// MARK: - 成就视图
struct AchievementView: View {
    @EnvironmentObject var progress: LearningProgressManager
    
    let badges = [
        Badge(id: 1, title: "初识汉字", description: "学会 5 个汉字", icon: "🌱", requirement: 5),
        Badge(id: 2, title: "小有所成", description: "学会 20 个汉字", icon: "🌿", requirement: 20),
        Badge(id: 3, title: "汉字达人", description: "学会 40 个汉字", icon: "🌳", requirement: 40),
        Badge(id: 4, title: "三星学霸", description: "获得 50 颗星星", icon: "⭐", requirement: 50, isStarRequirement: true),
        Badge(id: 5, title: "STEM 小科学家", description: "完成所有科学观察", icon: "🔬", requirement: 10, isSpecial: true),
        Badge(id: 6, title: "小小工程师", description: "完成所有工程构建", icon: "🏗️", requirement: 10, isSpecial: true)
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // 总览
                    AchievementOverview()
                    
                    // 徽章列表
                    Text("我的徽章")
                        .font(.title2.bold())
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)
                    
                    ForEach(badges) { badge in
                        AchievementBadgeRow(badge: badge, progress: progress)
                    }
                }
                .padding(.bottom)
            }
            .navigationTitle("我的成就")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct AchievementOverview: View {
    @EnvironmentObject var progress: LearningProgressManager
    
    var body: some View {
        HStack(spacing: 20) {
            StatCard(value: "\(progress.completedCharacters.count)", label: "已学汉字", icon: "book.fill", color: .blue)
            StatCard(value: "\(progress.totalStars())", label: "获得星星", icon: "star.fill", color: .yellow)
        }
        .padding()
    }
}

struct StatCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
                .padding(12)
                .background(color)
                .clipShape(Circle())
            
            Text(value)
                .font(.title2.bold())
            
            Text(label)
                .font(.caption)
                .foregroundColor(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: color.opacity(0.3), radius: 8, x: 0, y: 4)
    }
}

struct Badge: Identifiable {
    let id: Int
    let title: String
    let description: String
    let icon: String
    let requirement: Int
    var isStarRequirement: Bool = false
    var isSpecial: Bool = false
}

struct AchievementBadgeRow: View {
    let badge: Badge
    @ObservedObject var progress: LearningProgressManager
    
    var isUnlocked: Bool {
        if badge.isStarRequirement {
            return progress.totalStars() >= badge.requirement
        } else if badge.isSpecial {
            // Special badges logic would go here
            return false
        } else {
            return progress.completedCharacters.count >= badge.requirement
        }
    }
    
    var body: some View {
        HStack(spacing: 15) {
            Text(badge.icon)
                .font(.system(size: 40))
                .opacity(isUnlocked ? 1.0 : 0.3)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(badge.title)
                    .font(.headline)
                    .foregroundColor(isUnlocked ? .primary : .gray)
                
                Text(badge.description)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                ProgressView(value: min(1.0, Double(currentProgress) / Double(badge.requirement)))
                    .frame(width: 150)
            }
            
            Spacer()
            
            if isUnlocked {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundColor(.green)
                    .font(.title2)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
    
    var currentProgress: Int {
        if badge.isStarRequirement {
            return progress.totalStars()
        } else {
            return progress.completedCharacters.count
        }
    }
}

// MARK: - 汉字详情视图（包含 STEM 学习流程）
struct CharacterDetailView: View {
    let character: HanZi
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var progress: LearningProgressManager
    @State private var currentStep = 0
    
    let steps = ["引入", "探索", "解释", "实践", "评价"]
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // 步骤指示器
                StepIndicator(steps: steps, currentStep: currentStep)
                    .padding()
                
                TabView(selection: $currentStep) {
                    // 引入阶段
                    IntroductionStep(character: character)
                        .tag(0)
                    
                    // 探索阶段
                    ExplorationStep(character: character)
                        .tag(1)
                    
                    // 解释阶段
                    ExplanationStep(character: character)
                        .tag(2)
                    
                    // 实践阶段
                    PracticeStep(character: character)
                        .tag(3)
                    
                    // 评价阶段
                    EvaluationStep(character: character, onComplete: { stars in
                        progress.markCompleted(character.id, stars: stars)
                        dismiss()
                    })
                        .tag(4)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // 导航按钮
                NavigationButtons(currentStep: currentStep, totalSteps: steps.count, onNext: {
                    withAnimation {
                        currentStep += 1
                    }
                }, onPrevious: {
                    withAnimation {
                        currentStep -= 1
                    }
                })
                .padding()
            }
            .navigationTitle(character.character)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("关闭") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct StepIndicator: View {
    let steps: [String]
    let currentStep: Int
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(0..<steps.count, id: \.self) { index in
                VStack(spacing: 4) {
                    Circle()
                        .fill(index <= currentStep ? Color.purple : Color.gray.opacity(0.3))
                        .frame(width: 12, height: 12)
                    
                    Text(steps[index])
                        .font(.caption2)
                        .foregroundColor(index <= currentStep ? .purple : .gray)
                }
                
                if index < steps.count - 1 {
                    Rectangle()
                        .fill(index < currentStep ? Color.purple : Color.gray.opacity(0.3))
                        .frame(height: 2)
                        .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

struct IntroductionStep: View {
    let character: HanZi
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text(character.character)
                    .font(.system(size: 150, weight: .bold))
                    .foregroundColor(.purple)
                
                VStack(spacing: 10) {
                    Text(character.pinyin)
                        .font(.title2)
                        .foregroundColor(.gray)
                    
                    Text(character.meaning)
                        .font(.title)
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    SectionTitle(title: "组词示例", icon: "text.bubble.fill")
                    
                    FlowLayout {
                        ForEach(character.exampleWords, id: \.self) { word in
                            TagView(text: word)
                        }
                    }
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    SectionTitle(title: "猜一猜", icon: "questionmark.circle.fill")
                    
                    Text("这个字像什么呢？")
                        .font(.headline)
                    
                    Text(character.originDescription)
                        .font(.body)
                        .foregroundColor(.gray)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.yellow.opacity(0.2))
                        .cornerRadius(10)
                }
            }
            .padding()
        }
    }
}

struct ExplorationStep: View {
    let character: HanZi
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                STEMCard(
                    title: "🔬 科学观察",
                    content: character.stemConnection.scienceObservation,
                    color: .blue,
                    icon: "microscope.fill"
                )
                
                STEMCard(
                    title: "💻 技术互动",
                    content: character.stemConnection.technologyInteraction,
                    color: .green,
                    icon: "touchid"
                )
                
                STEMCard(
                    title: "⚙️ 工程结构",
                    content: character.stemConnection.engineeringStructure,
                    color: .orange,
                    icon: "hammer.fill"
                )
                
                STEMCard(
                    title: "📐 数学规律",
                    content: character.stemConnection.mathematicsPattern,
                    color: .purple,
                    icon: "ruler.fill"
                )
            }
            .padding()
        }
    }
}

struct STEMCard: View {
    let title: String
    let content: String
    let color: Color
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(8)
                    .background(color)
                    .cornerRadius(8)
                
                Text(title)
                    .font(.headline)
            }
            
            Text(content)
                .font(.body)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: color.opacity(0.2), radius: 8, x: 0, y: 4)
    }
}

struct ExplanationStep: View {
    let character: HanZi
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                VStack(alignment: .leading, spacing: 15) {
                    SectionTitle(title: "汉字起源", icon: "clock.fill")
                    
                    Text(character.originDescription)
                        .font(.body)
                        .lineSpacing(5)
                    
                    // 这里可以添加象形演变的动画或图片
                    EvolutionPlaceholder(character: character)
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    SectionTitle(title: "笔画信息", icon: "pencil.tip.crop.circle.fill")
                    
                    HStack {
                        InfoBox(title: "笔画数", value: "\(character.strokeCount)")
                        InfoBox(title: "部首", value: character.radical)
                    }
                    
                    StrokeOrderGuide(character: character)
                }
                
                VStack(alignment: .leading, spacing: 15) {
                    SectionTitle(title: "结构分析", icon: "cube.box.fill")
                    
                    Text("这个字是\(structureType)结构")
                        .font(.body)
                    
                    StructureDiagram(character: character)
                }
            }
            .padding()
        }
    }
    
    var structureType: String {
        if character.strokeCount <= 5 { return "独体" }
        if character.character.contains("氵") || character.character.contains("木") { return "左右" }
        if character.character.contains("艹") || character.character.contains("雨") { return "上下" }
        return "其他"
    }
}

struct EvolutionPlaceholder: View {
    let character: HanZi
    
    var body: some View {
        VStack(spacing: 10) {
            Text("象形演变动画区域")
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(character.character)
                .font(.system(size: 80))
                .opacity(0.3)
            
            Text("→")
                .font(.title)
            
            Text(character.character)
                .font(.system(size: 80, weight: .bold))
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(15)
    }
}

struct InfoBox: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 5) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            Text(value)
                .font(.title2.bold())
                .foregroundColor(.purple)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.purple.opacity(0.1))
        .cornerRadius(10)
    }
}

struct StrokeOrderGuide: View {
    let character: HanZi
    
    var body: some View {
        VStack {
            Text("笔画顺序演示")
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack(spacing: 15) {
                ForEach(0..<min(character.strokeCount, 5), id: \.self) { index in
                    Text("\(index + 1)")
                        .font(.title2.bold())
                        .foregroundColor(.white)
                        .frame(width: 40, height: 40)
                        .background(Color.purple)
                        .clipShape(Circle())
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
}

struct StructureDiagram: View {
    let character: HanZi
    
    var body: some View {
        VStack {
            Text("结构示意")
                .font(.caption)
                .foregroundColor(.gray)
            
            // 简化的结构图示
            HStack(spacing: 20) {
                Rectangle()
                    .fill(Color.blue.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(Text("部").foregroundColor(.blue))
                
                Rectangle()
                    .fill(Color.orange.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(Text("件").foregroundColor(.orange))
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .cornerRadius(15)
    }
}

struct PracticeStep: View {
    let character: HanZi
    @State private var showWritingPad = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                PracticeOptionCard(
                    title: "✍️ 魔法书写",
                    description: "用手指或 Apple Pencil 练习书写",
                    icon: "pencil.tip.crop.circle.fill",
                    color: .pink
                ) {
                    showWritingPad = true
                }
                
                PracticeOptionCard(
                    title: "🧩 汉字积木",
                    description: "拖拽部件拼搭完整的汉字",
                    icon: "cube.box.fill",
                    color: .orange
                ) {}
                
                PracticeOptionCard(
                    title: "🔍 AR 寻宝",
                    description: "在现实世界中寻找这个汉字",
                    icon: "arkit",
                    color: .green
                ) {}
                
                PracticeOptionCard(
                    title: "🎮 趣味游戏",
                    description: "通过小游戏巩固记忆",
                    icon: "gamecontroller.fill",
                    color: .purple
                ) {}
            }
            .padding()
        }
        .sheet(isPresented: $showWritingPad) {
            WritingPracticeView(character: character)
        }
    }
}

struct PracticeOptionCard: View {
    let title: String
    let description: String
    let icon: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 15) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(15)
                    .background(color)
                    .cornerRadius(12)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                    
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: color.opacity(0.2), radius: 6, x: 0, y: 3)
        }
    }
}

struct EvaluationStep: View {
    let character: HanZi
    let onComplete: (Int) -> Void
    @State private var selectedStars = 0
    @State private var showCelebration = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text("太棒了！")
                    .font(.title.bold())
                    .foregroundColor(.purple)
                
                Text("你已经完成了「\(character.character)」的学习")
                    .font(.body)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 20) {
                    Text("给自己评几颗星呢？")
                        .font(.headline)
                    
                    HStack(spacing: 20) {
                        ForEach(1...3, id: \.self) { starCount in
                            StarRatingButton(count: starCount, isSelected: selectedStars == starCount) {
                                selectedStars = starCount
                            }
                        }
                    }
                    
                    if selectedStars > 0 {
                        Button(action: {
                            showCelebration = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                onComplete(selectedStars)
                            }
                        }) {
                            Text("完成学习")
                                .font(.title2.bold())
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.purple)
                                .cornerRadius(15)
                        }
                        .padding(.top, 20)
                    }
                }
                
                if showCelebration {
                    CelebrationView()
                }
            }
            .padding()
        }
    }
}

struct StarRatingButton: View {
    let count: Int
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 5) {
                ForEach(0..<count, id: \.self) { _ in
                    Image(systemName: "star.fill")
                        .font(.title)
                        .foregroundColor(isSelected ? .yellow : .gray.opacity(0.5))
                }
            }
            .padding()
            .background(isSelected ? Color.yellow.opacity(0.2) : Color.clear)
            .cornerRadius(10)
        }
    }
}

struct CelebrationView: View {
    var body: some View {
        VStack {
            Text("🎉")
                .font(.system(size: 80))
            
            Text("恭喜你！")
                .font(.title.bold())
                .foregroundColor(.purple)
        }
        .transition(.scale.combined(with: .opacity))
    }
}

// MARK: - 书写练习视图
struct WritingPracticeView: View {
    let character: HanZi
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            VStack {
                Text("请书写：\(character.character)")
                    .font(.title2.bold())
                    .padding()
                
                // 田字格书写区域
                TianZiGeWritingView(character: character)
                    .aspectRatio(1, contentMode: .fit)
                    .padding()
                
                HStack(spacing: 30) {
                    Button("清除") {
                        // Clear writing
                    }
                    .foregroundColor(.gray)
                    
                    Button("完成") {
                        dismiss()
                    }
                    .foregroundColor(.purple)
                    .font(.headline)
                }
                .padding()
            }
            .navigationTitle("魔法书写")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("关闭") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct TianZiGeWritingView: View {
    let character: HanZi
    @State private var paths: [CGPoint] = []
    
    var body: some View {
        ZStack {
            // 田字格背景
            TianZiGeBackground()
            
            // 示范字（浅色）
            Text(character.character)
                .font(.system(size: 200, weight: .bold))
                .foregroundColor(.gray.opacity(0.2))
            
            // 用户书写轨迹
            Path { path in
                for (index, point) in paths.enumerated() {
                    if index == 0 {
                        path.move(to: point)
                    } else {
                        path.addLine(to: point)
                    }
                }
            }
            .stroke(Color.purple, style: StrokeStyle(lineWidth: 8, lineCap: .round, lineJoin: .round))
        }
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    paths.append(value.location)
                }
                .onEnded { _ in
                    // Handle stroke completion
                }
        )
    }
}

struct TianZiGeBackground: View {
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 外框
                Rectangle()
                    .stroke(Color.red, lineWidth: 3)
                
                // 虚线十字
                Path { path in
                    // 竖虚线
                    let centerX = geometry.size.width / 2
                    path.move(to: CGPoint(x: centerX, y: 0))
                    path.addLine(to: CGPoint(x: centerX, y: geometry.size.height))
                    
                    // 横虚线
                    let centerY = geometry.size.height / 2
                    path.move(to: CGPoint(x: 0, y: centerY))
                    path.addLine(to: CGPoint(x: geometry.size.width, y: centerY))
                }
                .stroke(Color.red.opacity(0.5), style: StrokeStyle(lineWidth: 1, dash: [5, 5]))
                
                // 对角辅助线
                Path { path in
                    path.move(to: CGPoint(x: 0, y: 0))
                    path.addLine(to: CGPoint(x: geometry.size.width, y: geometry.size.height))
                    path.move(to: CGPoint(x: geometry.size.width, y: 0))
                    path.addLine(to: CGPoint(x: 0, y: geometry.size.height))
                }
                .stroke(Color.red.opacity(0.2), lineWidth: 0.5)
            }
        }
    }
}

// MARK: - 辅助组件
struct SectionTitle: View {
    let title: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(.purple)
            
            Text(title)
                .font(.headline)
        }
    }
}

struct TagView: View {
    let text: String
    
    var body: some View {
        Text(text)
            .font(.caption)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(Color.purple.opacity(0.1))
            .foregroundColor(.purple)
            .cornerRadius(15)
    }
}

struct FlowLayout: View {
    let children: [TagView]
    
    init(@ViewBuilder content: () -> some View) {
        // Simplified flow layout
        self.children = []
    }
    
    var body: some View {
        WrapLayout {
            ForEach(children.indices, id: \.self) { index in
                children[index]
            }
        }
    }
}

struct WrapLayout: View {
    let content: AnyView
    
    init(@ViewBuilder content: () -> some View) {
        self.content = AnyView(content())
    }
    
    var body: some View {
        content
    }
}

struct NavigationButtons: View {
    let currentStep: Int
    let totalSteps: Int
    let onNext: () -> Void
    let onPrevious: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onPrevious) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("上一步")
                }
                .font(.headline)
                .foregroundColor(currentStep > 0 ? .purple : .gray)
            }
            .disabled(currentStep == 0)
            
            Spacer()
            
            Button(action: onNext) {
                HStack {
                    Text(currentStep == totalSteps - 1 ? "完成" : "下一步")
                    Image(systemName: "chevron.right")
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding(.horizontal, 30)
                .padding(.vertical, 12)
                .background(currentStep < totalSteps - 1 ? Color.purple : Color.green)
                .cornerRadius(25)
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(LearningProgressManager())
}
