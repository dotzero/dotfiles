#!/bin/bash
set -e

# Set Seret as the default video player. Requires duti (brew install duti).
if (( $# )); then
    echo "Usage: $0" >&2
    exit 2
fi

video_types=(
    public.movie public.video
    .mp4 .m4v .mov .qt .mkv .webm .avi .divx .xvid .mpg .mpeg .mpe .m1v .m2v
    .m2p .m2t .m2ts .mts .vob .vro .ogv .ogm .wmv .asf .flv .f4v
    .3gp .3gpp .3g2 .3gpp2 .dv .mxf .rm .rmvb
)

for video_type in "${video_types[@]}"; do
    duti -s net.ilyabirman.Seret "$video_type" all
done
