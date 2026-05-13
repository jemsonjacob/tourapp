import 'package:tourapp/model/place_model.dart';

List<PlaceModel> getPlaces() {
  return [
    PlaceModel(
      img: 'assets/places/eiffel.jpg',
      name: "Eiffel Tower",
      loc: 'Paris,France',
      rating: '4.8',
      review: '2450',
      price: 27.5,
      distance: 0,
      category: 'Historical',
      about:
          "The Eiffel Tower is one of the most famous landmarks in the world, located in Paris. It was built for the 1889 World's Fair (Exposition Universelle) to celebrate the 100th anniversary of the French Revolution.",
      activities: ['Photography', 'Sightseeing', 'Dining'],
    ),
    PlaceModel(
      img: 'assets/places/christ.jpg',
      name: "Christ The Redeemer",
      loc: 'Rio,Brazil',
      rating: '4.8',
      review: '3450',
      price: 18.5,
      distance: 5,
      category: 'Historical',
      about:
          "Christ the Redeemer is a massive statue of Jesus Christ located on the top of Mount Corcovado in Rio de Janeiro. It is one of the most famous monuments in the world and a symbol of Brazil.",
      activities: ['Photography', 'Sightseeing', 'Spiritual'],
    ),
    PlaceModel(
      img: 'assets/places/wall.jpg',
      name: "Great Wall of China",
      loc: 'Bejeing,China',
      rating: '4.6',
      review: '2450',
      price: 80.5,
      distance: 80,
      category: 'Historical',
      about:
          "The Great Wall of China is one of the most famous historical structures in the world. It is a massive series of walls and fortifications built across northern China to protect ancient Chinese states and empires from invasions.",
      activities: ['Photography', 'Sightseeing', 'Hiking'],
    ),
    PlaceModel(
      img: 'assets/places/opera.jpg',
      name: "Opera House,Sydney",
      loc: 'Bejeing,China',
      rating: '4.6',
      review: '2450',
      price: 80.5,
      distance: 80,
      category: 'Historical',
      about:
          "The Sydney Opera House is one of the most recognizable buildings in the world and a famous symbol of Sydney. It is known for its unique sail-like architectural design and its location on Sydney Harbour.",
      activities: ['Photography', 'Sightseeing', 'Hiking'],
    ),
    PlaceModel(
      img: 'assets/places/statue.jpg',
      name: "Statue of Liberty",
      loc: 'NewYork ,USA',
      rating: '4.7',
      review: '3150',
      price: 24.5,
      distance: 5,
      category: 'Monumental',
      about:
          "The Statue of Liberty is one of the most famous symbols of freedom and democracy in the world. It stands on Liberty Island in New York City and welcomes visitors arriving by sea.",
      activities: ['Photography', 'Sightseeing', 'Boat Tour'],
    ),
    PlaceModel(
      img: 'assets/places/taj.jpg',
      name: "Taj Mahal",
      loc: 'Delhi,India',
      rating: '4.7',
      review: '2450',
      price: 10.5,
      distance: 5,
      category: 'Monumental',
      about:
          "The Taj Mahal is one of the most beautiful and famous monuments in the world. Located in Agra, it was built by Mughal emperor Shah Jahan in memory of his wife Mumtaz Mahal.",
      activities: ['Photography', 'Sightseeing', 'Boat Tour'],
    ),
  ];
}
