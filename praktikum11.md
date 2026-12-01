# Praktikum 11
Selles praktikumis tegelisin võrgu seadistamisega. Minul ei töötand NatNetwork ja seadistasin esimese ruuteri tagasi NAT'ile. 
# 11.1

            	         	      
	
ruuter1	eth1 Network: 192.168.49.0	Netmask: 255.255.255.0    Broadcast: 192.168.49.255

ruuter2	eth0 Network: 192.168.49.0	Netmask: 255.255.255.0	 Broadcast: 192.168.49.255
<br>ruuter2	eth1 Network: 192.168.50.64	Netmask: 255.255.255.192  Broadcast: 192.168.50.127

klient	eth0 Network: 192.168.50.64	Netmask: 255.255.255.192	 Broadcast: 192.168.50.127


<img width="714" height="514" alt="Screenshot 2026-12-01 160810" src="https://github.com/user-attachments/assets/e67946e7-df2e-4c4f-8a8c-5899e4f07ce1" />
<img width="714" height="532" alt="Screenshot 2026-12-01 160315" src="https://github.com/user-attachments/assets/6e888195-f769-497d-ad57-2e4c561f8809" />
<img width="803" height="580" alt="Screenshot 2026-12-01 155956" src="https://github.com/user-attachments/assets/9f29c857-e3e8-4ea3-92bb-209661542fb2" />


# 11.2

Ruuter2-l puudus selles etapis veel default route ja  ei teadnud ta, kuhu saata pakette, mille sihtkoht asub väljaspool tema otseselt ühendatud võrke. Seetõttu viskas süsteem paketid kohe kõrvale veateatega "Network is unreachable".


<img width="622" height="576" alt="Screenshot 2026-12-01 163314" src="https://github.com/user-attachments/assets/c71fcbae-9bd1-4b2a-858e-a55675a3dac8" />
<img width="653" height="602" alt="Screenshot 2026-12-01 163409" src="https://github.com/user-attachments/assets/b72292c0-465f-4e3c-8234-430643b27413" />
<img width="637" height="583" alt="Screenshot 2026-12-01 163436" src="https://github.com/user-attachments/assets/847a6007-de1a-4581-a68a-bc1b74db4ea5" />


# 11.3
Enne NAT'i saatsid ruuter2 ja klient internetti pakette oma privaatsete IP-aadressidega, mida välised serverid ei osanud tagasi suunata. MASQUERADE asendas väljuvate pakettide lähteaadressi ruuter1 IP'ga ja siis jõudsid vastused õigesse kohta.
# 11.4
<img width="635" height="589" alt="Screenshot 2026-12-01 172318" src="https://github.com/user-attachments/assets/953e1e15-0727-4534-ae8d-eb26fe5e7024" />
