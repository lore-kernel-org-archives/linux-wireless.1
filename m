Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658209;
	b=SbFH1eRwX8wbqacI0zPHMZSLHzAY9DobwOiHwNm9J4NbjX2lfTFVTGrEdmBdI0Oa+0X+
	 eXTd1FrFez6NybnCMgr+zd8DV4kB2KQ55USWHnDvIXiKCS5bavxHYSI2kDzDppZsQGzLg
	 jfbOTdnZhlfHpWGaAbqp2TgwthBSjG5bsjL62c91a1xwTNJ1lRmBOTQgMF5o11T84EQgB
	 pa/zDDEL1RzaevPdmsv2Xkh6oRbP6NwQKfHnR1hRecmLUV//S6AH8G9GqQxd7F9iNrNd0
	 T7LYj7SVfvcixzmcWG7vJvR8dC+ffKtyaXfJ6ji1cQJu+cOv16pltwJl6tHb6qpebjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
	b=UFQxaRzuSo4GuMAYtxpIVDzvcBA6AhAb0+wB+UdUa7rITyo9tRC+vddr46eM8hqU7Twu
	 58p7acs6UTaQa2sW/n+5BVQnEt7lq64VxAZBpxWOynbUBQa1e2mxczEGIQRQM0jVxX8A0
	 7lFurB8EpIwM1TQzaNGwd3HbWegSGVUus7JgpS/DpHMCcbMuksbEzQBrHi0zebW14NnNS
	 JcaOwLJ553+gjPbDJb0KUcJYieGQLnc2qgD1uhQ1Lj4KUE/7rL/89f7tH0kILBPEfkkfO
	 sd2kwQAYwSTK4eEpdMgT+Sw/Ou+N0yYs+0jb3LcRW+H7/vZ9iw7CErdFFxqyBHUbdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoGirXx;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D991606A687
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 05:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D991606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whoGirXx
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so863484eaf.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658208; x=1798263008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=whoGirXxz9EQVnWN/vwDfKKCHddrtUpsImtknH1E3hZU1d62K+PriaDWbfNEXUkRVx
         vcXZQVCY7IzGNyiQkSqKRMw3oHe1tDgdhnbg/ln5BRwMRogqy8t+n0tHq+cbMaT9AKBm
         NPnCtWe78x2BBIdi2g+R5ZL79WYnxURG1CiSpVD9rKEYylx2qspNJkpTnI/73mh1OG8j
         myY0x9mUWtglQXBk6fBCRtQJItzoVUX7+N09HAMuZP5RZRApHA1Is/MYi0CFMMEhXR6s
         tWzqZZR1aeIEUtgdedlUyfIBJwcVsxtVxeJJR2E+f9MHGuRfxeKv06DZ/hlh6BcVLvUe
         LYpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658208; x=1798263008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=0kPofNGgjG/cVT7IeSBbREE6Ei7esg/nAB6fVAMrmxPXLDt2l5oIwBQorgSDR95OqD
         IAPX0swtS5EPj9W15NrCk9YeX0wXnlRX2XN5vg+SYnxfYnRvhWQEGs9akSc1z4YCbb+H
         zshpldwWUnoG/Bp64/IYnxXQdxRaQdTP3nmVl+iFC0uWlYknD+mBSf6+rF34nTmAHr6f
         mMNK/KpdsR0xWZ11elFlG+YBPsCgZBr0faCEJ18+AeYTIdQNzR82lwpc/EYW4xa1gsL4
         XYsEVJJF65jfRz+nLZrblllSF3GgIYPShCNU6qiA/8CimMbUIx79bZQEfnMYsUUJdmMo
         strg==
X-Gm-Message-State: AB4q+uF7N/zM95jfsucR3Qea5QBpYj01HFI3KbyGh2y1sT59ABFjjQ5B
	va5T2FGIIQ59ovpWhyrAlV22OGNnc0JRL0mKwTU9H/zUZEqh8yuok6Dd
X-Gm-Gg: AZFdTZenJhPIObCAPpgXUPHVLtCbebZoeDsf/dadjD6uLScXlwNALX1ZT6Y/xB5ZxW5
	paKAXYqqn4Rci4Hm98k9YYgsvlaxLnWKLTNglI3s44AQgbgdPb9AIIvOdSyfFr+nzinwhvSwFtj
	DetR/G3SGZ4sBUuTDrk1SH4hjSB+ivj5Svzdqdi+GYNdWhaFXTWHiqMPvXHClSWICoxmJOn+CNV
	7vW7R8ZFEZnqdjUBJM4fcGni89eCA/0iYA39LQRItmXwKWVHd5eshZ8rd0WnuSZm8W5ZSjOha3P
	ZISNUmoP5jK00Iy5ie/6S3c0mACb7mWvkMbRI3hp7wmjU2utc18jd2qSvrXmArjacLCTiMDmY1d
	Et9Hei25b6CZvMGFw+0Z1q2nXOA4mBDFEKqq9R6p5JrUJb0at4EtqCIUDBCmQ5ghGTwrLM/a/ZO
	8MhxSKyoTho1BJHY/n6sKN+9dEFU6khBjyoeXnssOJwKYk5OEIAWn5madycBWexcUdc54NZF9JL
	bdLygHkGbzXiM8ZhK2NITrQek02QuPrIZMnje1jv8MBqw5qyvmMBRh4QprOOW+McQPjHa/dq/QY
	kJ7R8SQ/T9zXzsuZLcf31fEt9jdRIO1aY1KnsX2vdBtyLg==
X-Received: by 2002:a05:6820:1356:b0:71a:e7ba:8aef with SMTP id 006d021491bc7-72ebd12d446mr398410eaf.13.1797658208576;
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:58 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across suspend
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=2062;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=IVZlCbmujJGQqUuAcJaehYMvnLIig3+M9MhUx9M8p3E=;
 b=JttQUdY83oZgcSMvNPEioJyZ3L9x6N2UCRLCJGc8my8opPVdVxc+ky2MyFTEf5Uzzw+oVPc7P
 +42ldA6kbhKAZ8YvIJfSlLkt5iUPuxlvW/z4cD9QucS1Hxd0uzUpZKS
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

During a WoWLAN suspend the TX worker keeps running and takes the chip
back from the firmware. Every MCU command in mt7615_resume() then times
out after 20 s, and the resume hangs. Park the worker across suspend, as
the mt7615 PCIe driver does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 51cfd5951cc5..3b40c4be089b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	/* The TX worker would take the chip back from the firmware. */
+	mt76_worker_disable(&mdev->mt76.tx_worker);
+
 	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
 	    mt7615_firmware_offload(mdev)) {
-		int err;
-
 		err = mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
 		if (err < 0)
-			return err;
+			goto restore_tx_worker;
 	}
 
 	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
 
 	err = mt7615_mcu_set_fw_ctrl(mdev);
 	if (err)
-		return err;
+		goto restore_tx_worker;
 
 	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
@@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
 	mt76_tx_status_check(&mdev->mt76, true);
 
 	return 0;
+
+restore_tx_worker:
+	mt76_worker_enable(&mdev->mt76.tx_worker);
+
+	return err;
 }
 
 static int mt7663s_resume(struct device *dev)
@@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	if (err)
 		return err;
 

-- 
2.56.1

