
class ReastaurantModel {
    List<Restaurant> restaurant;

    ReastaurantModel({
        required this.restaurant,
    });

    factory ReastaurantModel.fromJson(Map<String, dynamic> json) => ReastaurantModel(
        restaurant: List<Restaurant>.from(json["restaurant"].map((x) => Restaurant.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "restaurant": List<dynamic>.from(restaurant.map((x) => x.toJson())),
    };
}

class Restaurant {
    String name;
    String price;
    String location;
    String image;
    String time;
    List<String> foods;

    Restaurant({
        required this.name,
        required this.price,
        required this.location,
        required this.image,
        required this.time,
        required this.foods,
    });

    factory Restaurant.fromJson(Map<String, dynamic> json) => Restaurant(
        name: json["name"]??"",
        price: json["price"] ?? "",
        location: json["location"] ?? "",
        image: json["image"] ?? "",
        time: json["time"]?? "",
        foods: List<String>.from(json["foods"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "price": price,
        "location": location,
        "image": image,
        "time": time,
        "foods": List<dynamic>.from(foods.map((x) => x)),
    };
}
