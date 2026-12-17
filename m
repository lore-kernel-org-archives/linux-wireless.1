Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543467;
	b=QwfCuhq/Af+0sVFnAUWzIfCiJWtXmfu5rshrNuESk1tjg92acjZ0ashgmChRmJFllcPZ
	 0MwpVvwGmYRKCw1J8ToO3PQPJjV4QVmSYeDtyiaAaS40gz+c8yumuZlPGuuW31nXW//Wr
	 TNiOZ3AnRMub4dOreaqjS966LyzNGs+x5GTDuPZsDlJqx0gNpNMDL0qZmPB4g2EFdpimx
	 cIFemspddMop63V6fGok4w0nUJYofE7b1nJfw8cT+QlfuJGyO135NBa09PSGdBIZV+W9Q
	 HZGNwLWMjn7JdTNFYWKiiBcKNPaGiCsyCkoCSC/l4AgYsRy/xJS1DWnN5myhjwJLQzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543467;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=RzdKMBwZn9F/mA0GP8TWOR0yzyHoTNCkjS6rhFvQaAk=;
	b=nduDRs0Kso+a31Ia5TaMaoEIi+4KTfao4QHxTw8D1O3IJiGdvjgUGOOTFcHtKavMXsuT
	 LqdkFRtSPLia+rYIpMfgS7Yl6Coj+v2U/eXWLNrQqtdj3gwPl/VSiHQwfdikUHyN0H/NO
	 OpPXevaL9Y63J9h8jLn6+F4zYcPIy7/Atb5DcqXIU2LzopSzfu6cMlBBalujMdiBFjvvG
	 AL866i3pKKQJyRQKDpkVBIOImpTdXp3KKU0mDsX2LRKpfu9h55xckN/5KXLf054HL8tFt
	 6uUDGXHMwN+hQAoTINzsrab4qJdmiy1dFi3VFUlQpfoRDUqNyE2Oe27YyTMT4kvQITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=M7FVdJYn;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1083606A31D
	for <linux-wireless@vger.kernel.org>; Thu, 17 Dec 2026 21:37:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1083606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=M7FVdJYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:Content-Type:Subject:From:Cc:To:
	MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=RzdKMBwZn9F/mA0GP8TWOR0yzyHoTNCkjS6rhFvQaAk=; b=M7FVdJYns0JJoatJarL06oOrhJ
	YMsFFMldTqMknlxYUTjYS1eyJ/GsdK4RjVcBrpzbGubdk8mfoRvLPyK4I1w9sx0fdrk3ec3RTHwXH
	Vs9b2SCNip09vGQIbEsjP9P4ZUcJKWh8bJ6kuvN8f4F/OOxpDYIML8yHujEXWSJOVmxs=;
Received: from [2a00:23c8:5a9b:301:3832:842:e181:68f1]
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_128_GCM_SHA256
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xeJAQ-000000003qZ-065m;
	Thu, 17 Dec 2026 21:37:38 +0000
Message-ID: <fac9f565-5549-40a4-94e9-b8df05a995f6@tuxtab.com>
Date: Thu, 17 Dec 2026 21:37:32 +0000
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-GB
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org, luka.gejak@linux.dev,
 straube.linux@gmail.com
From: Philip <dieselnutjob@tuxtab.com>
Subject: [BUG] rtw88: 8723bs: Bluetooth cannot receive if rtw88_8723bs probes
 before the BT firmware is loaded
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On an RTL8723BS (SDIO Wi-Fi + UART Bluetooth combo) the Bluetooth half
becomes effectively deaf when rtw88_8723bs initialises the chip before
btrtl has downloaded the Bluetooth firmware. That is the normal order
at boot here: rtw88_8723bs probes at ~5.4 s, hci0 gets its firmware at
~6.6 s. Wi-Fi works fine either way.

If rtw88_8723bs is instead loaded after hci0 is up, both Wi-Fi and
Bluetooth work, including A2DP streaming while Wi-Fi is associated.

Hardware:  Higole F8R tablet, RK3566, RTL8723BS (single shared antenna)
            Bluetooth on UART via hci_uart/H5 + btrtl
Kernel:    v7.4-rc7 (+ out-of-tree board dts, no rtw88 changes)
WL FW:     rtw88/rtw8723b_fw.bin from linux-firmware, v41.0.0
BT FW:     rtl_bt/rtl8723bs_fw.bin + rtl8723bs_config.bin
            (Debian firmware-realtek 20250410), fw version 0x365d462e
Userspace: Debian 13, BlueZ 5.82

Results:

   order at boot                            Wi-Fi   Bluetooth
   rtw88_8723bs probes before BT firmware   works   no reception
   ... then rmmod rtw88_8723bs              -       still no reception
   rtw88_8723bs blacklisted                 -       works
   rtw88_8723bs modprobed after hci0 is up  works   works

In the bad case hci0 initialises normally (firmware download OK,
controller powered, BlueZ sets Inquiry Scan + Page Scan, all HCI
commands succeed), but:

  - a phone a few cm away in "pair new device" mode never sees the
    tablet;
  - a 40 s BR/EDR+LE scan from the tablet finds nothing, while the phone
    sees 4 devices in the same place; occasionally one device shows up
    at about -92 dBm;
  - coex_info shows "BT status/ rssi = busy/ -90dBm".

In the good case (rtw88_8723bs loaded after hci0) coex_info shows
"BT status/ rssi = conn-idle/ -44dBm" and a 20 s scan finds several
devices.

In both cases coex_info reports "Mech/ RFE = Shared/ 0" and
"Coex Ver/ BT Dez/ BT Rpt = 0133ece9/ 0x6d/ 0x00000069 (Mismatch)".
A full coex_info dump from the good case is below this email.

Registers in the bad case (coex enabled, Wi-Fi associated):

   0x948 = 0x00000200   0x04c = 0x00828282   0x064 = 0x00
   0x067 = 0x20         0x765 = 0x00         0x76e = 0x0c
   0x92c = 0x00000000

In the bad case, with coex_enable set to 0, I tried writing 0x948 =
0x200, 0x280, 0x0 and 0x80: Bluetooth reception did not improve in any
position. Since unloading rtw88_8723bs does not help either, it looks
as if something rtw88 sets up during power-on/init is then disturbed
(or not re-applied) when the BT firmware is downloaded afterwards.

For comparison, the staging r8723bs driver on v7.3 had a mirror-image
problem on the same board: if it probed before the BT firmware load,
Wi-Fi could not associate (ASSOC-REJECT status 1) while Bluetooth
worked. Loading the Wi-Fi driver after hci0 is up fixed that too.

My current workaround is to blacklist rtw88_8723bs and modprobe it from
a systemd unit ordered after sys-subsystem-bluetooth-devices-hci0.device.

I am happy to test patches or collect more debug output (e.g. with
debug_mask set for coex, or register dumps before and after the BT
firmware download).

This report was put together with the help of an AI assistant;
I ran all the tests above on the hardware myself.  I discovered and 
observed the bug myself and observed that the workaround worked.  AI 
filled in the details for me.

Thanks, Philip

**********************************************
                 BT Coexist info 5
**********************************************
Mech/ RFE                                = Shared/ 0
Coex Ver/ BT Dez/ BT Rpt                 = 0133ece9/ 0x6d/ 0x00000069 
(Mismatch)
Role/ RoleSwCnt/ IgnWL/ Feature          = Master/ 0/ 0
WL FW/ BT FW/ BT FW Desired/ KT          = 41.0/ 0x462e/ 0x0/ E
AFH Map                                  = 0/ 0/ 0/ ch-(1)
RSSI/ STA Channel                        = -42dBm/ 1
TP {Tx, Rx} = {0, 0}Mbps
[Tx Rate] =  CCK_1M   (0x0)
[Rx Rate] =  CCK_1M   (0x0)
**********************************************
                 BT Status
**********************************************
BT status/ rssi/ retry/ pop              = busy/ -40dBm/ 0/ 0
Profiles                                 =  (multi-link 0)
Reinit/ Relink/ IgnWl/ Feature           = 0/ 0/ 0/ 0x00000443
Page/ Inq/ iqk/ iqk fail                 = 0/ 0/ 0/ 0
0xae/ 0xac/ score board (W->B)/ (B->W)   = 0xb010/ 0x9001/ 0x0000/ 0x0000
Hi-Pri TX/RX, Lo-Pri TX/RX               = 0/97, 1293/1289
WL_FW                                    = 00 00 00 00 00 00 00
BT_RSP                                   = 01 01 40 17 00 00 00
BT_ACT                                   = 02 05 40 19 00 00 00
**********************************************
                 WiFi Status
**********************************************
Scanning                                 = 0
G_busy/ TX/ RX                           = 0/ TX 0 Mbps/ RX 0 Mbps
IPS/ Low Power/ PS mode                  = 0/ 0/ 0
Iface on Port (0)
         Beacon interval                  = 100
         Network Type                     = 2
         Peer   0
                 RSSI                     = 57
                 BW mode                  = 0
**********************************************
                 Mechanism
**********************************************
TDMA                                     = 61 08 03 11 11 (case-27)
Coex Mode/Free Run/Timer base            = 2G1PORT/ No/ 0
Table/ 0x6c0/ 0x6c4/ 0x6c8               = 9(9)/ 0x66555555/ 0x5a5a5a5a/ 
0xf0ffffff
0x778/ 0x6cc/ Run Count/ Reason          = 0x00000001/ 0x1800001b/ 29/ 
reason (BTINFO)
AFH Map to BT                            = 00 00 00
AntDiv/ BtCtrlLPS/ g_busy                = Off/ 0
Null All/ Retry/ Ack/ BT Empty/ BT Late  = 0/ 0/ 0/ 0/ 0
Cnt TDMA Toggle/ Lk 5ms/ Lk 5ms on/ FW   = 0/ 0/ No/ 0
WL_TxPw/ BT_TxPw/ WL_Rx/ BT_LNA_Lvl      = 0/ 0/ Off/ 7
**********************************************
                 HW setting
**********************************************
LTE Coex/ Path Owner                     = OFF/ BT
GNT_WL_CTRL/ GNT_BT_CTRL/ Dbg            = RF:HW_BB:HW/ RF:HW_BB:HW/ Off
GNT_WL/ GNT_BT                           = 0/ 0
CRC OK CCK/ OFDM/ HT/ VHT                = 6/ 0/ 0/ 0
CRC ERR CCK/ OFDM/ HT/ VHT               = 1/ 3/ 0/ 0
HiPr/ Locking/ Locked/ Noisy             = N/ N/ N/ 0
EVM A/ EVM B/ SNR A/ SNR B               = -29/ 0/ -17/ 0
CCK-CCA/CCK-FA/OFDM-CCA/OFDM-FA          = 73/ 27/ 227/ 229
CRC OK CCK/11g/11n/11ac                  = 6/ 0/ 0/ 0
CRC Err CCK/11g/11n/11ac                 = 1/ 3/ 0/ 0
