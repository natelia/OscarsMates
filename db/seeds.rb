# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).

Rails.logger.debug 'Creating Users...'
User.destroy_all
admin = User.create!(name: 'admin', email: 'admin@example.com', password: 'password', admin: true)
user1 = User.create!(name: 'user', email: 'user@example.com', password: 'password', admin: false)
user2 = User.create!(name: 'alice', email: 'alice@example.com', password: 'password', admin: false)
user3 = User.create!(name: 'bob', email: 'bob@example.com', password: 'password', admin: false)
user4 = User.create!(name: 'charlie', email: 'charlie@example.com', password: 'password', admin: false)
user5 = User.create!(name: 'diana', email: 'diana@example.com', password: 'password', admin: false)
extra_reviewers = %w[
  elena frank grace henry iris jack kate leo maya noah
  olivia paul quinn rosa sam tina uma victor wendy zane
].map do |name|
  User.create!(name: name, email: "#{name}@example.com", password: 'password', admin: false)
end

Rails.logger.debug 'Creating Categories...'
Category.destroy_all
categories = [
  { name: 'Best Picture' },
  { name: 'Best Director' },
  { name: 'Best Actor' },
  { name: 'Best Actress' },
  { name: 'Best Cinematography' },
  { name: 'Best Production Design' },
  { name: 'Best Adapted Screenplay' },
  { name: 'Best Sound' },
  { name: 'Best Animated Short Film' },
  { name: 'Best Live Action Short Film' },
  { name: 'Best Film Editing' },
  { name: 'Best Original Score' },
  { name: 'Best Original Song' },
  { name: 'Best Supporting Actor' },
  { name: 'Best Supporting Actress' },
  { name: 'Best Visual Effects' },
  { name: 'Best Original Screenplay' },
  { name: 'Best Documantary Short Film' },
  { name: 'Best Documantary Feature Film' },
  { name: 'Best International Feature Film' },
  { name: 'Best Costume Design' },
  { name: 'Best Makeup and Hairstyling' },
  { name: 'Best Animated Feature Film' }
]

categories.each do |category|
  Category.create!(category)
end

Rails.logger.debug 'Creating Genres...'
Genre.destroy_all
genres = [
  { name: 'Action' },
  { name: 'Drama' },
  { name: 'Sci-Fi' },
  { name: 'Thriller' },
  { name: 'Comedy' },
  { name: 'Animation' },
  { name: 'Adventure' },
  { name: 'Documentary' },
  { name: 'Musical' },
  { name: 'Historical' },
  { name: 'Romance' }
]

genres.each do |genre|
  Genre.create!(genre)
end

Rails.logger.debug 'Creating Movies...'
Movie.destroy_all
movies = [
  {
    title: 'Oppenheimer',
    english_title: 'Oppenheimer',
    where_to_watch: 'Amazon Prime Video, Apple Tv',
    runtime: 180,
    rating: 8.3,
    url: 'https://www.imdb.com/title/tt15398776/',
    picture_url: 'https://fwcdn.pl/fpo/28/17/10002817/8072064_2.3.jpg'
  },
  {
    title: 'Przesilenie Zimowe',
    english_title: 'The Holdovers',
    where_to_watch: 'Amazon Prime Video',
    runtime: 133,
    rating: 7.9,
    url: 'https://www.imdb.com/title/tt14849194/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BNDc2MzNkMjMtZDY5NC00NmQ0LWI1NjctZjRhNWIzZjc4MGRiXkEyXkFqcGdeQXVyMjkwOTAyMDU@._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'Amerykańska Fikcja',
    english_title: 'American Fiction',
    where_to_watch: 'Amazon Prime Video',
    runtime: 117,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt23561236/',
    picture_url: 'https://pomfort.com/news/wp-content/uploads/2024/02/American-Fiction-Movie-Poster.jpg'
  },
  {
    title: 'Strefa Interesów',
    english_title: 'The Zone of Interest',
    where_to_watch: 'Amazon Prime Video',
    runtime: 105,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt7160372/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BYzRmOGQwZjktYjM2Ni00M2NmLWFlZDYtZGFhM2RkM2VhZDI1XkEyXkFqcGdeQXVyMTM1NjM2ODg1._V1_.jpg'
  },
  {
    title: 'Barbie',
    english_title: 'Barbie',
    where_to_watch: 'Amazon Prime Video, Max',
    runtime: 114,
    rating: 6.8,
    url: 'https://www.imdb.com/title/tt1517268/?ref_=fn_al_tt_1',
    picture_url: 'https://fwcdn.pl/fpo/48/00/754800/8077768_1.3.jpg'
  },
  {
    title: 'Biedne Istoty',
    english_title: 'Poor Things',
    where_to_watch: 'Amazon Prime Video',
    runtime: 141,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt14230458/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/f/f3/Poor_Things_poster.jpg'
  },
  {
    title: 'Poprzednie Życie',
    english_title: 'Past Lives',
    where_to_watch: 'Amazon Prime Video',
    runtime: 105,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt13238346/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BOTkzYmMxNTItZDAxNC00NGM0LWIyODMtMWYzMzRkMjIyMTE1XkEyXkFqcGdeQXVyMTAyMjQ3NzQ1._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'Anatomia Upadku',
    english_title: 'Amatomy of a Fall',
    where_to_watch: 'Max',
    runtime: 143,
    rating: 7.7,
    url: 'https://www.imdb.com/title/tt17009710/',
    picture_url: 'https://m.media-amazon.com/images/S/pv-target-images/daef38beeba0260d9d2ec63127b1083088b438c45aac9d9ac2af09b5c55ff3bd.jpg'
  },
  {
    title: 'Maestro',
    english_title: 'Maestro',
    where_to_watch: 'Netflix',
    runtime: 129,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt5535276/',
    picture_url: 'https://fwcdn.pl/fpo/39/56/843956/8100960_1.3.jpg'
  },
  {
    title: 'Czas Krwawego Księzyca',
    english_title: 'Killers of the Flower Moon',
    where_to_watch: 'Amazon Prime Video',
    runtime: 216,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt5537002/',
    picture_url: 'https://fwcdn.pl/fpo/52/04/805204/8092241_2.3.jpg'
  },
  {
    title: 'Rustin',
    english_title: 'Rustin',
    where_to_watch: 'Amazon Prime Video',
    runtime: 106,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt14160834/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/91/RUSTIN_poster.jpg'
  },
  {
    title: 'Nyad',
    english_title: 'Nyad',
    where_to_watch: 'Netflix',
    runtime: 121,
    rating: 7.1,
    url: 'https://www.imdb.com/title/tt5302918/',
    picture_url: 'https://fwcdn.pl/fpo/03/34/870334/8094341_1.3.jpg'
  },
  {
    title: 'Ja, Kapitan',
    english_title: 'Io Capitano',
    where_to_watch: 'Apple Tv',
    runtime: 121,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt14225838/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/6/61/Io_capitano_2023_film_poster.jpg'
  },
  {
    title: 'Śnieżne Braterstwo',
    english_title: 'Society of the Snow',
    where_to_watch: 'Netflix',
    runtime: 144,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt16277242/',
    picture_url: 'https://resizing.flixster.com/Fu6AXk1vSqv9NdFS5ovTXuvI8F0=/ems.cHJkLWVtcy1hc3NldHMvbW92aWVzLzBiOGRjNjE2LTdjOWUtNDRiNC04OWMyLTNkNDVjMDJiODVjZS5qcGc='
  },
  {
    title: 'Perfect Days',
    english_title: 'Perfect Days',
    where_to_watch: 'Amazona Prime Video',
    runtime: 124,
    rating: 7.9,
    url: 'https://www.imdb.com/title/tt27503384/',
    picture_url: 'https://m.media-amazon.com/images/S/pv-target-images/20d3a8cb35d5e335ff273359d96f7b2cb9155df147810078930f58937d9249b4.jpg'
  },
  {
    title: 'Pokój Nauczycielski',
    english_title: "The Teachers' Lounge",
    where_to_watch: 'Netflix',
    runtime: 98,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt26612950/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/1/14/The_Teachers%27_Lounge_poster.jpg'
  },
  {
    title: 'Chłopiec i Czapla',
    english_title: 'The Boy and the Heron',
    where_to_watch: 'Apple Tv, Amazon Prime Video',
    runtime: 124,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt6587046/',
    picture_url: 'https://kulturaliberalna.pl/wp-content/uploads/2024/01/Chlopiec-i-czapla-PLAKAT-alternatywny-online.jpg'
  },
  {
    title: 'Nimona',
    english_title: 'Nimona',
    where_to_watch: 'Netflix',
    runtime: 101,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt19500164/',
    picture_url: 'https://wydajenamsie.pl/wp-content/uploads/2022/12/nimona_300dpi.jpg'
  },
  {
    title: 'Pies i Robot',
    english_title: 'Robot Dreams',
    where_to_watch: 'Netflix',
    runtime: 103,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt13429870/',
    picture_url: 'https://fwcdn.pl/fpo/61/02/10036102/8102047_2.3.jpg'
  },
  {
    title: 'Między Nami Żywiołami',
    english_title: 'Elemental',
    where_to_watch: 'Disney+',
    runtime: 103,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt15789038/',
    picture_url: 'https://lumiere-a.akamaihd.net/v1/images/p_disneyplusoriginals_elemental_poster_rebrand_a0788af2.jpeg'
  },
  {
    title: 'Spider-Man: Poprzez multiwersum',
    english_title: 'Spider-man: across the spider-verse',
    where_to_watch: 'Max, Amazon Prime Video',
    runtime: 140,
    rating: 8.6,
    url: 'https://www.imdb.com/title/tt9362722/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BMzI0NmVkMjEtYmY4MS00ZDMxLTlkZmEtMzU4MDQxYTMzMjU2XkEyXkFqcGdeQXVyMzQ0MzA0NTM@._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'Kolor Purpury',
    english_title: 'The Color Purple',
    where_to_watch: 'Max, Amazon Prime Video',
    runtime: 141,
    rating: 6.8,
    url: 'https://www.imdb.com/title/tt1200263/',
    picture_url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT-5A_7TjkVR7nPTNexK9GrGTfBjvBixLpndw&s'
  },
  {
    title: 'Obsesja',
    english_title: 'May December',
    where_to_watch: 'Max',
    runtime: 117,
    rating: 6.8,
    url: 'https://www.imdb.com/title/tt13651794/',
    picture_url: 'https://assets.upflix.pl/media/plakat/2023/may-december_5__300_427.jpg'
  },
  {
    title: 'Indiana Jones i Artefakt Przeznaczenia',
    english_title: 'Indiana Jones and the Dial of Destiny',
    where_to_watch: 'Amazon Prime Video',
    runtime: 154,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt1462764/',
    picture_url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzSeK015GWARYYS3-H82hMfZRk_uuFKvZGVg&s'
  },
  {
    title: 'Godzilla Minus One',
    english_title: 'Godzilla Minus One',
    where_to_watch: 'Netflix',
    runtime: 124,
    rating: 7.7,
    url: 'https://www.imdb.com/title/tt23289160/',
    picture_url: 'https://i.ebayimg.com/images/g/SZEAAOSwayRlmLZ5/s-l1200.webp'
  },
  {
    title: 'Strażnicy Galaktyki: Volume 3',
    english_title: 'Guardians of the Galaxy Vol. 3',
    where_to_watch: 'Disney+',
    runtime: 124,
    rating: 7.7,
    url: 'https://www.imdb.com/title/tt23289160/',
    picture_url: 'https://i.ebayimg.com/images/g/SZEAAOSwayRlmLZ5/s-l1200.webp'
  },
  {
    title: 'Hrabia',
    english_title: 'El Conde',
    where_to_watch: 'Netflix',
    runtime: 110,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt21113540/',
    picture_url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRTwOeO4ty0CFU6wCJTKieS8hrXiE5YMHrsuA&s'
  },
  {
    title: 'Napoleon',
    english_title: 'Napoleon',
    where_to_watch: 'CinemaCity, Mulikino',
    runtime: 158,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt13287846/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BZWIzNDAxMTktMDMzZS00ZjJmLTlhNjYtOGUxYmZlYzVmOGE4XkEyXkFqcGdeQXVyODk4OTc3MTY@._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'Mission: Impossible - Dead Reckoning Part One',
    english_title: 'Mission: Impossible - Dead Reckoning Part One',
    where_to_watch: 'VOD',
    runtime: 100,
    rating: 6.0,
    url: 'https://www.imdb.com/title/tt9603212/',
    picture_url: 'https://sck.stargard.pl/wp-content/uploads/2023/06/Mission-Impossible-Dead-Reckoning-Part-One-1.jpg'
  },
  {
    title: 'Twórca',
    english_title: 'The Creator',
    where_to_watch: 'Disney+',
    runtime: 133,
    rating: 6.8,
    url: 'https://www.imdb.com/title/tt11858890/',
    picture_url: 'https://lumiere-a.akamaihd.net/v1/images/p_disney_thecreator_v1_2776_cc1a5f09.jpeg?region=0%2C0%2C540%2C810'
  },
  {
    title: 'Golda',
    english_title: 'Golda',
    where_to_watch: 'VOD',
    runtime: 100,
    rating: 6.0,
    url: 'https://www.imdb.com/title/tt14454876/',
    picture_url: 'https://fwcdn.pl/fpo/25/74/872574/8095108_2.3.jpg'
  },
  {
    title: "Flamin' Hot: Smak Sukcesu",
    english_title: "Flamin' Hot",
    where_to_watch: 'Disney+',
    runtime: 99,
    rating: 6.9,
    url: 'https://www.imdb.com/title/tt8105234/',
    picture_url: 'https://fwcdn.pl/fpo/01/97/10030197/8071071_1.3.jpg'
  },
  {
    title: 'Jon Batiste: Amerykańska symfonia',
    english_title: 'American Symphony',
    where_to_watch: 'Netflix',
    runtime: 104,
    rating: 7.1,
    url: 'https://www.imdb.com/title/tt28865980/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/7/73/American_symphony_poster.jpg'
  },
  {
    title: '20 Dni w Mariupolu',
    english_title: '20 Days in Mariupol',
    where_to_watch: 'Netflix',
    runtime: 95,
    rating: 8.6,
    url: 'https://www.imdb.com/title/tt24082438/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BZWRiNWRiZjAtYWFhMS00MWE5LTk0OTQtMzIxNzc0YmVmZGEwXkEyXkFqcGdeQXVyMzAyMzE2MzM@._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'Bobi Wine – Głos Sprzeciwu',
    english_title: "Bobi Wine: The People's President",
    where_to_watch: 'Disney+',
    runtime: 113,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt21376900/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/8/84/Bobi_Wine_The_People%27s_President_2022_film_poster.jpg'
  },
  {
    title: 'To Kill a Tiger',
    english_title: 'Zabić tygrysa',
    where_to_watch: 'Netflix',
    runtime: 125,
    rating: 7.9,
    url: 'https://www.imdb.com/title/tt21688772/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/98/To_Kill_a_Tiger.jpg'
  },
  {
    title: 'Cztery Córki',
    english_title: 'Four Daughters',
    where_to_watch: 'Netflix',
    runtime: 107,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt21688772/',
    picture_url: 'https://fwcdn.pl/fpo/43/39/10034339/8112996_1.3.jpg'
  },
  {
    title: 'Pamięć jest Wieczna',
    english_title: 'The Eternal Memory',
    where_to_watch: 'Netflix',
    runtime: 85,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt21688772/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/22/The_Eternal_Memory_poster.jpg'
  },
  {
    title: 'List do Świni',
    english_title: 'Letter to a Pig',
    where_to_watch: 'Max',
    runtime: 17,
    rating: 7.0,
    url: 'https://www.imdb.com/title/tt10346066/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/24/Letter_to_a_Pig_Film_Poster.jpg'
  },
  {
    title: 'Ninety-Five Senses',
    english_title: 'Ninety-Five Senses',
    where_to_watch: 'Max',
    runtime: 13,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt11020596/',
    picture_url: 'https://fwcdn.pl/fpo/68/74/10046874/8110617_2.3.jpg'
  },
  {
    title: 'Pachydermia',
    english_title: 'Pachyderme',
    where_to_watch: 'Apple Tv',
    runtime: 11,
    rating: 7.2,
    url: 'https://www.imdb.com/title/tt20862526/',
    picture_url: 'https://images.justwatch.com/poster/311344738/s718/pachyderm.jpg'
  },
  {
    title: 'WAR IS OVER! Inspired by the Music of John and Yoko',
    english_title: 'WAR IS OVER! Inspired by the Music of John and Yoko',
    where_to_watch: 'Amazon Prime Video',
    runtime: 11,
    rating: 6.9,
    url: 'https://www.imdb.com/title/tt29795707/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/9d/WAR_IS_OVER%21_Movie_Poster.jpg'
  },
  {
    title: 'Kawaler Fortuny',
    english_title: 'Knight of Fortune',
    where_to_watch: 'Amazon Prime Video',
    runtime: 25,
    rating: 7.1,
    url: 'https://www.imdb.com/title/tt26600054/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/8/8f/Knight_of_Fortune.jpg'
  },
  {
    title: 'Red, White and Blue',
    english_title: 'Red, White and Blue',
    where_to_watch: 'Amazon Prime Video',
    runtime: 23,
    rating: 7.1,
    url: 'https://www.imdb.com/title/tt27759823/',
    picture_url: 'https://m.media-amazon.com/images/I/81rgkm8ggSL._AC_UF1000,1000_QL80_.jpg'
  },
  {
    title: 'The After',
    english_title: 'The After',
    where_to_watch: 'Netflix',
    runtime: 19,
    rating: 6.2,
    url: 'https://www.imdb.com/title/tt28532006/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/9a/The_After_film_poster.jpg'
  },
  {
    title: "Zdumiewająca historia Henry'ego Sugara",
    english_title: 'The Wonderful Story of Henry Sugar',
    where_to_watch: 'Netflix',
    runtime: 37,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt16968450/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/d/dc/HenrySugar.jpg'
  },
  {
    title: 'Island in Between',
    english_title: 'Island in Between',
    where_to_watch: 'YouTube',
    runtime: 20,
    rating: 6.1,
    url: 'https://www.imdb.com/title/tt30523942/',
    picture_url: 'https://img.rgstatic.com/content/movie/4018fe8b-f921-4eb6-bf13-187956257df1/poster-500.jpg'
  },
  {
    title: 'Nai Nai & Wài Pó',
    english_title: 'Nai Nai & Wài Pó',
    where_to_watch: 'Disney+',
    runtime: 17,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt26218316/',
    picture_url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuXoFtqV6tQ0qGS5zzPZB81b2PgHf3UO8APQ&s'
  },
  {
    title: 'The Barber of Little Rock',
    english_title: 'The Barber of Little Rock',
    where_to_watch: 'Disney+',
    runtime: 35,
    rating: 6.5,
    url: 'https://www.imdb.com/title/tt28627868/',
    picture_url: 'https://m.media-amazon.com/images/M/MV5BNmQ2ZjMyN2QtMzAzNC00NGYyLWJjYzAtYmUxZTY4YjI1NjEyXkEyXkFqcGdeQXVyMTIxMTcyMDI@._V1_FMjpg_UX1000_.jpg'
  },
  {
    title: 'The ABCs of Book Banning',
    english_title: 'The ABCs of Book Banning',
    where_to_watch: 'YouTube',
    runtime: 27,
    rating: 6.3,
    url: 'https://www.imdb.com/title/tt29361805/',
    picture_url: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSOUxaXSroraO0atyMCbLzIW1Nds-SJuAWFLg&s'
  },
  {
    title: 'Ostatni Warsztat',
    english_title: 'The Last Repair Shop',
    where_to_watch: 'YouTube',
    runtime: 39,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt29118186/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/a/a4/The_Last_Repair_Shop_film_poster.jpg'
  },

  # 97th Academy Awards (2025): films of 2024
  {
    title: 'Anora',
    english_title: 'Anora',
    where_to_watch: 'VOD',
    runtime: 139,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt28607951/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/2b/Anora_%282024_film%29_poster.jpg'
  },
  {
    title: 'The Brutalist',
    english_title: 'The Brutalist',
    where_to_watch: 'VOD',
    runtime: 215,
    rating: 7.2,
    url: 'https://www.imdb.com/title/tt8999762/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/7/7c/TheBrutalist2024.png'
  },
  {
    title: 'Kompletnie Nieznany',
    english_title: 'A Complete Unknown',
    where_to_watch: 'VOD',
    runtime: 141,
    rating: 7.3,
    url: 'https://www.imdb.com/title/tt11563598/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/d/d5/A_Complete_Unknown_poster.jpg'
  },
  {
    title: 'Konklawe',
    english_title: 'Conclave',
    where_to_watch: 'VOD',
    runtime: 120,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt20215234/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/7/76/Conclave_film_poster.jpg'
  },
  {
    title: 'Diuna: Część druga',
    english_title: 'Dune: Part Two',
    where_to_watch: 'VOD',
    runtime: 165,
    rating: 8.4,
    url: 'https://www.imdb.com/title/tt15239678/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/52/Dune_Part_Two_poster.jpeg'
  },
  {
    title: 'Emilia Pérez',
    english_title: 'Emilia Pérez',
    where_to_watch: 'VOD',
    runtime: 132,
    rating: 5.3,
    url: 'https://www.imdb.com/title/tt20221436/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/29/Emilia_P%C3%A9rez_film_poster.png'
  },
  {
    title: 'I\'m Still Here',
    english_title: 'I\'m Still Here',
    where_to_watch: 'VOD',
    runtime: 138,
    rating: 8.1,
    url: 'https://www.imdb.com/title/tt14961016/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/0/0a/I%27m_Still_Here_%282024_film%29_poster.jpg'
  },
  {
    title: 'Miedziaki',
    english_title: 'Nickel Boys',
    where_to_watch: 'VOD',
    runtime: 140,
    rating: 6.9,
    url: 'https://www.imdb.com/title/tt23055660/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/1/1d/Nickel_Boys_film_poster.jpg'
  },
  {
    title: 'Substancja',
    english_title: 'The Substance',
    where_to_watch: 'VOD',
    runtime: 141,
    rating: 7.2,
    url: 'https://www.imdb.com/title/tt17526714/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/f/ff/The_Substance_poster.jpg'
  },
  {
    title: 'Wicked',
    english_title: 'Wicked',
    where_to_watch: 'VOD',
    runtime: 160,
    rating: 7.3,
    url: 'https://www.imdb.com/title/tt1262426/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/3/3c/Wicked_%282024_film%29_poster.png'
  },
  {
    title: 'Flow',
    english_title: 'Flow',
    where_to_watch: 'VOD',
    runtime: 85,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt4772188/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/2d/Flow_movie_poster.jpg'
  },
  {
    title: 'Dziki Robot',
    english_title: 'The Wild Robot',
    where_to_watch: 'VOD',
    runtime: 102,
    rating: 8.1,
    url: 'https://www.imdb.com/title/tt29623480/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/7/70/The_Wild_Robot_poster.jpg'
  },

  # 98th Academy Awards (2026): films of 2025
  {
    title: 'Jedna Bitwa po Drugiej',
    english_title: 'One Battle After Another',
    where_to_watch: 'VOD',
    runtime: 162,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt30144839/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/5d/One_Battle_After_Another.jpg'
  },
  {
    title: 'Bugonia',
    english_title: 'Bugonia',
    where_to_watch: 'VOD',
    runtime: 118,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt12300742/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/2/27/Bugonia_film_poster.jpg'
  },
  {
    title: 'F1',
    english_title: 'F1',
    where_to_watch: 'VOD',
    runtime: 155,
    rating: 7.6,
    url: 'https://www.imdb.com/title/tt16311594/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/3/38/F1_%282025_film%29.png'
  },
  {
    title: 'Frankenstein',
    english_title: 'Frankenstein',
    where_to_watch: 'VOD',
    runtime: 150,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt1312221/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/94/Frankenstein_2025_film_poster.jpg'
  },
  {
    title: 'Hamnet',
    english_title: 'Hamnet',
    where_to_watch: 'VOD',
    runtime: 126,
    rating: 7.8,
    url: 'https://www.imdb.com/title/tt14905854/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/1/1f/Hamnet_film_poster.jpeg'
  },
  {
    title: 'Wielki Marty',
    english_title: 'Marty Supreme',
    where_to_watch: 'VOD',
    runtime: 150,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt32916440/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/b/ba/Marty_Supreme_poster.jpg'
  },
  {
    title: 'Tajny Agent',
    english_title: 'The Secret Agent',
    where_to_watch: 'VOD',
    runtime: 161,
    rating: 7.2,
    url: 'https://www.imdb.com/title/tt27847051/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/57/The_Secret_Agent.png'
  },
  {
    title: 'Wartość Sentymentalna',
    english_title: 'Sentimental Value',
    where_to_watch: 'VOD',
    runtime: 133,
    rating: 7.7,
    url: 'https://www.imdb.com/title/tt27714581/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/5c/Sentimental_Value_2025.jpeg'
  },
  {
    title: 'Grzesznicy',
    english_title: 'Sinners',
    where_to_watch: 'VOD',
    runtime: 137,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt31193180/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/5f/Sinners_%282025_film%29_poster.jpg'
  },
  {
    title: 'Sny o Pociągach',
    english_title: 'Train Dreams',
    where_to_watch: 'VOD',
    runtime: 102,
    rating: 7.5,
    url: 'https://www.imdb.com/title/tt29768334/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/5/58/Train_Dreams_poster.jpeg'
  },
  {
    title: 'K-Popowe Łowczynie Demonów',
    english_title: 'KPop Demon Hunters',
    where_to_watch: 'VOD',
    runtime: 95,
    rating: 7.4,
    url: 'https://www.imdb.com/title/tt14205554/',
    picture_url: 'https://upload.wikimedia.org/wikipedia/en/9/93/KPDHposter.jpeg'
  }
]

movies.each do |movie|
  Movie.create!(movie)
end

Rails.logger.debug 'Creating Characterizations (Movie-Genre relationships)...'
Characterization.destroy_all

characterization_data = [
  ['Oppenheimer', %w[Drama Historical Thriller]],
  ['Przesilenie Zimowe', %w[Drama Comedy]],
  ['Amerykańska Fikcja', %w[Drama Comedy]],
  ['Strefa Interesów', %w[Drama Historical]],
  ['Barbie', %w[Comedy Adventure]],
  ['Biedne Istoty', %w[Drama Comedy Sci-Fi]],
  ['Poprzednie Życie', %w[Drama Romance]],
  ['Anatomia Upadku', %w[Drama Thriller]],
  ['Maestro', %w[Drama Musical]],
  ['Czas Krwawego Księzyca', %w[Drama Historical Thriller]],
  ['Rustin', %w[Drama Historical]],
  ['Nyad', %w[Drama Documentary]],
  ['Ja, Kapitan', %w[Drama Adventure]],
  ['Śnieżne Braterstwo', %w[Drama Adventure Thriller]],
  ['Perfect Days', ['Drama']],
  ['Pokój Nauczycielski', %w[Drama Thriller]],
  ['Chłopiec i Czapla', %w[Animation Adventure Drama]],
  ['Nimona', %w[Animation Action Adventure]],
  ['Pies i Robot', %w[Animation Comedy Drama]],
  ['Między Nami Żywiołami', %w[Animation Adventure Romance]],
  ['Spider-Man: Poprzez multiwersum', %w[Animation Action Adventure Sci-Fi]],
  ['Kolor Purpury', %w[Drama Musical]],
  ['Obsesja', %w[Drama Romance]],
  ['Indiana Jones i Artefakt Przeznaczenia', %w[Action Adventure]],
  ['Godzilla Minus One', %w[Action Sci-Fi Drama]],
  ['Strażnicy Galaktyki: Volume 3', %w[Action Adventure Comedy Sci-Fi]],
  ['Hrabia', %w[Drama Comedy Horror]],
  ['Napoleon', %w[Drama Historical Action]],
  ['Mission: Impossible - Dead Reckoning Part One', %w[Action Adventure Thriller]],
  ['Twórca', %w[Action Sci-Fi Drama]],
  ['Golda', %w[Drama Historical]],
  ["Flamin' Hot: Smak Sukcesu", %w[Drama Comedy]],
  ['Jon Batiste: Amerykańska symfonia', %w[Documentary Musical]],
  ['20 Dni w Mariupolu', ['Documentary']],
  ['Bobi Wine – Głos Sprzeciwu', ['Documentary']],
  ['To Kill a Tiger', ['Documentary']],
  ['Cztery Córki', %w[Documentary Drama]],
  ['Pamięć jest Wieczna', %w[Documentary Drama]],
  ['List do Świni', %w[Animation Short]],
  ['Ninety-Five Senses', %w[Animation Short]],
  ['Pachydermia', %w[Animation Short]],
  ['WAR IS OVER! Inspired by the Music of John and Yoko', %w[Animation Short]],
  ['Kawaler Fortuny', %w[Comedy Drama Short]],
  ['Red, White and Blue', %w[Drama Short]],
  ['The After', %w[Drama Short]],
  ["Zdumiewająca historia Henry'ego Sugara", %w[Comedy Drama Short]],
  ['Island in Between', %w[Documentary Short]],
  ['Nai Nai & Wài Pó', %w[Documentary Short]],
  ['The Barber of Little Rock', %w[Documentary Short]],
  ['The ABCs of Book Banning', %w[Documentary Short]],
  ['Ostatni Warsztat', %w[Documentary Short]],

  # 97th Academy Awards (2025) and 98th Academy Awards (2026)
  ['Anora', %w[Comedy Drama]],
  ['The Brutalist', %w[Drama Historical]],
  ['Kompletnie Nieznany', %w[Drama Musical]],
  ['Konklawe', %w[Drama Thriller]],
  ['Diuna: Część druga', %w[Action Adventure Sci-Fi]],
  ['Emilia Pérez', %w[Comedy Drama Musical]],
  ['I\'m Still Here', %w[Drama]],
  ['Miedziaki', %w[Drama Historical]],
  ['Substancja', %w[Drama Sci-Fi Thriller]],
  ['Wicked', %w[Musical]],
  ['Flow', %w[Adventure Animation]],
  ['Dziki Robot', %w[Adventure Animation Drama Sci-Fi]],
  ['Jedna Bitwa po Drugiej', %w[Action Comedy Drama Thriller]],
  ['Bugonia', %w[Comedy Sci-Fi Thriller]],
  ['F1', %w[Action]],
  ['Frankenstein', %w[Drama Romance Sci-Fi]],
  ['Hamnet', %w[Drama]],
  ['Wielki Marty', %w[Drama]],
  ['Tajny Agent', %w[Drama Historical Thriller]],
  ['Wartość Sentymentalna', %w[Comedy Drama]],
  ['Grzesznicy', %w[Drama Thriller]],
  ['Sny o Pociągach', %w[Drama]],
  ['K-Popowe Łowczynie Demonów', %w[Action Animation Musical]]
]

characterization_data.each do |movie_title, genre_names|
  movie = Movie.find_by(title: movie_title)
  next unless movie

  genre_names.each do |genre_name|
    genre = Genre.find_by(name: genre_name)
    Characterization.create!(movie: movie, genre: genre) if genre
  end
end

Rails.logger.debug 'Creating Nominations...'
Nomination.destroy_all

nomination_data = [
  { movie_title: 'Oppenheimer', category_name: 'Best Picture', year: 2024, additional_info: 'Oppenheimer' },
  { movie_title: 'Oppenheimer', category_name: 'Best Director', year: 2024, additional_info: 'Christopher Nolan' },
  { movie_title: 'Oppenheimer', category_name: 'Best Actor', year: 2024, additional_info: 'Cillian Murphy' },
  { movie_title: 'Oppenheimer', category_name: 'Best Supporting Actor', year: 2024,
    additional_info: 'Robert Downey Jr.' },
  { movie_title: 'Oppenheimer', category_name: 'Best Cinematography', year: 2024,
    additional_info: 'Hoyte van Hoytema' },
  { movie_title: 'Oppenheimer', category_name: 'Best Film Editing', year: 2024, additional_info: 'Jennifer Lame' },
  { movie_title: 'Oppenheimer', category_name: 'Best Original Score', year: 2024, additional_info: 'Ludwig Göransson' },
  { movie_title: 'Oppenheimer', category_name: 'Best Production Design', year: 2024, additional_info: 'Ruth De Jong' },
  { movie_title: 'Oppenheimer', category_name: 'Best Sound', year: 2024, additional_info: 'Oppenheimer' },
  { movie_title: 'Oppenheimer', category_name: 'Best Adapted Screenplay', year: 2024,
    additional_info: 'Christopher Nolan' },

  { movie_title: 'Przesilenie Zimowe', category_name: 'Best Picture', year: 2024, additional_info: 'The Holdovers' },
  { movie_title: 'Przesilenie Zimowe', category_name: 'Best Actress', year: 2024, additional_info: 'Emma Stone' },
  { movie_title: 'Przesilenie Zimowe', category_name: 'Best Supporting Actor', year: 2024,
    additional_info: 'Da\'Vine Joy Randolph' },
  { movie_title: 'Przesilenie Zimowe', category_name: 'Best Original Screenplay', year: 2024,
    additional_info: 'David Hemingson' },
  { movie_title: 'Przesilenie Zimowe', category_name: 'Best Film Editing', year: 2024, additional_info: 'Kevin Tent' },

  { movie_title: 'Barbie', category_name: 'Best Picture', year: 2024, additional_info: 'Barbie' },
  { movie_title: 'Barbie', category_name: 'Best Supporting Actor', year: 2024, additional_info: 'Ryan Gosling' },
  { movie_title: 'Barbie', category_name: 'Best Supporting Actress', year: 2024, additional_info: 'America Ferrera' },
  { movie_title: 'Barbie', category_name: 'Best Adapted Screenplay', year: 2024,
    additional_info: 'Greta Gerwig & Noah Baumbach' },
  { movie_title: 'Barbie', category_name: 'Best Original Song', year: 2024, additional_info: '"What Was I Made For?"' },
  { movie_title: 'Barbie', category_name: 'Best Costume Design', year: 2024, additional_info: 'Jacqueline Durran' },
  { movie_title: 'Barbie', category_name: 'Best Production Design', year: 2024, additional_info: 'Sarah Greenwood' },

  { movie_title: 'Biedne Istoty', category_name: 'Best Picture', year: 2024, additional_info: 'Poor Things' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Actress', year: 2024, additional_info: 'Emma Stone' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Director', year: 2024, additional_info: 'Yorgos Lanthimos' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Cinematography', year: 2024, additional_info: 'Robbie Ryan' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Costume Design', year: 2024,
    additional_info: 'Holly Waddington' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Makeup and Hairstyling', year: 2024,
    additional_info: 'Poor Things' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Production Design', year: 2024,
    additional_info: 'Shona Heath & James Price' },
  { movie_title: 'Biedne Istoty', category_name: 'Best Original Score', year: 2024,
    additional_info: 'Jerskin Fendrix' },

  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Picture', year: 2024,
    additional_info: 'Killers of the Flower Moon' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Director', year: 2024,
    additional_info: 'Martin Scorsese' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Actress', year: 2024,
    additional_info: 'Lily Gladstone' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Supporting Actor', year: 2024,
    additional_info: 'Robert De Niro' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Cinematography', year: 2024,
    additional_info: 'Rodrigo Prieto' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Costume Design', year: 2024,
    additional_info: 'Jacqueline West' },
  { movie_title: 'Killers of the Flower Moon', category_name: 'Best Original Score', year: 2024,
    additional_info: 'Robbie Robertson' },

  { movie_title: 'Chłopiec i Czapla', category_name: 'Best Animated Feature Film', year: 2024,
    additional_info: 'The Boy and the Heron' },
  { movie_title: 'Chłopiec i Czapla', category_name: 'Best Original Score', year: 2024,
    additional_info: 'Joe Hisaishi' },

  { movie_title: 'Pies i Robot', category_name: 'Best Animated Feature Film', year: 2024,
    additional_info: 'Robot Dreams' },

  { movie_title: 'Nimona', category_name: 'Best Animated Feature Film', year: 2024, additional_info: 'Nimona' },

  { movie_title: 'Między Nami Żywiołami', category_name: 'Best Animated Feature Film', year: 2024,
    additional_info: 'Elemental' },
  { movie_title: 'Między Nami Żywiołami', category_name: 'Best Original Song', year: 2024,
    additional_info: '"Fire Inside"' },

  { movie_title: 'Spider-Man: Poprzez multiwersum', category_name: 'Best Animated Feature Film', year: 2024,
    additional_info: 'Spider-Man: Across the Spider-Verse' },
  { movie_title: 'Spider-Man: Poprzez multiwersum', category_name: 'Best Original Score', year: 2024,
    additional_info: 'Daniel Pemberton' },

  { movie_title: 'Perfect Days', category_name: 'Best International Feature Film', year: 2024,
    additional_info: 'Perfect Days' },

  { movie_title: '20 Dni w Mariupolu', category_name: 'Best Documantary Feature Film', year: 2024,
    additional_info: '20 Days in Mariupol' },

  { movie_title: 'Godzilla Minus One', category_name: 'Best Visual Effects', year: 2024,
    additional_info: 'Godzilla Minus One' },

  # 2025: nominations of the sampled films
  { movie_title: 'Anora', category_name: 'Best Picture', year: 2025, additional_info: 'Anora' },
  { movie_title: 'Anora', category_name: 'Best Director', year: 2025, additional_info: 'Sean Baker' },
  { movie_title: 'Anora', category_name: 'Best Actress', year: 2025, additional_info: 'Mikey Madison' },
  { movie_title: 'Anora', category_name: 'Best Supporting Actor', year: 2025, additional_info: 'Yura Borisov' },
  { movie_title: 'Anora', category_name: 'Best Original Screenplay', year: 2025, additional_info: 'Sean Baker' },
  { movie_title: 'Anora', category_name: 'Best Film Editing', year: 2025, additional_info: 'Sean Baker' },
  { movie_title: 'The Brutalist', category_name: 'Best Picture', year: 2025, additional_info: 'The Brutalist' },
  { movie_title: 'The Brutalist', category_name: 'Best Director', year: 2025, additional_info: 'Brady Corbet' },
  { movie_title: 'The Brutalist', category_name: 'Best Actor', year: 2025, additional_info: 'Adrien Brody' },
  { movie_title: 'The Brutalist', category_name: 'Best Supporting Actor', year: 2025, additional_info: 'Guy Pearce' },
  { movie_title: 'The Brutalist', category_name: 'Best Supporting Actress', year: 2025,
    additional_info: 'Felicity Jones' },
  { movie_title: 'The Brutalist', category_name: 'Best Original Score', year: 2025,
    additional_info: 'Daniel Blumberg' },
  { movie_title: 'The Brutalist', category_name: 'Best Cinematography', year: 2025, additional_info: 'Lol Crawley' },
  { movie_title: 'The Brutalist', category_name: 'Best Production Design', year: 2025, additional_info: 'Judy Becker' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Picture', year: 2025,
    additional_info: 'A Complete Unknown' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Director', year: 2025, additional_info: 'James Mangold' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Actor', year: 2025, additional_info: 'Timothée Chalamet' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Supporting Actor', year: 2025,
    additional_info: 'Edward Norton' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Supporting Actress', year: 2025,
    additional_info: 'Monica Barbaro' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Adapted Screenplay', year: 2025,
    additional_info: 'James Mangold and Jay Cocks' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Sound', year: 2025,
    additional_info: 'A Complete Unknown' },
  { movie_title: 'Kompletnie Nieznany', category_name: 'Best Costume Design', year: 2025,
    additional_info: 'Arianne Phillips' },
  { movie_title: 'Konklawe', category_name: 'Best Picture', year: 2025, additional_info: 'Conclave' },
  { movie_title: 'Konklawe', category_name: 'Best Actor', year: 2025, additional_info: 'Ralph Fiennes' },
  { movie_title: 'Konklawe', category_name: 'Best Supporting Actress', year: 2025,
    additional_info: 'Isabella Rossellini' },
  { movie_title: 'Konklawe', category_name: 'Best Adapted Screenplay', year: 2025, additional_info: 'Peter Straughan' },
  { movie_title: 'Konklawe', category_name: 'Best Original Score', year: 2025, additional_info: 'Volker Bertelmann' },
  { movie_title: 'Konklawe', category_name: 'Best Film Editing', year: 2025, additional_info: 'Nick Emerson' },
  { movie_title: 'Konklawe', category_name: 'Best Production Design', year: 2025, additional_info: 'Suzie Davies' },
  { movie_title: 'Konklawe', category_name: 'Best Costume Design', year: 2025, additional_info: 'Lisy Christl' },
  { movie_title: 'Diuna: Część druga', category_name: 'Best Picture', year: 2025, additional_info: 'Dune: Part Two' },
  { movie_title: 'Diuna: Część druga', category_name: 'Best Visual Effects', year: 2025,
    additional_info: 'Paul Lambert' },
  { movie_title: 'Diuna: Część druga', category_name: 'Best Cinematography', year: 2025,
    additional_info: 'Greig Fraser' },
  { movie_title: 'Diuna: Część druga', category_name: 'Best Sound', year: 2025, additional_info: 'Gareth John' },
  { movie_title: 'Diuna: Część druga', category_name: 'Best Production Design', year: 2025,
    additional_info: 'Patrice Vermette' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Picture', year: 2025, additional_info: 'Emilia Pérez' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Director', year: 2025, additional_info: 'Jacques Audiard' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Actress', year: 2025, additional_info: 'Karla Sofía Gascón' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Supporting Actress', year: 2025, additional_info: 'Zoe Saldaña' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Adapted Screenplay', year: 2025,
    additional_info: 'Jacques Audiard' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Original Score', year: 2025,
    additional_info: 'Clément Ducol and Camille' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Original Song', year: 2025, additional_info: '"El Mal"' },
  { movie_title: 'Emilia Pérez', category_name: 'Best International Feature Film', year: 2025,
    additional_info: 'France' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Film Editing', year: 2025, additional_info: 'Juliette Welfling' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Cinematography', year: 2025, additional_info: 'Paul Guilhaume' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Makeup and Hairstyling', year: 2025,
    additional_info: 'Julia Floch Carbonel' },
  { movie_title: 'Emilia Pérez', category_name: 'Best Sound', year: 2025, additional_info: 'Emilia Pérez' },
  { movie_title: 'I\'m Still Here', category_name: 'Best Picture', year: 2025, additional_info: 'I\'m Still Here' },
  { movie_title: 'I\'m Still Here', category_name: 'Best Actress', year: 2025, additional_info: 'Fernanda Torres' },
  { movie_title: 'I\'m Still Here', category_name: 'Best International Feature Film', year: 2025,
    additional_info: 'Brazil' },
  { movie_title: 'Miedziaki', category_name: 'Best Picture', year: 2025, additional_info: 'Nickel Boys' },
  { movie_title: 'Miedziaki', category_name: 'Best Adapted Screenplay', year: 2025,
    additional_info: 'RaMell Ross and Joslyn Barnes' },
  { movie_title: 'Substancja', category_name: 'Best Picture', year: 2025, additional_info: 'The Substance' },
  { movie_title: 'Substancja', category_name: 'Best Director', year: 2025, additional_info: 'Coralie Fargeat' },
  { movie_title: 'Substancja', category_name: 'Best Actress', year: 2025, additional_info: 'Demi Moore' },
  { movie_title: 'Substancja', category_name: 'Best Original Screenplay', year: 2025,
    additional_info: 'Coralie Fargeat' },
  { movie_title: 'Substancja', category_name: 'Best Makeup and Hairstyling', year: 2025,
    additional_info: 'Pierre-Olivier Persin' },
  { movie_title: 'Wicked', category_name: 'Best Picture', year: 2025, additional_info: 'Wicked' },
  { movie_title: 'Wicked', category_name: 'Best Actress', year: 2025, additional_info: 'Cynthia Erivo' },
  { movie_title: 'Wicked', category_name: 'Best Supporting Actress', year: 2025, additional_info: 'Ariana Grande' },
  { movie_title: 'Wicked', category_name: 'Best Visual Effects', year: 2025, additional_info: 'Pablo Helman' },
  { movie_title: 'Wicked', category_name: 'Best Sound', year: 2025, additional_info: 'Simon Hayes' },
  { movie_title: 'Wicked', category_name: 'Best Production Design', year: 2025, additional_info: 'Nathan Crowley' },
  { movie_title: 'Wicked', category_name: 'Best Costume Design', year: 2025, additional_info: 'Paul Tazewell' },
  { movie_title: 'Wicked', category_name: 'Best Makeup and Hairstyling', year: 2025,
    additional_info: 'Frances Hannon' },
  { movie_title: 'Wicked', category_name: 'Best Film Editing', year: 2025, additional_info: 'Myron Kerstein' },
  { movie_title: 'Wicked', category_name: 'Best Original Score', year: 2025,
    additional_info: 'John Powell and Stephen Schwartz' },
  { movie_title: 'Flow', category_name: 'Best Animated Feature Film', year: 2025, additional_info: 'Flow' },
  { movie_title: 'Flow', category_name: 'Best International Feature Film', year: 2025, additional_info: 'Latvia' },
  { movie_title: 'Dziki Robot', category_name: 'Best Animated Feature Film', year: 2025,
    additional_info: 'The Wild Robot' },
  { movie_title: 'Dziki Robot', category_name: 'Best Original Score', year: 2025, additional_info: 'Kris Bowers' },
  { movie_title: 'Dziki Robot', category_name: 'Best Sound', year: 2025, additional_info: 'Randy Thom' },

  # 2026: nominations of the sampled films
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Picture', year: 2026,
    additional_info: 'One Battle After Another' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Director', year: 2026,
    additional_info: 'Paul Thomas Anderson' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Actor', year: 2026,
    additional_info: 'Leonardo DiCaprio' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Supporting Actor', year: 2026,
    additional_info: 'Sean Penn' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Supporting Actor', year: 2026,
    additional_info: 'Benicio del Toro' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Supporting Actress', year: 2026,
    additional_info: 'Teyana Taylor' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Adapted Screenplay', year: 2026,
    additional_info: 'Paul Thomas Anderson' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Sound', year: 2026,
    additional_info: 'José Antonio García' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Production Design', year: 2026,
    additional_info: 'Florencia Martin' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Cinematography', year: 2026,
    additional_info: 'Michael Bauman' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Costume Design', year: 2026,
    additional_info: 'Kate Hawley' },
  { movie_title: 'Jedna Bitwa po Drugiej', category_name: 'Best Film Editing', year: 2026,
    additional_info: 'Andy Jurgensen' },
  { movie_title: 'Bugonia', category_name: 'Best Picture', year: 2026, additional_info: 'Bugonia' },
  { movie_title: 'Bugonia', category_name: 'Best Actress', year: 2026, additional_info: 'Emma Stone' },
  { movie_title: 'Bugonia', category_name: 'Best Adapted Screenplay', year: 2026, additional_info: 'Will Tracy' },
  { movie_title: 'Bugonia', category_name: 'Best Original Score', year: 2026, additional_info: 'Jerskin Fendrix' },
  { movie_title: 'F1', category_name: 'Best Picture', year: 2026, additional_info: 'F1' },
  { movie_title: 'F1', category_name: 'Best Sound', year: 2026, additional_info: 'Gareth John' },
  { movie_title: 'F1', category_name: 'Best Film Editing', year: 2026, additional_info: 'Stephen Mirrione' },
  { movie_title: 'F1', category_name: 'Best Visual Effects', year: 2026, additional_info: 'Ryan Tudhope' },
  { movie_title: 'Frankenstein', category_name: 'Best Picture', year: 2026, additional_info: 'Frankenstein' },
  { movie_title: 'Frankenstein', category_name: 'Best Supporting Actor', year: 2026, additional_info: 'Jacob Elordi' },
  { movie_title: 'Frankenstein', category_name: 'Best Adapted Screenplay', year: 2026,
    additional_info: 'Guillermo del Toro' },
  { movie_title: 'Frankenstein', category_name: 'Best Original Score', year: 2026,
    additional_info: 'Alexandre Desplat' },
  { movie_title: 'Frankenstein', category_name: 'Best Sound', year: 2026, additional_info: 'Greg Chapman' },
  { movie_title: 'Frankenstein', category_name: 'Best Production Design', year: 2026,
    additional_info: 'Tamara Deverell' },
  { movie_title: 'Frankenstein', category_name: 'Best Cinematography', year: 2026, additional_info: 'Dan Laustsen' },
  { movie_title: 'Frankenstein', category_name: 'Best Makeup and Hairstyling', year: 2026,
    additional_info: 'Mike Hill' },
  { movie_title: 'Frankenstein', category_name: 'Best Costume Design', year: 2026, additional_info: 'Kate Hawley' },
  { movie_title: 'Hamnet', category_name: 'Best Picture', year: 2026, additional_info: 'Hamnet' },
  { movie_title: 'Hamnet', category_name: 'Best Director', year: 2026, additional_info: 'Chloé Zhao' },
  { movie_title: 'Hamnet', category_name: 'Best Actress', year: 2026, additional_info: 'Jessie Buckley' },
  { movie_title: 'Hamnet', category_name: 'Best Adapted Screenplay', year: 2026,
    additional_info: 'Chloé Zhao and Maggie O\'Farrell' },
  { movie_title: 'Hamnet', category_name: 'Best Original Score', year: 2026, additional_info: 'Max Richter' },
  { movie_title: 'Hamnet', category_name: 'Best Production Design', year: 2026, additional_info: 'Fiona Crombie' },
  { movie_title: 'Hamnet', category_name: 'Best Costume Design', year: 2026, additional_info: 'Malgosia Turzanska' },
  { movie_title: 'Wielki Marty', category_name: 'Best Picture', year: 2026, additional_info: 'Marty Supreme' },
  { movie_title: 'Wielki Marty', category_name: 'Best Director', year: 2026, additional_info: 'Josh Safdie' },
  { movie_title: 'Wielki Marty', category_name: 'Best Actor', year: 2026, additional_info: 'Timothée Chalamet' },
  { movie_title: 'Wielki Marty', category_name: 'Best Original Screenplay', year: 2026,
    additional_info: 'Ronald Bronstein and Josh Safdie' },
  { movie_title: 'Wielki Marty', category_name: 'Best Production Design', year: 2026, additional_info: 'Jack Fisk' },
  { movie_title: 'Wielki Marty', category_name: 'Best Cinematography', year: 2026, additional_info: 'Darius Khondji' },
  { movie_title: 'Wielki Marty', category_name: 'Best Costume Design', year: 2026, additional_info: 'Miyako Bellizzi' },
  { movie_title: 'Wielki Marty', category_name: 'Best Film Editing', year: 2026,
    additional_info: 'Ronald Bronstein and Josh Safdie' },
  { movie_title: 'Tajny Agent', category_name: 'Best Picture', year: 2026, additional_info: 'The Secret Agent' },
  { movie_title: 'Tajny Agent', category_name: 'Best Actor', year: 2026, additional_info: 'Wagner Moura' },
  { movie_title: 'Tajny Agent', category_name: 'Best International Feature Film', year: 2026,
    additional_info: 'Brazil' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Picture', year: 2026,
    additional_info: 'Sentimental Value' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Director', year: 2026,
    additional_info: 'Joachim Trier' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Actress', year: 2026,
    additional_info: 'Renate Reinsve' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Supporting Actor', year: 2026,
    additional_info: 'Stellan Skarsgård' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Supporting Actress', year: 2026,
    additional_info: 'Elle Fanning' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Supporting Actress', year: 2026,
    additional_info: 'Inga Ibsdotter Lilleaas' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Original Screenplay', year: 2026,
    additional_info: 'Eskil Vogt and Joachim Trier' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best International Feature Film', year: 2026,
    additional_info: 'Norway' },
  { movie_title: 'Wartość Sentymentalna', category_name: 'Best Film Editing', year: 2026,
    additional_info: 'Olivier Bugge Coutté' },
  { movie_title: 'Grzesznicy', category_name: 'Best Picture', year: 2026, additional_info: 'Sinners' },
  { movie_title: 'Grzesznicy', category_name: 'Best Director', year: 2026, additional_info: 'Ryan Coogler' },
  { movie_title: 'Grzesznicy', category_name: 'Best Actor', year: 2026, additional_info: 'Michael B. Jordan' },
  { movie_title: 'Grzesznicy', category_name: 'Best Supporting Actor', year: 2026, additional_info: 'Delroy Lindo' },
  { movie_title: 'Grzesznicy', category_name: 'Best Supporting Actress', year: 2026, additional_info: 'Wunmi Mosaku' },
  { movie_title: 'Grzesznicy', category_name: 'Best Original Screenplay', year: 2026, additional_info: 'Ryan Coogler' },
  { movie_title: 'Grzesznicy', category_name: 'Best Original Score', year: 2026, additional_info: 'Ludwig Göransson' },
  { movie_title: 'Grzesznicy', category_name: 'Best Original Song', year: 2026, additional_info: '"I Lied to You"' },
  { movie_title: 'Grzesznicy', category_name: 'Best Sound', year: 2026, additional_info: 'Chris Welcker' },
  { movie_title: 'Grzesznicy', category_name: 'Best Production Design', year: 2026,
    additional_info: 'Hannah Beachler' },
  { movie_title: 'Grzesznicy', category_name: 'Best Cinematography', year: 2026,
    additional_info: 'Autumn Durald Arkapaw' },
  { movie_title: 'Grzesznicy', category_name: 'Best Makeup and Hairstyling', year: 2026, additional_info: 'Ken Diaz' },
  { movie_title: 'Grzesznicy', category_name: 'Best Costume Design', year: 2026, additional_info: 'Ruth E. Carter' },
  { movie_title: 'Grzesznicy', category_name: 'Best Film Editing', year: 2026, additional_info: 'Michael P. Shawver' },
  { movie_title: 'Sny o Pociągach', category_name: 'Best Picture', year: 2026, additional_info: 'Train Dreams' },
  { movie_title: 'Sny o Pociągach', category_name: 'Best Adapted Screenplay', year: 2026,
    additional_info: 'Clint Bentley and Greg Kwedar' },
  { movie_title: 'Sny o Pociągach', category_name: 'Best Original Song', year: 2026,
    additional_info: '"Train Dreams"' },
  { movie_title: 'Sny o Pociągach', category_name: 'Best Cinematography', year: 2026,
    additional_info: 'Adolpho Veloso' },
  { movie_title: 'K-Popowe Łowczynie Demonów', category_name: 'Best Animated Feature Film', year: 2026,
    additional_info: 'KPop Demon Hunters' },
  { movie_title: 'K-Popowe Łowczynie Demonów', category_name: 'Best Original Song', year: 2026,
    additional_info: '"Golden"' }
]

nomination_data.each do |nom|
  movie = Movie.find_by(title: nom[:movie_title])
  category = Category.find_by(name: nom[:category_name])
  next unless movie && category

  Nomination.create!(
    movie: movie,
    category: category,
    year: nom[:year],
    additional_info: nom[:additional_info]
  )
end

Rails.logger.debug 'Creating Reviews...'
Review.destroy_all

review_data = [
  { user: user1, movie_title: 'Oppenheimer', stars: 9,
    comment: 'An absolute masterpiece. Christopher Nolan at his best.', watched_on: 2.months.ago },
  { user: user1, movie_title: 'Barbie', stars: 7, comment: 'Fun and thought-provoking, but not for everyone.',
    watched_on: 1.month.ago },
  { user: user1, movie_title: 'Biedne Istoty', stars: 8, comment: 'Unique and bizarre in the best way possible.',
    watched_on: 3.weeks.ago },
  { user: user1, movie_title: 'Przesilenie Zimowe', stars: 8, comment: 'Heartwarming and beautifully acted.',
    watched_on: 2.weeks.ago },
  { user: user1, movie_title: 'Chłopiec i Czapla', stars: 9, comment: 'Miyazaki creates magic once again.',
    watched_on: 1.week.ago },

  { user: user2, movie_title: 'Oppenheimer', stars: 10, comment: 'The best film of the decade. Period.',
    watched_on: 2.months.ago },
  { user: user2, movie_title: 'Biedne Istoty', stars: 9, comment: 'Emma Stone deserves every award for this.',
    watched_on: 1.month.ago },
  { user: user2, movie_title: 'Anatomia Upadku', stars: 7, comment: 'Compelling courtroom drama.',
    watched_on: 3.weeks.ago },
  { user: user2, movie_title: 'Pies i Robot', stars: 8, comment: 'Simple, beautiful, heartbreaking.',
    watched_on: 2.weeks.ago },
  { user: user2, movie_title: 'Perfect Days', stars: 9, comment: 'A meditation on finding beauty in routine.',
    watched_on: 1.week.ago },

  { user: user3, movie_title: 'Strefa Interesów', stars: 8, comment: 'Haunting and unforgettable.',
    watched_on: 2.months.ago },
  { user: user3, movie_title: 'Barbie', stars: 8, comment: 'Surprisingly deep and meta.', watched_on: 1.month.ago },
  { user: user3, movie_title: 'Poprzednie Życie', stars: 9, comment: 'Quietly powerful and deeply moving.',
    watched_on: 3.weeks.ago },
  { user: user3, movie_title: 'Czas Krwawego Księzyca', stars: 7, comment: 'Important story, but long runtime.',
    watched_on: 2.weeks.ago },
  { user: user3, movie_title: 'Spider-Man: Poprzez multiwersum', stars: 10,
    comment: 'Visual storytelling at its finest.', watched_on: 1.week.ago },

  { user: user4, movie_title: 'Amerykańska Fikcja', stars: 8, comment: 'Smart satire that hits hard.',
    watched_on: 2.months.ago },
  { user: user4, movie_title: 'Maestro', stars: 6, comment: 'Beautifully made, but emotionally distant.',
    watched_on: 1.month.ago },
  { user: user4, movie_title: '20 Dni w Mariupolu', stars: 10, comment: 'Essential viewing. Devastating.',
    watched_on: 3.weeks.ago },
  { user: user4, movie_title: 'Nimona', stars: 8, comment: 'Delightful and subversive.', watched_on: 2.weeks.ago },
  { user: user4, movie_title: 'Godzilla Minus One', stars: 9, comment: 'Best Godzilla movie ever made.',
    watched_on: 1.week.ago },

  { user: user5, movie_title: 'Killers of the Flower Moon', stars: 8, comment: 'Scorsese delivers another epic.',
    watched_on: 2.months.ago },
  { user: user5, movie_title: 'Przesilenie Zimowe', stars: 9, comment: 'Paul Giamatti is incredible.',
    watched_on: 1.month.ago },
  { user: user5, movie_title: 'Między Nami Żywiołami', stars: 7, comment: 'Pixar returns with a heartfelt story.',
    watched_on: 3.weeks.ago },
  { user: user5, movie_title: 'Pokój Nauczycielski', stars: 8, comment: 'Tense and thought-provoking.',
    watched_on: 2.weeks.ago },
  { user: user5, movie_title: 'Pies i Robot', stars: 9, comment: 'A masterpiece of animated storytelling.',
    watched_on: 1.week.ago },

  # 97th Academy Awards (2025) and 98th Academy Awards (2026)
  { user: user1, movie_title: 'Anora', stars: 8, comment: 'Sean Baker at his most alive. Mikey Madison is a force.',
    watched_on: 18.months.ago },
  { user: user1, movie_title: 'Diuna: Część druga', stars: 9,
    comment: 'Bigger and quieter than the first part. The sandworm ride alone is worth it.',
    watched_on: 20.months.ago },
  { user: user2, movie_title: 'The Brutalist', stars: 9, comment: 'Three and a half hours that earn every minute.',
    watched_on: 17.months.ago },
  { user: user2, movie_title: 'Konklawe', stars: 8, comment: 'A thriller in cassocks. Ralph Fiennes is superb.',
    watched_on: 15.months.ago },
  { user: user3, movie_title: 'Wicked', stars: 8,
    comment: 'Ariana Grande and Cynthia Erivo carry it. The songs stay with you.',
    watched_on: 14.months.ago },
  { user: user3, movie_title: 'Flow', stars: 9, comment: 'No dialogue, no studio, pure cinema.',
    watched_on: 16.months.ago },
  { user: user4, movie_title: 'Substancja', stars: 7, comment: 'Bold, loud and uneven. Demi Moore gives everything.',
    watched_on: 13.months.ago },
  { user: user4, movie_title: 'Dziki Robot', stars: 9,
    comment: 'A story about a parent and a child, told with gorgeous animation.',
    watched_on: 12.months.ago },
  { user: user5, movie_title: 'Emilia Pérez', stars: 6, comment: 'Ambitious and messy. The songs are the best part.',
    watched_on: 15.months.ago },
  { user: user5, movie_title: 'I\'m Still Here', stars: 9,
    comment: 'Fernanda Torres breaks your heart without raising her voice.',
    watched_on: 11.months.ago },
  { user: user1, movie_title: 'Grzesznicy', stars: 9, comment: 'Ryan Coogler swings big and connects.',
    watched_on: 6.months.ago },
  { user: user1, movie_title: 'Jedna Bitwa po Drugiej', stars: 8, comment: 'Pure chaos, perfectly controlled.',
    watched_on: 5.months.ago },
  { user: user2, movie_title: 'Wartość Sentymentalna', stars: 9,
    comment: 'Quiet, funny and devastating by the last scene.',
    watched_on: 4.months.ago },
  { user: user2, movie_title: 'K-Popowe Łowczynie Demonów', stars: 8, comment: 'The songs are everywhere for a reason.',
    watched_on: 3.months.ago },
  { user: user3, movie_title: 'Hamnet', stars: 9, comment: 'Jessie Buckley is extraordinary as Agnes.',
    watched_on: 5.months.ago },
  { user: user3, movie_title: 'F1', stars: 8, comment: 'Brad Pitt on a track, shot like a race.',
    watched_on: 4.months.ago },
  { user: user4, movie_title: 'Wielki Marty', stars: 7,
    comment: 'Timothée Chalamet never sits still. Exhausting and fun.',
    watched_on: 2.months.ago },
  { user: user4, movie_title: 'Frankenstein', stars: 8, comment: 'Del Toro\'s creature is tender and terrible.',
    watched_on: 6.weeks.ago },
  { user: user5, movie_title: 'Tajny Agent', stars: 8, comment: 'Wagner Moura carries a slippery, paranoid thriller.',
    watched_on: 3.months.ago },
  { user: user5, movie_title: 'Bugonia', stars: 7, comment: 'Strange on purpose. Emma Stone commits completely.',
    watched_on: 1.month.ago }
]

review_data.each do |rev|
  movie = Movie.find_by(title: rev[:movie_title])
  next unless movie

  Review.create!(
    user: rev[:user],
    movie: movie,
    stars: rev[:stars],
    comment: rev[:comment],
    watched_on: rev[:watched_on]
  )
end

# Enough reviews on F1 (24, spanning two pages) and Anora (8, single page) to
# exercise the 5-review preview, mates-first ordering, and pagination locally.
if (f1_movie = Movie.find_by(title: 'F1'))
  f1_comments = [
    'Loud, fast and surprisingly heartfelt.',
    'Best sound design of the year.',
    'Worth seeing on the biggest screen possible.',
    'Predictable plot, thrilling race sequences.',
    'The cockpit camera work sells every lap.',
    'Pure summer blockbuster craft.',
    'A bit long in the middle, great finale.',
    nil
  ]
  [user2, user5].each_with_index do |mate, index|
    Review.create!(
      user: mate,
      movie: f1_movie,
      stars: 8 + (index % 2),
      comment: f1_comments[index],
      watched_on: (30 - (index * 5)).days.ago
    )
  end
  ([user1, user4] + extra_reviewers.first(19)).each_with_index do |reviewer, index|
    Review.create!(
      user: reviewer,
      movie: f1_movie,
      stars: 6 + (index % 5),
      comment: f1_comments[(index + 2) % f1_comments.size],
      watched_on: (21 - index).days.ago
    )
  end
end

if (anora_movie = Movie.find_by(title: 'Anora'))
  ([user2, user3, user4, user5] + extra_reviewers.first(3)).each_with_index do |reviewer, index|
    Review.create!(
      user: reviewer,
      movie: anora_movie,
      stars: 7 + (index % 4),
      comment: index.even? ? 'Sharp, funny and devastating in the final minutes.' : nil,
      watched_on: (14 - index).days.ago
    )
  end
end

Rails.logger.debug 'Creating Follows...'
Follow.destroy_all

follow_data = [
  { follower: admin, followed: user2 },
  { follower: admin, followed: user3 },
  { follower: admin, followed: user5 },
  { follower: user1, followed: user2 },
  { follower: user1, followed: user3 },
  { follower: user2, followed: user3 },
  { follower: user2, followed: user4 },
  { follower: user3, followed: user4 },
  { follower: user3, followed: user5 },
  { follower: user4, followed: user1 },
  { follower: user5, followed: user1 }
]

follow_data.each do |follow|
  Follow.create!(
    follower: follow[:follower],
    followed: follow[:followed]
  )
end

Rails.logger.debug 'Creating Favorites...'
Favorite.destroy_all

favorite_data = [
  { user: user1, movie_title: 'Oppenheimer' },
  { user: user1, movie_title: 'Chłopiec i Czapla' },
  { user: user2, movie_title: 'Biedne Istoty' },
  { user: user2, movie_title: 'Perfect Days' },
  { user: user3, movie_title: 'Spider-Man: Poprzez multiwersum' },
  { user: user3, movie_title: 'Poprzednie Życie' },
  { user: user4, movie_title: '20 Dni w Mariupolu' },
  { user: user4, movie_title: 'Strefa Interesów' },
  { user: user5, movie_title: 'Przesilenie Zimowe' },
  { user: user5, movie_title: 'Pies i Robot' }
]

favorite_data.each do |fav|
  movie = Movie.find_by(title: fav[:movie_title])
  next unless movie

  Favorite.create!(
    user: fav[:user],
    movie: movie
  )
end

Rails.logger.debug 'Seeding complete!'
