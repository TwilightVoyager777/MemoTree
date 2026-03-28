//
//  CoreML.swift
//  MemoTree
//
//  Created by 橡皮擦 on 2025/6/30.
//

import Foundation
import CoreML

// 定义景点类型枚举
enum AttractionType: String, CaseIterable, Codable {
    case naturalScenery = "自然风光"
    case historicalRelic = "历史古迹"
    case modernLandmark = "现代地标"
    case culturalSite = "文化场所"
    case amusementPark = "游乐园"
}

// 定义景点结构体
struct Attraction: Codable {
    let name: String
    let type: AttractionType
    let location: String
    let rating: Double
    let visitDuration: Double // 小时
    let description: String
}

// 用户偏好模型 - 用于Core ML预测
struct UserPreference: Codable {
    let nature: Double      // 自然风光偏好度 (0.0-1.0)
    let history: Double     // 历史古迹偏好度
    let modern: Double      // 现代地标偏好度
    let culture: Double     // 文化场所偏好度
    let amusement: Double   // 游乐园偏好度
    let maxDuration: Double // 最大游玩时长(小时)
}

// 推荐结果
struct RecommendationResult: Codable {
    let attractions: [Attraction]
    let route: [String]
    let totalDuration: Double
}

// 推荐引擎 - 集成Core ML模型
class RecommendationEngine {
    private let model: MLModel
    
    init() throws {
        // 加载预训练的Core ML模型
        let modelURL = try MLModel.compileModel(at: Bundle.main.url(forResource: "AttractionRecommender", withExtension: "mlmodel")!)
        model = try MLModel(contentsOf: modelURL)
    }
    
    // 根据用户偏好推荐景点
    func recommendAttractions(preference: UserPreference, attractions: [Attraction]) throws -> RecommendationResult {
        // 准备输入特征字典
        let featureDictionary = [
            "nature": MLFeatureValue(double: preference.nature),
            "history": MLFeatureValue(double: preference.history),
            "modern": MLFeatureValue(double: preference.modern),
            "culture": MLFeatureValue(double: preference.culture),
            "amusement": MLFeatureValue(double: preference.amusement),
            "maxDuration": MLFeatureValue(double: preference.maxDuration)
        ]
        
        // 使用MLDictionaryFeatureProvider创建特征提供者
        let features = try MLDictionaryFeatureProvider(dictionary: featureDictionary)
        
        // 运行模型预测
        let prediction = try model.prediction(from: features)
        
        // 解析预测结果
        guard let recommendedIdsFeature = prediction.featureValue(for: "recommendedAttractions"),
              let recommendedIds = recommendedIdsFeature.multiArrayValue else {
            throw NSError(domain: "RecommendationError", code: 1, userInfo: [NSLocalizedDescriptionKey: "无法获取推荐结果"])
        }
        
        // 正确遍历MLMultiArray获取推荐景点
        var recommendedAttractions: [Attraction] = []
        for i in 0..<recommendedIds.count {

        }
        
        // 确保至少有一个推荐景点
        guard !recommendedAttractions.isEmpty else {
            throw NSError(domain: "RecommendationError", code: 2, userInfo: [NSLocalizedDescriptionKey: "未找到符合条件的景点"])
        }
        
        // 生成路线
        let route = generateRoute(for: recommendedAttractions)
        
        // 计算总时长
        let totalDuration = recommendedAttractions.reduce(0) { $0 + $1.visitDuration }
        
        return RecommendationResult(
            attractions: recommendedAttractions,
            route: route,
            totalDuration: totalDuration
        )
    }
    
    // 生成优化路线
    private func generateRoute(for attractions: [Attraction]) -> [String] {
        // 这里简化为按推荐顺序排列景点位置
        return attractions.map { $0.location }
    }
}

// 使用示例
func runRecommendationExample() {
    // 模拟景点数据集
    let sampleAttractions: [Attraction] = [
        Attraction(name: "黄山", type:.naturalScenery, location: "安徽黄山", rating: 4.8, visitDuration: 8.0, description: "世界文化与自然双重遗产，以奇松、怪石、云海、温泉著称"),
        Attraction(name: "故宫博物院", type:.historicalRelic, location: "北京", rating: 4.9, visitDuration: 5.0, description: "中国明清两代的皇家宫殿，世界文化遗产"),
        Attraction(name: "上海中心大厦", type:.modernLandmark, location: "上海", rating: 4.7, visitDuration: 3.0, description: "中国最高的建筑，拥有世界上最快的电梯"),
        Attraction(name: "西安兵马俑", type:.historicalRelic, location: "陕西西安", rating: 4.9, visitDuration: 4.5, description: "世界第八大奇迹，秦始皇陵的陪葬坑"),
        Attraction(name: "张家界国家森林公园", type:.naturalScenery, location: "湖南张家界", rating: 4.8, visitDuration: 6.0, description: "世界自然遗产，电影《阿凡达》的取景地"),
        Attraction(name: "鸟巢(国家体育场)", type:.modernLandmark, location: "北京", rating: 4.6, visitDuration: 2.5, description: "2008年北京奥运会的主体育场"),
        Attraction(name: "苏州园林", type:.culturalSite, location: "江苏苏州", rating: 4.8, visitDuration: 4.0, description: "世界文化遗产，体现中国传统园林艺术"),
        Attraction(name: "迪士尼乐园", type:.amusementPark, location: "上海", rating: 4.7, visitDuration: 8.0, description: "中国内地首座迪士尼主题乐园")
    ]
    
    // 模拟用户偏好
    let userPreference = UserPreference(
        nature: 0.8,
        history: 0.6,
        modern: 0.4,
        culture: 0.5,
        amusement: 0.2,
        maxDuration: 15.0
    )
    
    do {
        // 创建推荐引擎
        let engine = try RecommendationEngine()
        
        // 获取推荐结果
        let result = try engine.recommendAttractions(preference: userPreference, attractions: sampleAttractions)
        
        // 输出推荐结果
        print("推荐景点:")
        for (index, attraction) in result.attractions.enumerated() {
            print("\(index+1). \(attraction.name) (\(attraction.type.rawValue), 评分: \(attraction.rating))")
        }
        
        print("\n推荐路线:")
        for (index, location) in result.route.enumerated() {
            print("\(index+1). \(location)")
        }
        
        print("\n预计总游玩时间: \(result.totalDuration) 小时")
        
    } catch {
        print("推荐过程出错: \(error.localizedDescription)")
    }
}

// 运行示例
