import 'package:w6_homework_2/data/repositories/songs/song_repository_mock.dart';
import 'package:w6_homework_2/model/songs/song.dart';

void main() async {
  //   Instantiate the  song_repository_mock
 

  SongRepositoryMock songRepositoryMock = SongRepositoryMock();

  // Test both the success and the failure of the post request

  // Handle the Future using 2 ways  (2 tests)
  // - Using then() with .catchError().

  songRepositoryMock
      .fetchSongById("s1")
      .then((value) {
        print("song ${value?.title}");
      })
      .catchError((error) {
        print("no song found, $error");
      });

  // - Using async/await with try/catch.
  try {
    Song? value = await songRepositoryMock.fetchSongById("s1");
    print("song ${value?.title}");
  } catch (error) {
    print("no song found, $error");
  }
}