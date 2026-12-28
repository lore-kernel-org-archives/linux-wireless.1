Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798478415;
	b=RoOEh67PP/8nsVWtWTPA4X+e8bQw3C/cfGWT0xx84TgFE+pvySb4mRUw1ZXGExFVuTj1
	 Ah2IXp6L2ZFHgY7VEx1KeVedF8ej3uBvpIe9vhvQS/AMJgEUwAOWUdd54kQnG33880ExI
	 mQZTBBcbpUC7a5C2usrZhpHL/Qf9fNV9VhNo5bmNiEm2C3YWs0qVWJLXFLqqUR9zj5W+3
	 vvpWtyJFylbEgbZPHE5mPK/bUHwRMHFQecDgl1borrrdfw41S5g4xNtPO53FhKw2xbjBl
	 nMKTE/BKtl/xoqYVzefgqXAp5Eci6oMk/iQzvw6KNaIUUBBtO6LPGBANqv1EK8NTXxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
	b=MvZJXhVVAeOe0DvGqjnbuf1hXPpSLEkE5qFJ64npRKbHajUmCLPA9VEwzCpyjltbo1kA
	 jBYE1xiFbPfOCUDejSSNr9nG9aNl6osLqaLzTz8+uKPESc+Aa9ohvFb0LJPr+VDB7ZVhd
	 sYeXlzeif87KFdDRZ/uhNF449/q66qHfyrIBzKcoL7res0J4n40GqIui0FtPFmukyX5Y3
	 P0/ucbgmetW46e0/ItrNRa7DaOzpaPNycV3vNPDujdvvSFOZbXmSxzGQ47TAS/E3frI0V
	 1DJFckwpmukbcmY0st5gSar5OZ10Azrx+AiwoC0E/dPbKVlZtsvS3C2YB7quFtcO1fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D5nrZyd/";
	arc=fail smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4DA606A31F
	for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 17:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D5nrZyd/
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68215b119ddso4193490d50.1
        for <linux-wireless@vger.kernel.org>; Mon, 28 Dec 2026 09:20:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798478414; cv=none;
        d=google.com; s=arc-20260327;
        b=AqMI4YBS54tzMIo73UtaKbOjlOVWoKSd80BZd3B7iENMSH3pvLfzmkwd7uSKJrgjr6
         HU87G34DD4jVzZr2lp1wlAW02X71K95KcDEJadM56U17YuuFKTqkAEnxFNPJh9EnZs5h
         cmySHeOVcRLck3jjB3LnnMgFREICt7C1bDfaIn649wzF+JHXCCYSCr7adef/EPjwFac6
         XOUUcrPA4DkcZ5ZWLEDmyy4t/wcfv+CGjrXUfihmitk19yiVkMQ+Z2KFvjytPfYI6q94
         41Qedh49KeNDeL8nuuQT+WtT9fXsuzsiY/2AJEBt1uUguT5R4WxSv0CwPEey/ZSzdibg
         f5vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        fh=FS+wvvHfggkY/u73ykZBuNsfTjpEVAaoSrCupE5yNmo=;
        b=r47f3BYn2m+8T33MJenSxFd/kwcz+D0EzjB9Ma3yI2EgabnuC+7dajx2CC7lA16fWT
         Z2KMe0o4Y4IQ7Nzg3H23qTSvwavcpCqbrkhI202lrwJXQOhEB2J18vnOmxOZZvZzKzhq
         HSMRHrJc2fU14Ej1jgkWUwfcc+FOUMGXCNR+kawWCr4F2hFHZlv8QR9Bvtatep5HP/NN
         nG/gLQnQAUUyZXzpIBN8XFU56wvTFMwrqtMcu/Fre69YZZtfSzgXSv2/ZD6EfQc6Jsnm
         SS7PsIzRafiEH1wpLYjVbNyWMixh05aP/yPifLweV0SnTLUOR20qqKkWsq/PR2Tu4Iki
         G3rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478414; x=1799083214; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=D5nrZyd/eeA4ZJhDGsz1/zg34697c1udLko/N50EOmC8pypTtEU8pHnRTfwvcJJX9j
         7//z86GWHnhIqG6NTxUdTDkqoNiKHgKzAAVuInHKtpRo3isQP5lCFzfykU8a3gL1/yaL
         +KB7zKGF/ZiXKNReWWL5N0mBEmFxlIGNaV4TsqY6c1cQ1Ul4lSU7CHaR7+rPTx5RPo7p
         F2AP1SluClpQwfzDUrEI3ORqbV1xjiUR6iA5fJxEsIpU8eXwMjO22Hr53o2C9ko4As7Q
         LALQmXe5O03+QgIK4XhBWkwZ8WqwvJp6zOjS0K20/qN6VwvWQVUUnyGZMKIamO3Qq4F0
         pqmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478414; x=1799083214;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DhiNU7kbG6MklzfW3UZ9m83TJNgQuST93WrEvViOr3w=;
        b=vuiP3FgYiLDQP1x6qEChTVIajMYY77gFaTaqpdBywNqkb+DNTxAlQRFC0pjzMzLAcO
         hpQY28JvamYH9YD8R490HeGApK0aNZKmWu7/qOun9A9hEVFUgQykDcXCAC6322VreztN
         22mUhhMS2OJ/abwLhjalM5apNNTRHiyHNslVEjqpPXgdUAExH5mgeA0EduEUaSckVQaQ
         NxeFhMt0U0Yt8wCvhRkXygesZciBEmflNoPPA3Bi9yem+NvvUWt064levqy9kuZ9q0p0
         iugC+pkq02QdmrEbzg9+Rraol66EO0iSU796OWpKNOw7hiDGMqfv8WayWdKaqapuyWgE
         Ghww==
X-Gm-Message-State: AB4q+uGrgS8QafA6MtQWRKKKpnnHIDEhEG5fwoCok+2a0PQtJkLCuHt9
	/2cr6J3k8lL+cmHva7Om/6fGexzzM4lqj6uALKIvhqhqWveOPwUms9yOYjF///+wG0yAR/HyhQE
	VlSG6t9f0DbyorOhbEUgmKJ59ZIc7NN4VVGTj+VGkEw==
X-Gm-Gg: AZFdTZegs6iLtQZX6hVJpzTcqLVNtuIWB+H9dCQkxPxnDU/Jg1OohmHM9WXz9FKq3qB
	IavTrXSQGYUmfSQMNgYT3n1ZZ8vjsgwXMRdNyDht90zixi/882i4U4pRDsP+v87knc2YVInMKoe
	Xk/2liKRnPTS3xAKEbrsMk7CBi4jawR26qY1Ym+NcaWUVUg1/NWS1L0+nfrlxrQPTVomu7jkjFl
	elf7IU3htdBpdDCysg4p3gA/fZgL2YoHmtIvprxgRnGSJLL1CAWMXw2LLdjmPkuuroo8dXYA7IA
	RKXOmT0gGEDNE9ooZ2KYW5/fOv2IkI/nyqMTumvaRorpsUMAz5aNFLb+/JMypyrH8O3/OIVCV3k
	12WIlhxvDRw77ur5KIdPN8X1+sTynhq+XFBq+lgohUPp6ecwYx9EUKXtRQwr0s6TOy5R3iYZwZp
	PBO4ZMmoVsjwlK7hM5L1xjlrwjJ0zfYayj/2eh8RQckrDnjaF19HMM7HwG4uECJg==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr6118173d50.90.1798478413756; Mon, 28 Dec 2026
 09:20:13 -0800 (PST)
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5YiY5rez6YCG?= <liuchunni520@gmail.com>
Date: Tue, 29 Dec 2026 01:20:02 +0800
X-Gm-Features: Aa3M54pXCQukSofXYzgcuMfaeLThTGS3qeXPsl6EvQR6qT90xF2hdM76KHUeftk
Message-ID: <CA+9NNZoDbaLyoEsQRGiFOKkXV9wMcWFJuTZv8YFVhm+5xK2g3Q@mail.gmail.com>
Subject: [BUG] ath12k: WCN7850 5 GHz silently stops passing traffic while
 associated (TX stall) on 7.3.x
To: linux-wireless@vger.kernel.org
Cc: ath12k@lists.infradead.org, jjohnson@kernel.org, 
	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

I am reporting a 5 GHz connectivity stall with WCN7850 (FastConnect
7800) on Linux 7.3.x. The link stays associated, but no traffic passes
until the radio is reset or the machine is rebooted. I believe this is
a kernel/ath12k regression because the firmware is unchanged.

Environment
-----------
- Distribution: Manjaro Linux 27.1 (rolling), distro kernel, no patches.
- Kernel with bug: 7.3.9-1-MANJARO (same behavior seen repeatedly on
7.3.9 and earlier 7.3.x kernels).
- Kernel currently testing: 7.4.0-1-MANJARO.
- Host: MSI MS-7E62 / AMD Ryzen 9 9950X, BIOS 1.A60, x86_64.
- Wi-Fi: 09:00.0 Network controller [0280]: Qualcomm Technologies, Inc
[17cb] NCM8x5/WCN785x Wi-Fi 7 [1107] rev 01; subsystem Foxconn [105b]
[e0f7]; driver ath12k_wifi7_pci (modules ath12k_wifi7, ath12k).
- Firmware: WLAN.HMT.1.1.c7-00108, fw_version 0x1103006c, built 2026-03-06.
  md5sums:
  1cacb8347a9275aa29f7cd92f1fea54c amss.bin.zst
  2e88663961a1def5865ae92b36bda976 board-2.bin.zst
  2ecd46cdee0ae8de657d900dd9824ad6 m3.bin.zst
- AP: Xiaomi_301; 5 GHz BSSID 14:90:7a:d7:fb:d8, channel 149 (5745
MHz), 80 MHz, EHT/802.11be, signal -67..-69 dBm. Another 5 GHz BSSID
is ...fb:d7 on 5180 MHz.
- Regulatory domain: country 00 (regdom unset). Power save is off. The
NetworkManager profile is restricted to band=a (5 GHz only).

Symptom
-------
After associating to 5 GHz, traffic works normally for roughly 15-30
minutes (I observed ~18 minutes), then all traffic stops in both
directions while "iw dev wlp9s0 link" still reports "Connected to
14:90:7a:d7:fb:d8" with a valid signal and bitrate. Pings to the
gateway get 100% loss; TCP connections stall and time out. There is no
deauthentication/disassociation from the AP and no ath12k error in
dmesg; the only deauth line is the local one when I manually
disconnect or reboot.

Timeline (local time, CST, kernel 7.3.9):
- 00:23:51 kernel: wlp9s0: associated (5 GHz BSSID ...fb:d8)
- ~00:41:30 onwards: all network requests time out (ping gateway
fails; application TCP connections time out / ECONNRESET)
- 00:42:32 kernel: wlp9s0: deauthenticating from 14:90:7a:d7:fb:d8 by
local choice (Reason: 3=DEAUTH_LEAVING) -- manual disconnect
- After reboot into 7.4.0: 5 GHz works again so far (~20 minutes at
time of writing).
I have seen the same stall after a cold boot that associates directly
to 5 GHz, and after switching from 2.4 GHz (band=bg) to 5 GHz.

dmesg | grep ath12k (7.4.0 boot; the 7.3.9 boot messages are identical
apart from timestamps):
ath12k_wifi7_pci 0000:09:00.0: BAR 0 [mem 0xdf400000-0xdf5fffff 64bit]: assigned
ath12k_wifi7_pci 0000:09:00.0: enabling device (0000 -> 0002)
ath12k_wifi7_pci 0000:09:00.0: Wi-Fi 7 Hardware name: wcn7850 hw2.0
ath12k_wifi7_pci 0000:09:00.0: MSI vectors: 16
ath12k_wifi7_pci 0000:09:00.0: qmi dma allocation failed (7274496 B
type 1), will try later with small size
ath12k_wifi7_pci 0000:09:00.0: chip_id 0x2 chip_family 0x4 board_id
0xff soc_id 0x40170200
ath12k_wifi7_pci 0000:09:00.0: fw_version 0x1103006c
fw_build_timestamp 2026-03-06 09:10 fw_build_id
QC_IMAGE_VERSION_STRING=WLAN.HMT.1.1.c7-00108-QCAHMTSWPL_V1.0_V2.0_SILICONZ_UPSTREAM-3
ath12k_wifi7_pci 0000:09:00.0 wlp9s0: renamed from wlan0

There are no further ath12k kernel messages during the stall.

Additional context
------------------
The symptoms match omarchy/omarchy#22484 (Surface Pro 11, same WCN7850
and same firmware WLAN.HMT.1.1.c7-00108, kernels 7.3.6-47/48), where
wpa_supplicant emitted STATION_LOW_ACK while beacons still arrived,
and teardown logged "ath12k_wifi7_pci ...: failed to flush transmit
queue, data pkts pending 51". I could not capture wpa_supplicant debug
logs on this machine yet; normal logs only show the local deauth.
Separately, a 5 GHz scan sometimes fails right after changing band
(NetworkManager reports "network could not be found") and succeeds on
rescan.

Could you advise whether this is a known regression and whether there
is a patch to test? I can collect more data (wpa_supplicant debug,
station dump, debugfs) or test patches on 7.4.0/7.3.9.

Thanks,
Liu Chunni
liuchunni520@gmail.com
