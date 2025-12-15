
class Firstimage {
    String title;
    String description;
    String picture;

    Firstimage({
        required this.title,
        required this.description,
        required this.picture,
    });

    factory Firstimage.fromJson(Map<String, dynamic> json) => Firstimage(
        title: json["title"] ?? "",
        description: json["description"] ?? "",
        picture: json["picture"]?? "" ,
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "description": description,
        "picture": picture,
    };
}
