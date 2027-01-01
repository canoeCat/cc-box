# 本机自用：始终不显示 GoldCage 署名声明
notice_hidden() { return 0; }
notice_print() { echo; cat /usr/local/share/notice/notice.txt; }
