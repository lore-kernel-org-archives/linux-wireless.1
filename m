Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570973;
	b=gajtyFdyPynhrJFW1RMx2Kd5NY/+opqg+p0CPMyrT4VV+zNWoh+ygocFxNc/47NV6C5P
	 rZvNmPF23U2pvm1VK8OagdcjuWPVvld11iAHHCxP4sfHlEIhJuL6SGUZZG/IsX/KQiE7l
	 I4cjQTrCyw3F2KfSfhbVxLg6ZuboSppZL+WCwm3B+nDurTgXsmGcC4yA7ssjWIbuxJmtL
	 QglyWY5DBdjNqXmdD4m5HEVDfgndSR33JdZUvHHN6bOEKZ3fSBiVtvPQ2JRQs3fVNllmY
	 v2NDRWu8hRdHTl2ryI2zD4rz6PqWNpHx+GosGQT+ZRp/qPyHPlue3LUUHYV+k4kkjuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=uD6Ym1OJua3BM1lWtDpL5r/5Gyrf/15XcWZpw9+HRkc=;
	b=uxvo8i/JPP7N3PqtbnMKBOkR+r2ZkgUY/fnp7pBcshV9UmVVjO3jGA8woO3CDLyC2dA2
	 UElYc7+uNqPMBAoFd9t52mlHk0W3IP4jhnnd7UzGsiUXjhH//3BqBPXhQ2c9eaBNR81hI
	 xVWYeteJwyPihGLEjF8hETUj90nHxJNOnUjCJ8cplC5pSTNJWzRRM4qytyj0M6diWwowv
	 8eBmrPoNNQg2tDUhdFaVY7qvg8+GS7e+BnuEtYxP/gtJYzuKa4ywrnznjFcMvqS0wLalN
	 HFw1vnY8aeT2LB36Budkm6LO7XXbf1P5IZnR7ZskNEuodj9XP8ek2Fe6GhVJC+ySCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo7Fbwc6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666B1606A31F
	for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 19:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo7Fbwc6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso4242906f8f.3
        for <linux-wireless@vger.kernel.org>; Tue, 29 Dec 2026 11:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798570972; x=1799175772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uD6Ym1OJua3BM1lWtDpL5r/5Gyrf/15XcWZpw9+HRkc=;
        b=fo7Fbwc6SbkZt3CIAvYNCyw1UyQqfkpJgFkHImFHkRIKJIa9Ty1Y7wAcO2fSBObFfG
         tFCTH23cRPc+nAgOs7Wv/s+Zt4FH1zzNR0CvnzNDpKB6q/nshFjrMoD3hFGvB7TV5EKw
         +FaY99kU0TBzifzyxHKQBTzJbqQeYctTGnhRp53vj8saewntuvYnd0oFwhwGMlKvAxTr
         4SPYCiS+2KkIEjxNfwUYbHtY0Pc0B+F1oPOvJLghXIPPExnjF3nlVvx2FHxczLlXzgfI
         ata6d2ejomfE9o8C9RlWrpTPvldmuhUXMZ1aam5HsLfCu2Fo0w4RN5LELUp1UIQydxGo
         1HAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570972; x=1799175772;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uD6Ym1OJua3BM1lWtDpL5r/5Gyrf/15XcWZpw9+HRkc=;
        b=DM8r/ONEQikRRHqeFWvNomnYnyQrFbR+wnVuuvhlp3eLJvKY/MKocVVe8kmGz90NSK
         eRfVM3mzF0kIvcuPtmK5WLLOrqN/ogvjcs5tubjUdC/KgvqG1/Z1gaYO4cRW8VxYL+oc
         +lDtqJXiGH1D2QkcISnKUju9lfG6aD3wHdLrQ56j/Ht/s6vOnPZwEDPZkqdOBN5Xfgl0
         GTqHxTa+GXRUVvBlPE4OkYOUhjfDItn0jiB7E+NrP75HK/4DwB2/CDIS68L79USJCwSV
         7YWhFPwnHmZ/IsOOHxiT6tmDzz3xjsbrz/pjMA7RWJZY+Re4BAOQhYJKZ8SBjLI27Tht
         0EmQ==
X-Forwarded-Encrypted: i=1; AL+hErGM/WaEqNqo9T9iyD5gNKi5MF4Vvme8yimGGzMO3IKlkXyiYaUlTmjIgaRbq2vQMD1DOC+NT/EqmExkELdscg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4/hBtgpxtEr7+DXlO8tQEMuBnLxRSiFhr0nqQ4yvVZjckxnlg
	TkCDTm0yzO3iqMJJghayA9dbbBU5joa3ymzTDyMweATWBrPzY3z6H1lC
X-Gm-Gg: AZFdTZemTpONPPJOKRshUGu+KVgoxFCOic0rCUv9RUzrEPG107re/mprIYmqOjet16j
	2s8vtkpBDhGM50VxR/Fgw8E4CmUXTNdI+BsQ+aHShyGvQAd3Uk4HTz1bRfeu7oFX33JqfiV2LnN
	bknzdOKfawVWCIgucstNlLjPnHK0PlcfGlfsETd5mT7hF/KDvt+RC9Y3tzCP/9/I/GrdHxx6SAm
	VKElzjuIoLrBPPQhuCx7T6RCeQT8Pl6rCd7G1yjYW0hS2lT4Y2ZiLuNp8cPlaJbvEiyzWi9ndIy
	b6SiJKL+/zftjk10snJQGUtxqdMoMurwizHccafUgHbi/kOAIs4PAXR1BS4mx7z9fmoxtChR6Gk
	P4nJWLJE6U6tTTEj/HCNeVXiVpIRusyjOVY6noUVHvd45kv/4hr6PJZ35MQxg5cO3wmmqs1ghQE
	yUpXHHIxM89FeQ24Xr9vi7AsADKsWlg8hCsOB/utYLOOAE280JezpwN5jxT6vHgmTYZyhXQDiqL
	IMpJkgzlx+up8gBcnwxxmtTQM+keeToUJ2AzSrGhQoD91+1XqUdBIgsJKz4kceJR2NMixsMDsFJ
	rx3qns8sn4nihXkwI2P2nRCeZZG+h2EI7q1LuLBbTw69tGiOJoWkSH2S
X-Received: by 2002:a05:600c:470d:b0:4bd:96bb:ce59 with SMTP id 5b1f17b1804b1-4bdcf8e3af8mr390618805e9.26.1798570971683;
        Tue, 29 Dec 2026 11:02:51 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm685815325e9.11.2026.12.29.11.02.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:02:51 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Jes Sorensen <Jes.Sorensen@gmail.com>,
	Martin Kaistra <martin.kaistra@linutronix.de>,
	Kalle Valo <kvalo@kernel.org>,
	Taehee Yoo <ap420073@gmail.com>,
	Andrea Merello <andrea.merello@gmail.com>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	=?UTF-8?q?Georg=20M=C3=BCller?= <georgmueller@gmx.net>,
	Shreyansh Khajanchi <hi@shreyan.sh>,
	Alan Almeida <alan241093@gmail.com>,
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v7 00/10] wifi: rtl8xxxu: implement AP mode for 8188EU
Date: Tue, 29 Dec 2026 20:02:40 +0100
Message-ID: <20261229190250.3651374-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

This series makes the RTL8188EU usable as an access point. It carries
Georg's RFC v4 [1], which he handed over [2], with Shreyansh's patch
that enables AP mode [3] last, as Ping-Ke asked [4].

Tested on rtw-next with lockdep and kmemleak: ten stations stayed on an
RTL8188EU AP for 30 minutes under TCP load. Two RTL8192EU and an
RTL8723BU behave as without the series. Known limits are in patch 10.

Changes in v7:
- 5: le32_encode_bits() with a mask for the 8188e (Ping-Ke [14])
- 7: rtl8xxxu_write8_set() (Ping-Ke [15])
- 8: rtl8xxxu_write8_set() and rtl8xxxu_write8_clear() (Ping-Ke [16])
- new 9: max_ap_assoc_sta is max_macid_num - 2 (Bitterblue [17],
  Ping-Ke [18])
- 10 was 9

Changes in v6:
- 2: sta second in update_rate_mask and fill_txdesc (Ping-Ke [8])
- 3: struct for the TX report item, length check, local sta_info
  (Ping-Ke [9])
- 3, 4, 5: Co-developed-by instead of notes in the commit message
- 6: dev_dbg() instead of a station mode check (Ping-Ke [10])
- 7: KEEP_BCNQ_PORT0/1 (Ping-Ke [11])
- 8: if/else with the existing TBTT hold code (Ping-Ke [12])
- 9: the known limits say what they cost (Ping-Ke [13])

Changes in v5:
- PATCH instead of RFC; Mehmet took the series over from Georg
- new 2: pass the station to update_rate_mask, report_rssi and fill_txdesc
- 3: ra_info per station, own TX report item per station (Ping-Ke [5])
- 3: group addressed data at 1 Mbit/s instead of the rate of mac id 0
- 4: one rtl8xxxu_update_max_ra_report(), no mac id range check
  (Ping-Ke [6])
- 5: no ra_info fallback for the security CAM index (Ping-Ke [7])
- new 6: warn about an invalid TX report item 0 only in station mode
- new 7 and 8: beacon queue and TBTT hold time of the 8188e
- 9 is Shreyansh's patch instead of Georg's 4/5
- lines wrapped at 80 columns

Changes in v4 (Georg):
- add commit messages and missing Signed-off-by
- allocate ra_info with devm_kcalloc() on the USB interface in probe
- limit the TX report items to RTL8188E_MAX_MAC_ID_NUM
- refuse stations whose mac id has no ra_info entry
- add patch to set the macid in the TX descriptor; fall back to
  ra_info[0] when macid is a security CAM index

Changes in v3 (Georg):
- fix compile errors caused by testing on machine with older kernel

Changes in v2 (Georg):
- add patch to move dynamic_tx_rpt_timing_counter from ra_info to priv
- convert ra_info to a dynamic array
- update max report mac id after station add/remove

[1] https://lore.kernel.org/linux-wireless/20261126105742.1086282-1-georgmueller@gmx.net/
[2] https://lore.kernel.org/linux-wireless/03be9df5-43e3-48f6-98bb-27d7d7ba2074@gmx.net/
[3] https://lore.kernel.org/linux-wireless/1381CC32-E73C-483E-8F64-27EDE6AE8E6E@shreyan.sh/
[4] https://lore.kernel.org/linux-wireless/f8385f6638854ee58f9c7204208be49b@realtek.com/
[5] https://lore.kernel.org/linux-wireless/f5fd26714d214ba2a5f32dd4b8178c8a@realtek.com/
[6] https://lore.kernel.org/linux-wireless/1a3d251f7532436d852271707583e155@realtek.com/
[7] https://lore.kernel.org/linux-wireless/c4de3be293ce44df8ef51a3af2291597@realtek.com/
[8] https://lore.kernel.org/linux-wireless/19045560fc2a4f39a17140fab15abbfa@realtek.com/
[9] https://lore.kernel.org/linux-wireless/61bf9ec9f38f4b8180cc98ca5d77b3dd@realtek.com/
[10] https://lore.kernel.org/linux-wireless/3ee0e78ba92e488a9a523f9bde7d2ab7@realtek.com/
[11] https://lore.kernel.org/linux-wireless/ffbcca56c18647129b364f0b6675f946@realtek.com/
[12] https://lore.kernel.org/linux-wireless/b522301766f541d89c375f66b023dab9@realtek.com/
[13] https://lore.kernel.org/linux-wireless/a6847e13fdaa45e9a174cf9b61ddd11e@realtek.com/
[14] https://lore.kernel.org/linux-wireless/a03e3cfed3f44308a5cc3daa059656e1@realtek.com/
[15] https://lore.kernel.org/linux-wireless/6bf10c2afede4c30b6647a1f569cabc2@realtek.com/
[16] https://lore.kernel.org/linux-wireless/c5240acc91f842fe98b6fde43e1ab6b9@realtek.com/
[17] https://lore.kernel.org/linux-wireless/9c1aed32-9c2b-412e-aa0c-10bc4b1d2e8e@gmail.com/
[18] https://lore.kernel.org/linux-wireless/b7948be9c6dc40fd9b96865cf4e385f5@realtek.com/

Georg Müller (4):
  wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to
    priv
  wifi: rtl8xxxu: handle rate control per station for 8188e
  wifi: rtl8xxxu: update max report mac id on station add / remove for
    8188e chips
  wifi: rtl8xxxu: set macid in TX descriptor for 8188e

Mehmet Fide (5):
  wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
  wifi: rtl8xxxu: log an invalid 8188e TX report item at debug level
  wifi: rtl8xxxu: keep the 8188e beacon in the queue
  wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e
  wifi: rtl8xxxu: fix the maximum number of stations in AP mode

Shreyansh Khajanchi (1):
  wifi: rtl8xxxu: Enable AP mode for RTL8188EU

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 183 +++++++++++-------
 drivers/net/wireless/realtek/rtl8xxxu/core.c  | 101 ++++++----
 drivers/net/wireless/realtek/rtl8xxxu/regs.h  |   2 +
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  46 +++--
 4 files changed, 210 insertions(+), 122 deletions(-)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.56.0

