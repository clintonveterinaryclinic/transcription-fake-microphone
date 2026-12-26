# Transcription Fake Microphone
A microphone server for demos, without microphones. Every audio or video file in a directory is one. The transcription server uses it the same way as [transcription-microphone](https://github.com/clintonveterinaryclinic/transcription-microphone).

**Never commit recordings.** They can have clients in them. `.gitignore` leaves out every audio and video format that this can play.

## Getting started
This needs Docker to build, and `ffmpeg` to run:
```
git clone --recurse-submodules https://github.com/clintonveterinaryclinic/transcription-fake-microphone.git
cd transcription-fake-microphone
make build
./dist/transcription-fake-microphone ~/demo
```
Put the files in `~/demo`, or any other directory. Then add `http://localhost:8082` as a microphone server in the app, and pick a file as the microphone of a room.

It only accepts connections from the same computer. For another address, use `-address`, like `-address :8082` for all of them. There is no login, so everyone on the network can listen then.

## How it plays
- **Playing:** A file plays while its room is recorded, at normal speed. It waits while the recording is paused. After the end it's silent, and the next recording starts over.
- **Stopping before the end:** The next recording goes on from there. Press Enter in the terminal to start over.
- **Files:** wav, mp3, flac, ogg, opus, m4a, aac, wma, mp4, mkv, mov, and webm. You can add and remove them while it's running, but not in directories below it. If one can't be played, it says why.
- **Rooms:** The microphone has the name of the file. A room keeps its microphone as long as the file has the same name, so replace the file to play something else.
- **Settings:** It has none, so the gain and filters can't be changed in the app.

## Developing
The protos are in the `local-dev` submodule. This generates the Go code, and needs `protoc` and the Go plugins from the `Dockerfile`:
```
make proto
make run
```
`make run` uses the files in `~/demo`. For another directory, add `DIR=`. `make help` shows what else there is.
