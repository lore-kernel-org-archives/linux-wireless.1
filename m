Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919138;
	b=d+PmRnsgtpMiF1f9FhmR+w5os7hdAUBPPJsTJgzn5ektDrRsf0K+dzfLfG5qzqNPavCF
	 Qwp+Ba1cuTmcdXt8CQaQl9ugJZ8pxjw8D88VU7foTFxLBfX0f0G59NNusT/UkYHAkppFw
	 iNd/LhAg6BgC1oYEw5JYXdGskUmLeelXlCUNDTihE6w+xtJcPnZiX/SmM4WpCm/weHxYt
	 Y5zSlkESal/oVy12mc+tyUlqcPT2kquOqbMXp8AmNH/ZAdkpsfRQst5fVfvYwZDXkSnLv
	 7v2ryX/S/bJrNtqSM9LH433ypuJlJAxmelTP1v6TZ/o1ryyknU2nsV47HCfiGe/73zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=W6nSZhm0sd0oDM+g4z0/H0TgNwDxvSWR2zAaIeIkshg=;
	b=vUygcLdrF3kL5RsDJzF5EUfZ+tn9Mmc4RE56E4vaR6SRlaxaNzidCFKnZAwCtpqrCF22
	 SLTicK0An7o3P+6OP1vMn6Lg/j/Dme1w3tGtuNxDYGTIXyxoB954VA+Gr+MsaDMbQqMAX
	 SMV61FuK5vd7vuo6J+j72Dd2W1/hpBpaGJ/JxJQddQIKyN3VO76PFk4oZP+Tnlv7MvgPa
	 KmLj8TRKFLv52cULvXO0sRJHA+pJ5vADnpmbohXH/vQ7eTqF0xAoQrqArmQ6BhYApv8TN
	 Z+6J8sPxgUq8aLf9hZflK0wmkyL3RCj5YOOzergVTrtC9UItzx+23svI5NMurvpVx1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qtn7V54I;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3597D606A31A
	for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 16:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3597D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qtn7V54I
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1666508f8f.0
        for <linux-wireless@vger.kernel.org>; Thu, 10 Dec 2026 08:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796919137; x=1797523937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6nSZhm0sd0oDM+g4z0/H0TgNwDxvSWR2zAaIeIkshg=;
        b=Qtn7V54Ioi/f3tbGH31KceCK6HeWE4kJt/BGQN/3s/FwsBHHM9ITEfyeDU2G1Nc71n
         ZIBKXdG43MarKrrAJwcE8Q1ut9l1L/MaEOXBzETrgr9Cmm9b9HNExIMppGbRqkYNS48w
         9ba5sSNHz9rtnh173XfBdhsSL3SSHJwjSdNXAa5KjwYUwOxy+M9h+Lu202RMEbn6ObwY
         vFoSxwtTLE/kKYxsKM77m1v3Ca3Zsmttiyl+Hf8R7Z0nmZ6AaautfDDcvZ6OtFirQbGH
         BhRBnhanwuaz9e3pkXpvc744/2lzD+xiHp/AFDY5ubj17rEGFUKfIh+1mUI//SzPeAKw
         sukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919137; x=1797523937;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6nSZhm0sd0oDM+g4z0/H0TgNwDxvSWR2zAaIeIkshg=;
        b=lP7T98Cw0oUWLqZFNHvP3fyRNHPpOvMng0Jh4hGgK7qwJsIowFqmvi66NkXoHHOnb1
         1wfVHPGKOG6pMifrPLjbUMwPnqSqx0iOyRUy3eQrcpucnSAgNJyjKU/jajzznxVBe40x
         G6C0vNOwMpSEcE0AiXLbJ5dXH8RHnLQ11okHLoBxN3BnW0NMDvrSkeDJmI1z3gr0+x7b
         Fy8y6GS/xR6v0Kpx1+e8S36qymUUvgn60ceoN7aqdISZH/7Zd0v001U5mg6uvCPqegcT
         jO27vp2eZbJyI2lymq210aPT87plWPadDeY175Jsj/4EK/3DSQDGkLKcy9iv8WFq8DHo
         W84Q==
X-Forwarded-Encrypted: i=1; AL+hErH/BqVcYM7+6vk+vDa6uETtA8m4CnW8uEx8FSehqIM08xxdfU+//9IiOQimFYAo6vmCMl6yia+kC7TdOmOiUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6U4zL9HzDuCaYBbj4Xqk7jeTsuOyoXk5tyh6fih/XivSijAVr
	Y8VgAGtLM6v4FVszEVbIhW7StX4yiywOHtuLORzAFyxt17hYF2FbnsFsiw2SjUMq
X-Gm-Gg: AZFdTZdhXg6dGJI2+I/l/2rCKV4X0ryw7X4ngQ7U7mko9DRA58sqNjsO0Tn5sLDef4H
	i88Waxg9ObZrh7v7dKZgPWXT8BkQGva6vJtSpMuyFikhM4HuV+yVi37RCi1JNI+J1qz6S4r/l22
	IK+xO2NmHBzAVJ648P8gnOn1g9C9ja/B9N2Ud90zEspzbSVJ76Pslpdt3ajdrDNSpOr0FIz2og/
	3QK5D+LlEkRDbdQtx7akpo7wWtRK2ttm9LM98sdkIXDAKd7UanWypzxqRghsFjts/5HwWRsRJ2n
	ZkAjKOxIu9vDti3hog+QuS6LyO0feiyuVhP57QAyLjUa8JeEMjEq0xZ2u6jNdjoeGJ8aggPpcrG
	yt4BJ250sX5Qldw0fJg/ehf7fPcVXRWwx0MkbOQFiPygDR9QfNCkKn5FcWkC9fD5DEnJzLh7JFy
	Uy0GUSJb8oe8K0Uf1yH5GSXHAklkBBgZ0wjQRGqGLCWFyIhhylsJwlpPaexoj0kDNF0MVAs40XV
	r+vQyrjCALBfzwOFcbwJYtPf9HfeUfNzSIYDwdnQa2RM0pTfAE6ijBAMC7ZhxLal7WZUYZ9atdJ
	XaRdYOy+GdImpOaBhj9VkfllbGWfu/zxSmApQvgS4lXJZRO8Sa34xr5V
X-Received: by 2002:a05:600c:699a:b0:4bc:1c3e:c345 with SMTP id 5b1f17b1804b1-4bc1c5d7632mr46122625e9.22.1796919136388;
        Thu, 10 Dec 2026 08:12:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4b7508sm59461645e9.8.2026.12.10.08.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:12:15 -0800 (PST)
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
	linux-wireless@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v5 0/9] wifi: rtl8xxxu: implement AP mode for 8188EU
Date: Thu, 10 Dec 2026 17:12:05 +0100
Message-ID: <20261210161214.3325378-1-mehmet.fide@gmail.com>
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

Tested on rtw-next with lockdep and kmemleak, with an RTL8188EU
(7392:b811) as a WPA2 hostapd AP: ten stations pinged at once without
loss, and none dropped in 30 minutes under TCP load. Patch 2 touches
every chip: two RTL8192EU and an RTL8723BU behave as without the series.

Known limits: rtl8xxxu has no DIG, so the 8188e keeps its initial gain
at 0x1e and loses received frames, in station mode too. A DIG for the
8188e will follow as a separate series. On channel 11 the 8188e loses
most frames, as a station too and without this series. A station in
power save misses unicast frames in some runs, as it does with an
RTL8192EU AP on rtw-next.

Changes in v5:
- PATCH instead of RFC; Mehmet took the series over from Georg
- new 2: pass the station to update_rate_mask, report_rssi and fill_txdesc
- 3: ra_info per station, own TX report item per station (Ping-Ke [5])
- 3: group addressed data at 1 Mbit/s instead of the rate of mac id 0
- 4: one rtl8xxxu_update_max_ra_report(), no mac id range check (Ping-Ke [6])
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

Georg Müller (4):
  wifi: rtl8xxxu: move dynamic_tx_rpt_timing_counter from ra_info to
    priv
  wifi: rtl8xxxu: handle rate control per station for 8188e
  wifi: rtl8xxxu: update max report mac id on station add / remove for
    8188e chips
  wifi: rtl8xxxu: set macid in TX descriptor for 8188e

Mehmet Fide (4):
  wifi: rtl8xxxu: pass the station to the rate and TX descriptor hooks
  wifi: rtl8xxxu: warn about an invalid 8188e TX report only in station
    mode
  wifi: rtl8xxxu: keep the 8188e beacon in the queue
  wifi: rtl8xxxu: use the vendor TBTT hold time on the 8188e

Shreyansh Khajanchi (1):
  wifi: rtl8xxxu: Enable AP mode for RTL8188EU

 drivers/net/wireless/realtek/rtl8xxxu/8188e.c | 170 +++++++++++-------
 drivers/net/wireless/realtek/rtl8xxxu/core.c  |  90 +++++++---
 .../net/wireless/realtek/rtl8xxxu/rtl8xxxu.h  |  35 ++--
 3 files changed, 188 insertions(+), 107 deletions(-)


base-commit: d366bccd01cdf2c712a046a55a75b3227b3ec298
-- 
2.56.0

