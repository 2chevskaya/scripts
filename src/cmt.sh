# how to use:
# in cmake-build-directoruy call 'cmt'
# its equal to call your build system with same targets
# if your build system is make, then 'cmt' is equal to 'make'
# 'cmt target' is equal to 'make target'

if [ $# -eq 0 ]; then
	cmake --build . --parallel $(nproc) # 'all' target
  exit 0
fi

for target in "$@"
do
	cmake --build . --target $target --parallel $(nproc)
done

