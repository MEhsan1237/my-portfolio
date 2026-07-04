import '../models/review_model.dart';

class ReviewsViewModel {
  final List<ReviewModel> reviews = [
    ReviewModel(
      name: "David Wilson",
      role: "Founder & CEO",
      review:
          "Ehsan exceeded our expectations by delivering a high-performance application with exceptional quality and precision. His technical expertise, problem-solving skills, and dedication ensured a smooth and successful project from start to finish.",
      image: "assets/images/david.wilson.png",
      rating: 5.0,
    ),
    ReviewModel(
      name: "Olivia Martin",
      role: "Creative Director",
      review:
          "Ehsan transformed our vision into a polished, user-friendly product with remarkable attention to detail. His creativity, communication, and commitment to quality made the entire development process smooth and enjoyable.",

      image: "assets/images/olivia.martin.png",
      rating: 5.0,
    ),
    ReviewModel(
      name: "Ryan Thompson",
      role: "IT Director",
      review:
          "Ehsan demonstrated exceptional technical expertise and professionalism throughout the project. He delivered a scalable, high-quality solution on time, exceeding our expectations with outstanding performance and reliability.",
      image: "assets/images/ryan.thompson.png",
      rating: 5.0,
    ),
    ReviewModel(
      name: "Sophia Brown",
      role: "Product Manager",
      review:
          "Ehsan has a unique ability to bridge the gap between design and development. The animations and transitions he implemented in our app are incredibly smooth and visually stunning.",
      image: "assets/images/sophia.brown.png",
      rating: 4.9,
    ),
  ];
}
