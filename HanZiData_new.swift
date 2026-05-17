//
//  HanZiData.swift
//  HanZiWonderLab
//
//  包含人教版小学一年级、二年级完整汉字数据
//  一年级上册约100字 + 一年级下册约100字 = 约200字
//  二年级上册约150字 + 二年级下册约150字 = 约300字
//  设计理念：STEM + 语文启蒙
//

import Foundation

struct HanZi: Identifiable, Codable {
    let id: Int
    let character: String
    let pinyin: String
    let grade: Int // 1 or 2
    let semester: Int // 1=上册，2=下册
    let category: Category
    let strokeCount: Int
    let radical: String
    let meaning: String
    let exampleWords: [String]
    let originDescription: String
    let stemConnection: STEMConnection
    
    enum Category: String, Codable, CaseIterable {
        case nature = "自然"
        case numbers = "数字"
        case family = "家庭"
        case animals = "动物"
        case actions = "动作"
        case emotions = "情感"
        case objects = "物品"
        case directions = "方向"
        case plants = "植物"
        case food = "食物"
        case body = "身体"
        case colors = "颜色"
        case time = "时间"
        case school = "学校"
    }
    
    struct STEMConnection: Codable {
        let scienceObservation: String
        let technologyInteraction: String
        let engineeringStructure: String
        let mathematicsPattern: String
    }
}

class HanZiDatabase {
    static let shared = HanZiDatabase()
    
    private init() {}
    
    var allCharacters: [HanZi] {
        return grade1Characters + grade2Characters
    }
    
    var grade1Characters: [HanZi] {
        return [
            // ========== 一年级上册 (100 字) ==========
            // 识字 1-天地人
            HanZi(id: 1, character: "天", pinyin: "tiān", grade: 1, semester: 1, category: .nature, strokeCount: 4, radical: "大", meaning: "天空", exampleWords: ["天空", "蓝天", "今天"], originDescription: "像人头顶上的广阔空间", stemConnection: STEMConnection(scienceObservation: "观察大气层和天气变化", technologyInteraction: "AR 展示不同时间的天空", engineeringStructure: "独体字，上横下大的稳定结构", mathematicsPattern: "对称轴分析")),
            
            HanZi(id: 2, character: "地", pinyin: "dì", grade: 1, semester: 1, category: .nature, strokeCount: 6, radical: "土", meaning: "大地", exampleWords: ["土地", "地球", "地方"], originDescription: "土字旁加也声", stemConnection: STEMConnection(scienceObservation: "认识土壤和地质", technologyInteraction: "3D 地球仪互动", engineeringStructure: "左右结构，土 + 也", mathematicsPattern: "比例与组合")),
            
            HanZi(id: 3, character: "人", pinyin: "rén", grade: 1, semester: 1, category: .family, strokeCount: 2, radical: "人", meaning: "人类", exampleWords: ["人口", "大人", "好人"], originDescription: "像侧面站立的人形", stemConnection: STEMConnection(scienceObservation: "观察人体结构和姿态", technologyInteraction: "拼搭人形积木游戏", engineeringStructure: "三角支撑的稳定结构", mathematicsPattern: "对称与平衡概念")),
            
            HanZi(id: 4, character: "你", pinyin: "nǐ", grade: 1, semester: 1, category: .family, strokeCount: 7, radical: "亻", meaning: "第二人称", exampleWords: ["你们", "你好", "你的"], originDescription: "亻旁加尔声", stemConnection: STEMConnection(scienceObservation: "人际交往与社会关系", technologyInteraction: "对话机器人互动", engineeringStructure: "左右结构组合", mathematicsPattern: "对应关系理解")),
            
            HanZi(id: 5, character: "我", pinyin: "wǒ", grade: 1, semester: 1, category: .family, strokeCount: 7, radical: "戈", meaning: "第一人称", exampleWords: ["我们", "我的", "自我"], originDescription: "像手持兵器的样子", stemConnection: STEMConnection(scienceObservation: "自我认知发展", technologyInteraction: "自我介绍录音功能", engineeringStructure: "独体复杂结构", mathematicsPattern: "空间布局分析")),
            
            HanZi(id: 6, character: "他", pinyin: "tā", grade: 1, semester: 1, category: .family, strokeCount: 5, radical: "亻", meaning: "第三人称", exampleWords: ["他们", "他人", "其他"], originDescription: "亻旁加也声", stemConnection: STEMConnection(scienceObservation: "他人与自我的区别", technologyInteraction: "角色扮演游戏", engineeringStructure: "左右结构", mathematicsPattern: "分类与集合")),
            
            // 识字 2-金木水火土
            HanZi(id: 7, character: "金", pinyin: "jīn", grade: 1, semester: 1, category: .objects, strokeCount: 8, radical: "金", meaning: "金属", exampleWords: ["金色", "金子", "五金"], originDescription: "像金属矿石的形状", stemConnection: STEMConnection(scienceObservation: "认识金属特性", technologyInteraction: "金属光泽模拟", engineeringStructure: "上下结构", mathematicsPattern: "对称分布")),
            
            HanZi(id: 8, character: "木", pinyin: "mù", grade: 1, semester: 1, category: .plants, strokeCount: 4, radical: "木", meaning: "树木", exampleWords: ["木头", "树木", "木马"], originDescription: "像有根干枝的树", stemConnection: STEMConnection(scienceObservation: "植物结构与生长", technologyInteraction: "树木生长动画", engineeringStructure: "独体字，十字交叉", mathematicsPattern: "辐射对称")),
            
            HanZi(id: 9, character: "水", pinyin: "shuǐ", grade: 1, semester: 1, category: .nature, strokeCount: 4, radical: "水", meaning: "液体", exampleWords: ["水果", "河水", "喝水"], originDescription: "像流动的水波纹", stemConnection: STEMConnection(scienceObservation: "水的三态变化", technologyInteraction: "模拟水流轨迹", engineeringStructure: "中间主笔 + 两侧", mathematicsPattern: "左右对称")),
            
            HanZi(id: 10, character: "火", pinyin: "huǒ", grade: 1, semester: 1, category: .nature, strokeCount: 4, radical: "火", meaning: "燃烧", exampleWords: ["火车", "大火", "火红"], originDescription: "像火焰向上窜", stemConnection: STEMConnection(scienceObservation: "火焰形状和燃烧", technologyInteraction: "火焰跳动动画", engineeringStructure: "下宽上窄三角形", mathematicsPattern: "点对称")),
            
            HanZi(id: 11, character: "土", pinyin: "tǔ", grade: 1, semester: 1, category: .nature, strokeCount: 3, radical: "土", meaning: "泥土", exampleWords: ["土地", "泥土", "国土"], originDescription: "像地面突起的土堆", stemConnection: STEMConnection(scienceObservation: "土壤成分", technologyInteraction: "虚拟种植", engineeringStructure: "独体字", mathematicsPattern: "叠加序列")),
            
            // 识字 3-一二三四五
            HanZi(id: 12, character: "一", pinyin: "yī", grade: 1, semester: 1, category: .numbers, strokeCount: 1, radical: "一", meaning: "数字 1", exampleWords: ["一个", "第一", "一起"], originDescription: "一根横杠表示一", stemConnection: STEMConnection(scienceObservation: "基本数量概念", technologyInteraction: "滑动画横线", engineeringStructure: "水平结构", mathematicsPattern: "计数单位")),
            
            HanZi(id: 13, character: "二", pinyin: "èr", grade: 1, semester: 1, category: .numbers, strokeCount: 2, radical: "一", meaning: "数字 2", exampleWords: ["两个", "第二", "二人"], originDescription: "两根横杠表示二", stemConnection: STEMConnection(scienceObservation: "比较长短位置", technologyInteraction: "拖拽横线对齐", engineeringStructure: "平行线", mathematicsPattern: "等距排列")),
            
            HanZi(id: 14, character: "三", pinyin: "sān", grade: 1, semester: 1, category: .numbers, strokeCount: 3, radical: "一", meaning: "数字 3", exampleWords: ["三个", "第三", "三天"], originDescription: "三根横杠表示三", stemConnection: STEMConnection(scienceObservation: "递增序列", technologyInteraction: "添加横线", engineeringStructure: "多层平行", mathematicsPattern: "等差数列")),
            
            HanZi(id: 15, character: "四", pinyin: "sì", grade: 1, semester: 1, category: .numbers, strokeCount: 5, radical: "囗", meaning: "数字 4", exampleWords: ["四个", "第四", "四季"], originDescription: "像四方围起来", stemConnection: STEMConnection(scienceObservation: "四边形特征", technologyInteraction: "绘制方形", engineeringStructure: "全包围", mathematicsPattern: "四边形几何")),
            
            HanZi(id: 16, character: "五", pinyin: "wǔ", grade: 1, semester: 1, category: .numbers, strokeCount: 4, radical: "二", meaning: "数字 5", exampleWords: ["五个", "第五", "五彩"], originDescription: "像交错的五指", stemConnection: STEMConnection(scienceObservation: "手指数量", technologyInteraction: "手指计数", engineeringStructure: "横竖交错", mathematicsPattern: "中心对称")),
            
            HanZi(id: 17, character: "六", pinyin: "liù", grade: 1, semester: 1, category: .numbers, strokeCount: 4, radical: "八", meaning: "数字 6", exampleWords: ["六个", "第六", "六十"], originDescription: "像房屋俯视", stemConnection: STEMConnection(scienceObservation: "六边形结构", technologyInteraction: "蜂巢展示", engineeringStructure: "上下结构", mathematicsPattern: "六边形密铺")),
            
            HanZi(id: 18, character: "七", pinyin: "qī", grade: 1, semester: 1, category: .numbers, strokeCount: 2, radical: "一", meaning: "数字 7", exampleWords: ["七个", "第七", "七十"], originDescription: "像切割形状", stemConnection: STEMConnection(scienceObservation: "一周七天", technologyInteraction: "日历游戏", engineeringStructure: "横折钩", mathematicsPattern: "质数")),
            
            HanZi(id: 19, character: "八", pinyin: "bā", grade: 1, semester: 1, category: .numbers, strokeCount: 2, radical: "八", meaning: "数字 8", exampleWords: ["八个", "第八", "八十"], originDescription: "像分开两半", stemConnection: STEMConnection(scienceObservation: "对称分割", technologyInteraction: "镜像绘图", engineeringStructure: "撇捺分开", mathematicsPattern: "轴对称")),
            
            HanZi(id: 20, character: "九", pinyin: "jiǔ", grade: 1, semester: 1, category: .numbers, strokeCount: 2, radical: "丿", meaning: "数字 9", exampleWords: ["九个", "第九", "九十"], originDescription: "像弯曲手臂", stemConnection: STEMConnection(scienceObservation: "最大个位数", technologyInteraction: "数字变换", engineeringStructure: "撇加弯钩", mathematicsPattern: "平方数")),
            
            HanZi(id: 21, character: "十", pinyin: "shí", grade: 1, semester: 1, category: .numbers, strokeCount: 2, radical: "十", meaning: "数字 10", exampleWords: ["十个", "十分", "十字"], originDescription: "横竖交叉表完整", stemConnection: STEMConnection(scienceObservation: "十进制系统", technologyInteraction: "十字坐标", engineeringStructure: "垂直交叉", mathematicsPattern: "直角坐标"))
