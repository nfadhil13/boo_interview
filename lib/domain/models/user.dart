import 'package:boo/core/types/gender.dart';
import 'package:boo/core/types/mbit.dart';

class User {
  final String id;
  final String name;
  final String location;
  final String picture;
  final String bio;
  final int age;
  final Gender gender;
  final MBTI mbti;
  final String countryCode;
  final String horoscope;
  final String lookingFor;
  final List<String> images;
  final List<String> interests;
  final List<String> languages;
  final List<UserQandA> qna;
  User({
    required this.id,
    required this.name,
    required this.location,
    required this.picture,
    required this.bio,
    required this.age,
    required this.gender,
    required this.mbti,
    required this.horoscope,
    required this.countryCode,
    required this.lookingFor,
    required this.images,
    required this.interests,
    required this.languages,
    required this.qna,
  });
}

class UserQandA {
  final String question;
  final String answer;
  const UserQandA({required this.question, required this.answer});
}

List<User> sampleUsers() => [
  User(
    id: '1',
    name: 'Karina Ito',
    location: 'Tokyo, Japan',
    bio: 'I am a software engineer living in Tokyo. I love to code and travel.',
    picture:
        'https://scontent.fcgk18-1.fna.fbcdn.net/v/t39.30808-6/468000775_122110464974603987_1487428688459991133_n.jpg?stp=dst-jpg_p960x960_tt6&_nc_cat=101&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeEY1r0qfFAnaml36Fwqt26HsPevOQWMYLqw9685BYxgukkhSgUjvYVfILGtc0jty41HQBisw30YAT7sHCKbXUC4&_nc_ohc=o30U4not7d8Q7kNvwGWakr1&_nc_oc=AdkkP1qjodGb3Cn-aLm8jsVKOTMCI0philSL_MdwNGr17kSpumNP-9kCpGa6Iycfy_o&_nc_zt=23&_nc_ht=scontent.fcgk18-1.fna&_nc_gid=gi6UCBE36_XDC1JWEGScrQ&oh=00_Afg1OhU4MO1LsuNh6yNlhV3of-W3ZhQYDwcIYEj2nFdFrg&oe=6929DF36',
    age: 28,
    gender: Gender.female,
    mbti: MBTI.ISTP,
    horoscope: 'Leo',
    countryCode: 'JP',
    lookingFor: 'Friend',
    interests: ['Reading', 'Anime', 'Photography', 'Sushi', 'Hiking'],
    languages: ['English', 'Japanese'],
    images: [
      'https://i.pinimg.com/736x/0a/b7/01/0ab701c71c60c8c848e9eb3dd7172870.jpg',
      'https://i.pinimg.com/736x/fe/f2/51/fef251a472b51680e71122ffb1ca934a.jpg',
      'https://i.pinimg.com/originals/a2/a5/71/a2a571e21ff3bb9b8537cabc889cb3d1.jpg',
    ],
    qna: [
      UserQandA(question: 'What is your favorite color?', answer: 'Blue'),
      UserQandA(question: 'What is your favorite food?', answer: 'Sushi'),
    ],
  ),
  User(
    id: '2',
    name: 'Chiquita',
    location: 'Seoul, South Korea',
    bio:
        "I'm a K-pop idol and member of BABYMONSTER. I love singing, dancing, and connecting with fans around the world!",
    picture:
        'https://xkxqjlzvieat874751.gcdn.ntruss.com/2/2025/14a3/214a33805544406fdd119303a0bbe22a72115612d23a92f9c2b3ef5b08d920d56_o_st.jpg',
    age: 15,
    gender: Gender.female,
    mbti: MBTI.ESFP,
    horoscope: 'Aquarius',
    countryCode: 'TH',
    lookingFor: 'Friend',
    interests: ['Singing', 'Dancing', 'Music', 'Fashion', 'Photography'],
    languages: ['Thai', 'Korean', 'English'],
    images: [
      'https://i.pinimg.com/736x/c0/58/0a/c0580a2460d2c8b4b1feda8cf82c59e3.jpg',
      'https://xkxqjlzvieat874751.gcdn.ntruss.com/2/2025/f95b/2f95be592040d6e049d8b8e1c2a5333569fc445eeb49fbc304e07e840aa08fc1f_o_st.jpg',
    ],
    qna: [UserQandA(question: 'What is your favorite color?', answer: 'Blue')],
  ),
  User(
    id: '3',
    name: 'Aaron Leonhart',
    location: 'Jakarta, Indonesia',
    bio:
        "Professional Valorant player known as 'mindfreak'. I love competitive gaming, strategy, and connecting with the esports community!",
    picture:
        'https://i0.wp.com/esportsnesia.com/wp-content/uploads/2025/02/PRX-Mindfreak.jpg',
    age: 25,
    gender: Gender.male,
    mbti: MBTI.INTJ,
    horoscope: 'Libra',
    countryCode: 'ID',
    lookingFor: 'Friend',
    interests: ['Gaming', 'Esports', 'Strategy', 'Streaming', 'Technology'],
    languages: ['Indonesian', 'English'],
    images: [],
    qna: [
      UserQandA(
        question: 'What is your main role in Valorant?',
        answer: 'Controller - I love playing strategic support roles',
      ),
      UserQandA(
        question: 'What got you into esports?',
        answer: 'Started with CS:GO and fell in love with competitive gaming',
      ),
      UserQandA(
        question: 'Favorite agent to play?',
        answer: 'Omen and Viper - love the tactical gameplay',
      ),
    ],
  ),
  User(
    id: '4',
    name: 'Brando Franco Windah',
    location: 'Jakarta, Indonesia',
    bio:
        "YouTuber and content creator known as Windah Basudara. I love gaming, streaming, and entertaining my audience with fun content!",
    picture:
        'https://image.idntimes.com/post/20230510/videocapture-20230510-135904-21f279f1dca82752954fd9938cf5dd4f.jpg',
    age: 32,
    gender: Gender.male,
    mbti: MBTI.ESFP,
    horoscope: 'Pisces',
    countryCode: 'ID',
    lookingFor: 'Friend',
    interests: [
      'Gaming',
      'Streaming',
      'Content Creation',
      'Comedy',
      'Technology',
    ],
    languages: ['Indonesian', 'English'],
    qna: [
      UserQandA(
        question: 'What type of content do you create?',
        answer:
            'Gaming videos, live streams, and entertaining content for my audience',
      ),
      UserQandA(
        question: 'What got you into YouTube?',
        answer: 'Love for gaming and wanting to share fun moments with others',
      ),
      UserQandA(
        question: 'Favorite game genre?',
        answer: 'I enjoy RPGs, horror games, and adventure games the most',
      ),
    ],
    images: [
      'https://kabarbaik.co/wp-content/uploads/2025/03/Windah-basudara.jpeg',
    ],
  ),
  User(
    id: '5',
    name: 'Alex Chen',
    location: 'Taipei, Taiwan',
    bio: "I am a Developer living in Taipei. I love to code and travel.",
    picture: 'https://randomuser.me/api/portraits/men/77.jpg',
    age: 24,
    gender: Gender.male,
    mbti: MBTI.INTJ,
    horoscope: 'Virgo',
    countryCode: 'TW',
    lookingFor: 'Friend',
    interests: ['Board Games', 'Coding', 'Basketball', 'Music'],
    languages: ['English', 'Mandarin'],
    images: [
      'https://randomuser.me/api/portraits/men/77.jpg',
      'https://randomuser.me/api/portraits/men/78.jpg',
      'https://randomuser.me/api/portraits/men/79.jpg',
    ],
    qna: [
      UserQandA(question: 'What is your favorite color?', answer: 'Blue'),
      UserQandA(question: 'What is your favorite food?', answer: 'Sushi'),
      UserQandA(question: 'What is your favorite animal?', answer: 'Dog'),
    ],
  ),
  User(
    id: '6',
    name: 'Leila Kadri',
    location: 'Casablanca, Morocco',
    bio: "I am a Developer living in Casablanca. I love to code and travel.",
    picture: 'https://randomuser.me/api/portraits/women/12.jpg',
    age: 33,
    gender: Gender.female,
    mbti: MBTI.ENFP,
    horoscope: 'Libra',
    countryCode: 'MA',
    lookingFor: 'Travel Buddy',
    interests: ['Traveling', 'Culture', 'Dancing', 'Poetry'],
    languages: ['English', 'French'],
    images: [
      'https://randomuser.me/api/portraits/women/12.jpg',
      'https://randomuser.me/api/portraits/women/13.jpg',
      'https://randomuser.me/api/portraits/women/14.jpg',
    ],
    qna: [
      UserQandA(question: 'What is your favorite color?', answer: 'Blue'),
      UserQandA(question: 'What is your favorite food?', answer: 'Sushi'),
    ],
  ),
  User(
    id: '7',
    name: 'Michael Johnson',
    location: 'New York, USA',
    bio: "I am a Developer living in New York. I love to code and travel.",
    picture: 'https://randomuser.me/api/portraits/men/14.jpg',
    age: 35,
    gender: Gender.male,
    mbti: MBTI.ESFP,
    horoscope: 'Gemini',
    countryCode: 'US',
    lookingFor: 'Dating',
    interests: ['Fitness', 'Cooking', 'Reading', 'Movies'],
    languages: ['English', 'German'],
    qna: [
      UserQandA(question: 'What is your favorite color?', answer: 'Blue'),
      UserQandA(question: 'What is your favorite food?', answer: 'Sushi'),
    ],
    images: [
      'https://randomuser.me/api/portraits/men/14.jpg',
      'https://randomuser.me/api/portraits/men/15.jpg',
      'https://randomuser.me/api/portraits/men/16.jpg',
    ],
  ),
];
