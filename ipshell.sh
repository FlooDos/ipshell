red='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Colorwhile true; do
while true; do
  read -p "ipshell> " cmd args
  case $cmd in
   exit)
     echo "Byee :)"
     sleep 0.5
     break
     ;;
   settings)
     echo -e "${red}ip_kontrol\nvuln_scan\nsistem\nclear${NC}"
     ;;
   ip_kontrol)
     read -p "IP giriniz: " hedef
     ulke=$(curl -s http://ip-api.com/json/$hedef | grep "city" | cut -d '"' -f12)
     konum=$(curl -s http://ip-api.com/json/$hedef | grep "city" | cut -d '"' -f31)
     konumtwo=$(curl -s http://ip-api.com/json/$hedef | grep "city" | cut -d '"' -f33)
     isp=$(curl -s http://ip-api.com/json/$hedef | grep "city" | cut -d '"' -f40)
     zip=$(curl -s http://ip-api.com/json/$hedef | grep "city" | cut -d '"' -f28)
     echo "-----Konum ve ulke bilgisi-----"
     sleep 1.5
     echo "Bulundugu konum $konum $konumtwo"
     echo "Bulundugu konum : $ulke"
     echo "ISP: $isp"
     echo "Zip: $zip"
     ;;
   vuln_scan)
     read -p "IP giriniz: " hedef
     vuln=$(curl -s https://www.shodan.io/host/$hedef | grep VULNS | cut -d '"' -f2 | head -n1)
     xss=$(curl -s https://www.shodan.io/host/$hedef | grep X-XSS-Protection)
     echo "-----Shodan acik sonuclari-----"
     sleep 1.5
     echo "$xss"
     echo "Vulns: $vuln"
     ;;
   sistem)
     read -p "IP giriniz: " hedef
     bilgiserver=$(curl -s https://www.shodan.io/host/$hedef| grep Server | cut -d '"' -f1 | sed -n 2p)
     last=$(curl -s https://www.shodan.io/host/$hedef | grep Last-Modified)
     date=$(curl -s https://www.shodan.io/host/$hedef | grep Date)
     echo "-----Sistem Bilgisi-----"
     sleep 1.5
     echo "$date"
     echo "$last"
     echo "$bilgiserver"
     ;;
   clear)
     clear
     ;;
   *)
     echo "Bilinmeyen Komut: $cmd"
 esac
done
