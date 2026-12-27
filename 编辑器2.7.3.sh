#!/usr/bin/env bash
if command -v nano; then
    echo "资源检验完成"
    sleep 1
    clear
else
    echo "未安装nano,程序无法运行！请“Ctrl+C”退出程序后手动“pkg install nano”以安装nano"
    sleep 0.2
    echo "三秒后程序将自动结束运行"
    sleep 3
    exit
fi  
echo "文件编辑器2.7.3"
echo "请确认路径正确性；例如/文件夹1/文件夹2，应更改为/文件夹1/文件夹2/[空格]，（末尾应加"/与空格"）"
sleep 0.2
echo "报错请重启"
sleep 1
echo "由于程序不知名特性，在输入根目录/storage/emulated/0/ (加空格)，必须手动输入，不然无法跳转至该路径"
sleep 1 

# 输入
read -p "请输入路径: " ntfs
cd $ntfs    
ls $ntfs 
sleep 0.3 
# 状态发送

  # 循环 
while true; do
    clear
    ls
    read -p "请输入待执行文件名(目前只支持txt文件）" fat
    sleep 0.2

    
     guangbo1="QW_002"
        #功能输入
    while true; do
        if [[ "$guangbo1" == "QW_002" ]]; then
            
            sleep 0.2
            echo "[0]以文本文档（.txt）打开（只阅览）"
            echo "[1]新建与编辑文本文档（.txt）"
            echo "[2]删除文件"
            echo "[3]重命名文件"
            echo "[01]管理下一个文件"
            
            #判断启用
            read -p "  " exfat

            if [[ "$exfat" == "0" ]]; then
                clear
                cat "$fat".txt
                read -p "延迟清屏输入任意: " dos
                clear    
                                         

            elif [[ "$exfat" == "1" ]]; then
                nano "$fat".txt  
                sleep 0.2
                clear

            elif [[ "$exfat" == "2" ]]; then

                read -p "真的要清除吗【是/否】" qingchu
                if [[ "$qingchu" == "是" ]]; then
                    rm "$fat".txt
                    sleep 0.3
                    echo "删除完成"
                    sleep 0.2
                    clear
                fi

                if [[ "$qingchu" == "否" ]]; then
                    sleep 0.2
                    clear
                fi
                
            elif [[ "$exfat" == "3" ]]; then
                read -p "请输入新文件名: " ram
                mv "$fat".txt "$ram".txt
                sleep 0.3
                echo "已修改为'$ram'.txt"
                sleep 3
                clear

            elif [[ "$exfat" == "01" ]]; then
                clear
                sleep 0.2
                break 1
            else
                clear
                echo "无效的字符"
            fi
        fi    
    done    
    
done