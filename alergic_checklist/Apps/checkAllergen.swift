//
//  checkAllergen.swift
//  alergic_checklist
//
//  Created by Narat Tassawil on 8/6/2569 BE.
//

let list: [String] = [
    "ดีเอ็มดีเอ็ม ไฮแดนโทอิน",
    "โทลูอีน-2,5-ไดอะมีน ซัลเฟต",
    "Clove Oil"
]

let allergens: [String] = [
    "Toluene-2,5-diamine sulfate",
    "โทลูอีน-2,5-ไดอะมีน ซัลเฟต",
    "Butyl Methoxydibenzoylmethane (BMDM)",
    "บิวทิล เมทอกซีไดเบนโซอิลมีเทน",
    "Avobenzone",
    "อะโวเบนโซน",
    "Parsol 1789",
    "พาร์ซอล 1789",
    "Octyl Methoxycinnamate (Octinoxate)",
    "ออกทิล เมทอกซีซินนาเมต (ออกทิโนเซต)",
    "Imidazolidinyl urea",
    "อิมิดาโซลิดินิล ยูเรีย",
    "Thyme oil",
    "น้ำมันไธม์",
    "DMDM hydantoin",
    "ดีเอ็มดีเอ็ม ไฮแดนโทอิน",
    "Natural fragrance mix 4",
    "น้ำหอมจากธรรมชาติ (สูตรผสม 4)",
    "Tea Tree Oil",
    "น้ำมันทีทรี",
    "Clary Sage Oil",
    "น้ำมันคลารีเสจ",
    "Geranium Oil",
    "น้ำมันเจอราเนียม",
    "Clove Oil",
    "น้ำมันกานพลู"
]

func checkAllergen(_ list: [String], _ allergens: [String]) -> [String] {
    let lowerAllergens = allergens.map { $0.lowercased() }
    return list.filter { lowerAllergens.contains($0.lowercased()) }
}
