//
//  HanZiData.swift
//  HanZiWonderLab
//
//  包含小学一年级、二年级常用汉字数据
//  设计理念：STEM + 语文启蒙
//

import Foundation

struct HanZi: Identifiable, Codable {
    let id: Int
    let character: String
    let pinyin: String
    let grade: Int // 1 or 2
    let category: Category
    let strokeCount: Int
    let radical: String
    let meaning: String
    let exampleWords: [String]
    let originDescription: String // 象形/指事/会意等起源描述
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
    }
    
    struct STEMConnection: Codable {
        let scienceObservation: String // 科学观察点
        let technologyInteraction: String // 技术互动方式
        let engineeringStructure: String // 工程结构分析
        let mathematicsPattern: String // 数学规律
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
            // 一年级上册 - 自然类
            HanZi(id: 1, character: "日", pinyin: "rì", grade: 1, category: .nature, strokeCount: 4, radical: "日", meaning: "太阳", exampleWords: ["日出", "日落", "日光"], originDescription: "像太阳的形状，中间一点表示太阳的光芒", stemConnection: STEMConnection(scienceObservation: "观察太阳的圆形和光芒", technologyInteraction: "用手指画圆形和放射线", engineeringStructure: "外框+内部横画的稳定结构", mathematicsPattern: "对称图形，四笔画顺序")),
            
            HanZi(id: 2, character: "月", pinyin: "yuè", grade: 1, category: .nature, strokeCount: 4, radical: "月", meaning: "月亮", exampleWords: ["月亮", "月光", "月牙"], originDescription: "像弯弯的月亮形状", stemConnection: STEMConnection(scienceObservation: "观察月亮的阴晴圆缺", technologyInteraction: "绘制月牙形状", engineeringStructure: "弧形结构的平衡", mathematicsPattern: "曲线与直线的组合")),
            
            HanZi(id: 3, character: "水", pinyin: "shuǐ", grade: 1, category: .nature, strokeCount: 4, radical: "水", meaning: "液体", exampleWords: ["水果", "河水", "喝水"], originDescription: "像流动的水波纹", stemConnection: STEMConnection(scienceObservation: "观察水的流动形态", technologyInteraction: "模拟水流轨迹绘制", engineeringStructure: "中间主笔+两侧支撑", mathematicsPattern: "左右对称分布")),
            
            HanZi(id: 4, character: "火", pinyin: "huǒ", grade: 1, category: .nature, strokeCount: 4, radical: "火", meaning: "燃烧", exampleWords: ["火车", "大火", "火红"], originDescription: "像火焰向上窜的样子", stemConnection: STEMConnection(scienceObservation: "观察火焰的形状和颜色", technologyInteraction: "绘制火焰跳动动画", engineeringStructure: "下宽上窄的稳定三角形", mathematicsPattern: "点对称分布")),
            
            HanZi(id: 5, character: "山", pinyin: "shān", grade: 1, category: .nature, strokeCount: 3, radical: "山", meaning: "山峰", exampleWords: ["高山", "山顶", "大山"], originDescription: "像三座山峰并排", stemConnection: STEMConnection(scienceObservation: "观察山脉的起伏", technologyInteraction: "3D山峰旋转观察", engineeringStructure: "中间高两边低的稳定结构", mathematicsPattern: "高低序列排列")),
            
            // 一年级上册 - 数字类
            HanZi(id: 6, character: "一", pinyin: "yī", grade: 1, category: .numbers, strokeCount: 1, radical: "一", meaning: "数字1", exampleWords: ["一个", "第一", "一起"], originDescription: "一根横杠表示数量一", stemConnection: STEMConnection(scienceObservation: "认识基本数量", technologyInteraction: "滑动创建不同长度的横线", engineeringStructure: "最简单的水平结构", mathematicsPattern: "基础计数单位")),
            
            HanZi(id: 7, character: "二", pinyin: "èr", grade: 1, category: .numbers, strokeCount: 2, radical: "一", meaning: "数字2", exampleWords: ["两个", "第二", "二人"], originDescription: "两根横杠表示数量二", stemConnection: STEMConnection(scienceObservation: "比较长短和位置", technologyInteraction: "拖拽两条横线对齐", engineeringStructure: "平行线结构", mathematicsPattern: "等距平行排列")),
            
            HanZi(id: 8, character: "三", pinyin: "sān", grade: 1, category: .numbers, strokeCount: 3, radical: "一", meaning: "数字3", exampleWords: ["三个", "第三", "三天"], originDescription: "三根横杠表示数量三", stemConnection: STEMConnection(scienceObservation: "理解递增序列", technologyInteraction: "按顺序添加横线", engineeringStructure: "多层平行结构", mathematicsPattern: "等差数列概念")),
            
            HanZi(id: 9, character: "十", pinyin: "shí", grade: 1, category: .numbers, strokeCount: 2, radical: "十", meaning: "数字10", exampleWords: ["十个", "十分", "十字"], originDescription: "横竖交叉表示完整", stemConnection: STEMConnection(scienceObservation: "认识坐标系雏形", technologyInteraction: "绘制十字交叉", engineeringStructure: "垂直交叉的稳定结构", mathematicsPattern: "直角坐标系统")),
            
            // 一年级上册 - 家庭类
            HanZi(id: 10, character: "人", pinyin: "rén", grade: 1, category: .family, strokeCount: 2, radical: "人", meaning: "人类", exampleWords: ["人口", "大人", "好人"], originDescription: "像侧面站立的人形", stemConnection: STEMConnection(scienceObservation: "观察人体结构", technologyInteraction: "拼搭人形积木", engineeringStructure: "三角支撑的稳定结构", mathematicsPattern: "对称与平衡")),
            
            HanZi(id: 11, character: "口", pinyin: "kǒu", grade: 1, category: .family, strokeCount: 3, radical: "口", meaning: "嘴巴", exampleWords: ["人口", "口水", "入口"], originDescription: "像张开的嘴巴", stemConnection: STEMConnection(scienceObservation: "观察口腔功能", technologyInteraction: "动画演示发音口型", engineeringStructure: "封闭方形结构", mathematicsPattern: "四边形几何")),
            
            HanZi(id: 12, character: "大", pinyin: "dà", grade: 1, category: .family, strokeCount: 3, radical: "大", meaning: "大小的大", exampleWords: ["大小", "大家", "大雨"], originDescription: "像张开双臂的人", stemConnection: STEMConnection(scienceObservation: "比较大小的概念", technologyInteraction: "缩放对比动画", engineeringStructure: "中心辐射结构", mathematicsPattern: "比例与尺度")),
            
            HanZi(id: 13, character: "小", pinyin: "xiǎo", grade: 1, category: .family, strokeCount: 3, radical: "小", meaning: "大小的小", exampleWords: ["大小", "小心", "小鸟"], originDescription: "像细小的物体", stemConnection: STEMConnection(scienceObservation: "微观世界探索", technologyInteraction: "放大镜效果", engineeringStructure: "紧凑聚集结构", mathematicsPattern: "相对尺寸概念")),
            
            // 一年级下册 - 动物类
            HanZi(id: 14, character: "鸟", pinyin: "niǎo", grade: 1, category: .animals, strokeCount: 5, radical: "鸟", meaning: "鸟类", exampleWords: ["小鸟", "鸟儿", "飞鸟"], originDescription: "像有头、翅膀和尾巴的鸟", stemConnection: STEMConnection(scienceObservation: "观察鸟类特征", technologyInteraction: "AR展示各种鸟类", engineeringStructure: "头部+身体+尾部的分段结构", mathematicsPattern: "身体比例分析")),
            
            HanZi(id: 15, character: "鱼", pinyin: "yú", grade: 1, category: .animals, strokeCount: 8, radical: "鱼", meaning: "鱼类", exampleWords: ["小鱼", "鱼儿", "金鱼"], originDescription: "像有头、身、尾的鱼", stemConnection: STEMConnection(scienceObservation: "观察水生生物", technologyInteraction: "虚拟鱼缸互动", engineeringStructure: "流线型身体设计", mathematicsPattern: "对称鳞片排列")),
            
            HanZi(id: 16, character: "虫", pinyin: "chóng", grade: 1, category: .animals, strokeCount: 6, radical: "虫", meaning: "昆虫", exampleWords: ["虫子", "小虫", "飞虫"], originDescription: "像弯曲爬行的虫子", stemConnection: STEMConnection(scienceObservation: "观察昆虫形态", technologyInteraction: "显微镜下的昆虫", engineeringStructure: "分节身体结构", mathematicsPattern: "重复单元模式")),
            
            // 一年级下册 - 动作类
            HanZi(id: 17, character: "走", pinyin: "zǒu", grade: 1, category: .actions, strokeCount: 7, radical: "走", meaning: "行走", exampleWords: ["走路", "走开", "走来"], originDescription: "像摆动双臂走路的人", stemConnection: STEMConnection(scienceObservation: "运动力学原理", technologyInteraction: "动作捕捉演示", engineeringStructure: "动态平衡结构", mathematicsPattern: "节奏与步频")),
            
            HanZi(id: 18, character: "跑", pinyin: "pǎo", grade: 1, category: .actions, strokeCount: 12, radical: "足", meaning: "奔跑", exampleWords: ["跑步", "跑车", "逃跑"], originDescription: "用脚快速移动", stemConnection: STEMConnection(scienceObservation: "速度与加速度", technologyInteraction: "速度测量游戏", engineeringStructure: "足字旁+包的组合", mathematicsPattern: "时间距离关系")),
            
            HanZi(id: 19, character: "跳", pinyin: "tiào", grade: 1, category: .actions, strokeCount: 13, radical: "足", meaning: "跳跃", exampleWords: ["跳绳", "跳水", "心跳"], originDescription: "双脚离地向上", stemConnection: STEMConnection(scienceObservation: "重力与弹力", technologyInteraction: "弹跳物理模拟", engineeringStructure: "蓄力释放机制", mathematicsPattern: "抛物线轨迹")),
            
            HanZi(id: 20, character: "看", pinyin: "kàn", grade: 1, category: .actions, strokeCount: 9, radical: "目", meaning: "观看", exampleWords: ["看见", "看书", "好看"], originDescription: "手遮眼睛远望", stemConnection: STEMConnection(scienceObservation: "光的传播与视觉", technologyInteraction: "望远镜模拟", engineeringStructure: "手+目的组合结构", mathematicsPattern: "视角与范围"))
        ]
    }
    
    var grade2Characters: [HanZi] {
        return [
            // 二年级上册 - 自然现象
            HanZi(id: 21, character: "云", pinyin: "yún", grade: 2, category: .nature, strokeCount: 4, radical: "二", meaning: "云朵", exampleWords: ["白云", "云彩", "乌云"], originDescription: "像飘浮的云朵形状", stemConnection: STEMConnection(scienceObservation: "观察云的形态变化", technologyInteraction: "云朵变形动画", engineeringStructure: "层次叠加结构", mathematicsPattern: "不规则几何图形")),
            
            HanZi(id: 22, character: "雨", pinyin: "yǔ", grade: 2, category: .nature, strokeCount: 8, radical: "雨", meaning: "雨水", exampleWords: ["下雨", "雨伞", "大雨"], originDescription: "像天空落下的雨滴", stemConnection: STEMConnection(scienceObservation: "水循环过程", technologyInteraction: "雨滴下落模拟", engineeringStructure: "顶部覆盖+下垂线条", mathematicsPattern: "均匀分布模式")),
            
            HanZi(id: 23, character: "风", pinyin: "fēng", grade: 2, category: .nature, strokeCount: 4, radical: "风", meaning: "空气流动", exampleWords: ["大风", "风雨", "春风"], originDescription: "像风吹动的样子", stemConnection: STEMConnection(scienceObservation: "气流运动原理", technologyInteraction: "风向风力模拟", engineeringStructure: "内外包围结构", mathematicsPattern: "矢量方向概念")),
            
            HanZi(id: 24, character: "雪", pinyin: "xuě", grade: 2, category: .nature, strokeCount: 11, radical: "雨", meaning: "雪花", exampleWords: ["雪花", "下雪", "白雪"], originDescription: "雨字头加扫帚形", stemConnection: STEMConnection(scienceObservation: "晶体结构观察", technologyInteraction: "雪花生成算法", engineeringStructure: "上下分层结构", mathematicsPattern: "六边形对称图案")),
            
            // 二年级上册 - 植物类
            HanZi(id: 25, character: "花", pinyin: "huā", grade: 2, category: .nature, strokeCount: 7, radical: "艹", meaning: "花朵", exampleWords: ["花朵", "红花", "花园"], originDescription: "草字头加化声", stemConnection: STEMConnection(scienceObservation: "植物生长周期", technologyInteraction: "花开过程延时摄影", engineeringStructure: "草字头+化的组合", mathematicsPattern: "花瓣斐波那契数列")),
            
            HanZi(id: 26, character: "草", pinyin: "cǎo", grade: 2, category: .nature, strokeCount: 9, radical: "艹", meaning: "草本植物", exampleWords: ["小草", "草地", "青草"], originDescription: "草字头加早声", stemConnection: STEMConnection(scienceObservation: "光合作用原理", technologyInteraction: "植物生长模拟", engineeringStructure: "上下结构平衡", mathematicsPattern: "密集排列模式")),
            
            HanZi(id: 27, character: "树", pinyin: "shù", grade: 2, category: .nature, strokeCount: 9, radical: "木", meaning: "树木", exampleWords: ["大树", "树叶", "树林"], originDescription: "木字旁加对声", stemConnection: STEMConnection(scienceObservation: "树木年轮与生态", technologyInteraction: "3D树模型拆解", engineeringStructure: "左右结构组合", mathematicsPattern: "分形几何分支")),
            
            HanZi(id: 28, character: "林", pinyin: "lín", grade: 2, category: .nature, strokeCount: 8, radical: "木", meaning: "树林", exampleWords: ["森林", "林木", "竹林"], originDescription: "两棵树并排", stemConnection: STEMConnection(scienceObservation: "生态系统概念", technologyInteraction: "森林场景构建", engineeringStructure: "重复单元组合", mathematicsPattern: "倍数关系理解")),
            
            // 二年级下册 - 方位类
            HanZi(id: 29, character: "东", pinyin: "dōng", grade: 2, category: .directions, strokeCount: 5, radical: "一", meaning: "东方", exampleWords: ["东方", "东西", "东风"], originDescription: "日在木中，太阳升起的方向", stemConnection: STEMConnection(scienceObservation: "地球自转与日出", technologyInteraction: "指南针互动", engineeringStructure: "独体字结构", mathematicsPattern: "坐标系方向")),
            
            HanZi(id: 30, character: "南", pinyin: "nán", grade: 2, category: .directions, strokeCount: 9, radical: "十", meaning: "南方", exampleWords: ["南方", "南北", "南风"], originDescription: "像草木茂盛向阳处", stemConnection: STEMConnection(scienceObservation: "日照与气候", technologyInteraction: "地图定位游戏", engineeringStructure: "上下结构", mathematicsPattern: "方位角概念")),
            
            HanZi(id: 31, character: "西", pinyin: "xī", grade: 2, category: .directions, strokeCount: 6, radical: "西", meaning: "西方", exampleWords: ["西方", "东西", "西瓜"], originDescription: "像鸟巢形状，太阳落下", stemConnection: STEMConnection(scienceObservation: "日落现象", technologyInteraction: "日落时间计算", engineeringStructure: "包围结构", mathematicsPattern: "对称轴分析")),
            
            HanZi(id: 32, character: "北", pinyin: "běi", grade: 2, category: .directions, strokeCount: 5, radical: "匕", meaning: "北方", exampleWords: ["北方", "北京", "北风"], originDescription: "两人背对背", stemConnection: STEMConnection(scienceObservation: "北极星导航", technologyInteraction: "星空识别AR", engineeringStructure: "左右相背结构", mathematicsPattern: "镜像对称")),
            
            // 二年级下册 - 情感类
            HanZi(id: 33, character: "喜", pinyin: "xǐ", grade: 2, category: .emotions, strokeCount: 12, radical: "口", meaning: "高兴", exampleWords: ["喜欢", "喜悦", "惊喜"], originDescription: "像鼓乐庆祝的样子", stemConnection: STEMConnection(scienceObservation: "情绪与表情", technologyInteraction: "表情识别AI", engineeringStructure: "上中下三层结构", mathematicsPattern: "层次递进")),
            
            HanZi(id: 34, character: "欢", pinyin: "huān", grade: 2, category: .emotions, strokeCount: 6, radical: "欠", meaning: "快乐", exampleWords: ["欢乐", "欢迎", "欢快"], originDescription: "雚声加欠旁", stemConnection: STEMConnection(scienceObservation: "快乐的生理反应", technologyInteraction: "笑声波形分析", engineeringStructure: "左右结构", mathematicsPattern: "比例协调")),
            
            HanZi(id: 35, character: "爱", pinyin: "ài", grade: 2, category: .emotions, strokeCount: 10, radical: "爫", meaning: "喜爱", exampleWords: ["爱心", "爱护", "亲爱"], originDescription: "像用心呵护的样子", stemConnection: STEMConnection(scienceObservation: "情感的社会功能", technologyInteraction: "心电感应游戏", engineeringStructure: "上中下复杂结构", mathematicsPattern: "包容集合概念")),
            
            // 二年级下册 - 物品类
            HanZi(id: 36, character: "书", pinyin: "shū", grade: 2, category: .objects, strokeCount: 4, radical: "乙", meaning: "书籍", exampleWords: ["书本", "读书", "书包"], originDescription: "像简册的形状", stemConnection: STEMConnection(scienceObservation: "信息载体演变", technologyInteraction: "电子书翻页", engineeringStructure: "独体简化结构", mathematicsPattern: "层叠序列")),
            
            HanZi(id: 37, character: "包", pinyin: "bāo", grade: 2, category: .objects, strokeCount: 5, radical: "勹", meaning: "包裹", exampleWords: ["书包", "包子", "包裹"], originDescription: "像人弯腰抱物", stemConnection: STEMConnection(scienceObservation: "容器与容量", technologyInteraction: "3D包装展开", engineeringStructure: "半包围结构", mathematicsPattern: "体积空间概念")),
            
            HanZi(id: 38, character: "刀", pinyin: "dāo", grade: 2, category: .objects, strokeCount: 2, radical: "刀", meaning: "刀具", exampleWords: ["小刀", "刀片", "菜刀"], originDescription: "像刀的侧影", stemConnection: STEMConnection(scienceObservation: "简单机械原理", technologyInteraction: "安全切割模拟", engineeringStructure: "刃部与柄部", mathematicsPattern: "角度与锋利度")),
            
            HanZi(id: 39, character: "尺", pinyin: "chǐ", grade: 2, category: .objects, strokeCount: 4, radical: "尸", meaning: "尺子", exampleWords: ["尺子", "直尺", "尺度"], originDescription: "像测量工具", stemConnection: STEMConnection(scienceObservation: "长度测量标准", technologyInteraction: "虚拟测量工具", engineeringStructure: "刻度标记系统", mathematicsPattern: "单位换算")),
            
            HanZi(id: 40, character: "笔", pinyin: "bǐ", grade: 2, category: .objects, strokeCount: 10, radical: "竹", meaning: "毛笔/笔", exampleWords: ["铅笔", "毛笔", "笔画"], originDescription: "竹字头加毛", stemConnection: STEMConnection(scienceObservation: "书写工具发展史", technologyInteraction: "不同笔触模拟", engineeringStructure: "竹字头+毛的组合", mathematicsPattern: "精细动作控制"))
        ]
    }
    
    func charactersByGrade(_ grade: Int) -> [HanZi] {
        switch grade {
        case 1:
            return grade1Characters
        case 2:
            return grade2Characters
        default:
            return allCharacters
        }
    }
    
    func charactersByCategory(_ category: HanZi.Category) -> [HanZi] {
        return allCharacters.filter { $0.category == category }
    }
    
    func searchCharacters(byKeyword keyword: String) -> [HanZi] {
        return allCharacters.filter {
            $0.character.contains(keyword) ||
            $0.pinyin.contains(keyword) ||
            $0.meaning.contains(keyword) ||
            $0.exampleWords.contains { $0.contains(keyword) }
        }
    }
}
