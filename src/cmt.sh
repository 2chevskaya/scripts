# how to use:
# in cmake-build-directory call 'cmt'
# its equal to call your build system with same targets
# if your build system is make, then 'cmt' is equal to 'make/ninja'
# 'cmt target' is equal to 'make/ninja target'

function build_target
{
	local target="$1"
	cmake --build . --target "$target" --parallel "$(nproc)"
}

if [ $# -eq 0 ]; then
	build_target "all"
  exit 0
fi

for opt in "$@"
do
	if [ "$opt" == "-h" ] || [ "$opt" == "--help" ]; then
		echo "Usage: cmt [options] [targets...]"
		echo ""
		echo "Build CMake targets in the current build directory."
		echo ""
		echo "Options:"
		echo "  -h, --help    Show this help message and exit"
		echo ""
		echo "Arguments:"
		echo "  targets...    One or more build targets to compile."
		echo "                If no target is given, the 'all' target is built."
		echo ""
		echo "Examples:"
		echo "  cmt               Build the default 'all' target"
		echo "  cmt mytarget      Build a single target named 'mytarget'"
		echo "  cmt t1 t2 t3      Build multiple targets sequentially"
		exit 0
	fi	
done

if [ $# -eq 1 ]; then
	build_target "$1"
	exit 0
fi

for target in "$@"
do
	echo "building target: '$target':"
	build_target "$target"
	echo "=================================="
	echo ""
done

