
abstract class OnboardState {}


class OnboardSuccessState extends OnboardState {
  static List<Map> source = [
    {
      "title": "All your favorites",
      "description":
          "Get all your loved foods in one once place,you just place the orer we do the rest",
      "picture":
          "https://changeupinc.com/wp-content/uploads/2024/03/Website-Header-1-1.png",
    },
    {
      "title": "All your favorites",
      "description":
          "Get all your loved foods in one once place,you just place the orer we do the rest",
      "picture":
          "https://eu-images.contentstack.com/v3/assets/bltea7aee2fca050a19/blt83de2fed0e79e483/6724d28a0469111439e04590/KFC_20original_20prototype.png?width=1280&auto=webp&quality=80&format=jpg&disable=upscale",
    },
    {
      "title": "Order from choosen chef",
      "description":
          "Get all your loved foods in one once place,you just place the orer we do the rest",
      "picture":
          "https://media.istockphoto.com/id/1232085636/photo/dominos-pizza-restaurant-amid-social-distancing-rules-dominos-is-offering-pick-up-and.jpg?s=612x612&w=0&k=20&c=QEEgANy4nJWEK4WkUuCRQC7XH9Yk_IAYnfEqeZ56COc=",
    },
    {
      "title": "Free delivery offers",
      "description":
          "Get all your loved foods in one once place,you just place the orer we do the rest",
      "picture":
          "https://media.bizj.us/view/img/12147443/exterior-papa-johns-restaurant-design*1200xx1920-1080-0-0.png",
    },
  ];
  int currentindex = 0;

  OnboardSuccessState({this.currentindex = 0});
}
