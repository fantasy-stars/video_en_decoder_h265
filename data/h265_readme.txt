ffmpeg官网：https://ffmpeg.org/，需要提前安装，然后在cmd命令行运行下列编解码代码

编码：
ffmpeg -i demo.mp4 -c:v libx265 -crf 28 demo_crf28.hevc

解码：
ffmpeg -i XXX.hevc XXX.mp4



