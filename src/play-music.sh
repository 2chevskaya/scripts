function help
{
  echo "Usage:"
  echo "$0 <playlist-dir> <order>"
  echo "song will be searching in <playlist-dir> and if it will be failed, searching will be repeat in all ~/Music directory"
  echo "or"
  echo "$0 <song path>"
}

for opt in "$@"; do
  if [ "$opt" == "--help" ] || [ "$opt" == "-h" ]; then
    help
    exit 0
  fi
done

# possible mpc api's 
# 
# MPC_API="-h 127.0.0.1"
# MPC_API="-h /run/user/1000/mpd/socket"

function prepare
{
  # clear old query
  mpc $MPC_API clear

  # update music database
  mpc update
}

function repean_on
{
  mpc $MPC_API repeat on
}

function play
{
  mpc $MPC_API play
}

function notify_about_nonexistent_song
{
  local song="$1"
  notify-send "[warning] no song with name '$song' was sound." -i "$HOME/Pictures/other/miky-playing-the-guitar.png"
}

function get_music_dir_relative_path
{
  local path_to_song="$1"
  if ! [ -e "$path_to_song" ]; then
    # mpd will provide searching in ~/Music by himself
    path_to_song="$(find "${HOME}/Music" -type f -name "$song" -printf '%P\n' 2>/dev/null | head -n1)"
    if [ "$path_to_song" == "" ]; then
      path_to_song="$(find "${HOME}/Music" -type f -name "$song.*" -printf '%P\n' 2>/dev/null | head -n1)"
      if [ "$path_to_song" == "" ]; then
        echo ""
        exit 1
      fi
    fi
  fi
  echo "${path_to_song#"$HOME/Music/"}"
}

function add_song
{
  home_relative_path_to_song="$(get_music_dir_relative_path "$1")"
  if [ "$home_relative_path_to_song" == "" ]; then
    echo "[warning] No song '$1' was found"
    notify_about_nonexistent_song "$1"
  else
    echo "$home_relative_path_to_song"
    mpc $MPC_API add "$home_relative_path_to_song"
  fi
}

prepare

if [ $# -eq 0 ]; then
  help
  exit 1
elif [ $# -eq 1 ] && [ "${1##*.}" == "cfg" ]; then
  songs_order_cfg="$1"
  songs="$(cat "$songs_order_cfg")"
  for song in $songs; do
    add_song "$song"
  done
else
  for song in "$@"; do
    add_song "$song"
  done
fi

repean_on
play
