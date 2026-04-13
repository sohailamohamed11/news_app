class CategoryDM {
  final String nameEN;
  final String nameAR;
  final String lightImagePath;
  final String darkImagePath;
  final String id;
  final bool isRTL;

  CategoryDM(
    this.nameEN,
    this.nameAR,
    this.lightImagePath,
    this.darkImagePath,
    this.id,
    this.isRTL,
  );
}

List<CategoryDM> categories = [
  CategoryDM(
    "General",
    "عام",
    "assets/images/general.png",
    "assets/images/general_dark.png",
    "general",
    false,
  ),
  CategoryDM(
    "Health",
    "صحة",
    "assets/images/helth.png",
    "assets/images/helth_dark.png",
    "health",
    true,
  ),
  CategoryDM(
    "Sports",
    "رياضة",
    "assets/images/sport.png",
    "assets/images/sport_dark.png",
    "sports",
    false,
  ),
  CategoryDM(
    "Technology",
    "تكنولوجيا",
    "assets/images/technology.png",
    "assets/images/technology_dark.png",
    "technology",
    true,
  ),
  CategoryDM(
    "Entertainment",
    "ترفيه",
    "assets/images/entertainment.png",
    "assets/images/entertainment_dark.png",
    "entertainment",
    false,
  ),

  CategoryDM(
    "Business",
    "أعمال",
    "assets/images/busniess.png",
    "assets/images/busniess_dark.png",
    "business",
    true,
  ),

  CategoryDM(
    "Science",
    "علوم",
    "assets/images/science.png",
    "assets/images/science_dark.png",
    "science",
    false,
  ),
];
