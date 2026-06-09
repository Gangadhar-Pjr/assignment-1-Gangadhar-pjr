if [ $# -ne 2 ]; then
    echo "Error: Missing arguments." >&2
    echo "Usage: $0 <filesdir> <searchstr>" >&2
    exit 1
fi

filesdir=$1
searchstr=$2
#echo $1
if [ ! -d "$filesdir" ];then
    echo "directory does not exists" >&2
    exit 1
fi
numFile=$(find "$filesdir" -type f | wc -l)
numLine=$(grep -r -e "$searchstr" "$filesdir" 2>/dev/null| wc -l)

echo "The number of files are $numFile and the number of matching lines are $numLine"
