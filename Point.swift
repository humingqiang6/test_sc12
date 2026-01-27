struct Point {
    var x: Double
    var y: Double
    
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    func distance(to other: Point) -> Double {
        let dx = x - other.x
        let dy = y - other.y
        return sqrt(dx * dx + dy * dy)
    }
}

// Пример использования
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point(x: 6.0, y: 8.0)

print("Точка 1: (\(point1.x), \(point1.y))")
print("Точка 2: (\(point2.x), \(point2.y))")
print("Расстояние между точками: \(point1.distance(to: point2))")
