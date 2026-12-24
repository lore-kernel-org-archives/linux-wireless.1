Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137823;
	b=RFaR11nsmpqt+hEXVqH7OcfRwOLGayFXLBq+ts+XGEg6ziL2llZ8qMVfg39xQniDyXz8
	 DYomxzzJHBcS9Fh7EcIesC7yOgofd9dDBSqRLbaXYmwIv4KNELj5Z3J4zaF4QwnTZECNk
	 uiGH6q4+0IvnZpIqtni+bFe3gj8De4qzthz9eSe6TG8utYMbTwtqVi+ABrjNpWbPWT4rJ
	 /Nh5O7qb6qo2Nv+GwZvoXs/JlMKekYSmYHVC2VLj0omDevrWCczkqou1RjunTg+aBU+M1
	 1897ttvf29VBCuuSjoO0rCFZQVSj0zcgQYUQjHfrnBRPBuCchjE59yJTCrn1x5l4mMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
	b=nLBoFYsYmXqc9dYd1rleJooJYPiI5M3juWQQ4SgkmR+mQJ62UNWiym71mz4OuDMEPRy/
	 vwA5eZB6rdOpcPPSl+uGsivg/6qhR6MKVG32GWSt2Lu646bQKM+g5JnaG2Q5FBRGjqoP7
	 Y1zI/Skx568JvkyY8Sp3sEyen9l003kF92LB69UjXf+sZPZnXOHpYthDy9jh/jC/Nq22i
	 XIP0Zw+Cbxi+/4zh7ZO53USBIgTtF1VPhtGDznd1Wtl0ludxDgmDr4fQtaoSf2g5nqLP3
	 GL8Ra0PY80RCQ7+Iwnq+0FSmYxYfFs5WlfLcbSG+vCEN2jSg7umqPy8m9nsoQ2rV/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Id1zm8Pa;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A73D606A696
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A73D606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Id1zm8Pa
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso1490628a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137822; x=1798742622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=Id1zm8Pa/NNPFwwrCvPhWgytqWojXYVEmgO+/9hSSa7ADNKfHnMh+wALnl4Cdjva20
         cUY0cv22RvcPjzJ92K08xyc3g/WHGZ9mgXKLAcdrfQ8RN+6d/xB6ujP/R1+uDxxbmSgv
         a8CU3OMhgLlk29olfljem1Nep6bdEeE4O7uFCN5H65pNVgmL0wb2a7ngUm5kpyjeCuXr
         /9UjWcgqoDA5H9iQ3QvSv7Au/9mTUPy7xLNyAe+o2dCQf+Qi6ad3J3Pk40ZOiUq3ro5o
         rwFOPg4LyaVeNJWuzSc+soct/69xJJNn3SK8qM6T4rIyg3D8uYwYSd0Rlai5zmQ9CNMa
         ns/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137822; x=1798742622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=mTpWPiiYiyEM4XaJBWAwFiMDJ0DGaoWnvqTAZx4eGHCQlI84eOIL6ipzBVMJoez6LQ
         KpBEniiYeMZxljxL4SyFP6IQTEw3faNYhWrwFlBbf2FJedjC0TCT2wjTv8IslyYYA2EX
         IMezSKJ8g63wDUF+YQzWZ283pxuJP7ln8XvBKKLPd34wlALSLqfKI9iDtrbR0ESalZ3g
         0jWIbf9ffOhMp8bRysbETo9nlErk6EYQDIN79EbqUoVPLvC19Z4lALrdw0cUDFmFkUDl
         3+q+lSpD3SdaxMsM46RQZ+1yi7E149HaCyxvozIna252OtivRc92h6MRd0oPSmK9pP1F
         qBtw==
X-Gm-Message-State: AB4q+uEwPiZVuRTsKfcrLTAsEwkpp/4Sk8Hq7HHntWX6M0vXf38XC67a
	/NM41gyxnBaZvroN03/ZZlrELtDPFk8Vp8Fc8Lrr3MAQRiSAiIhEGd2I
X-Gm-Gg: AZFdTZcLc2xN9TLVojMgRs6EBkd64f/kFALmjwGkzVaEwCE19rDXQq4UoFbRp04dZez
	8W9HyBAdcSprKv1muU1sAUf1fXdi0sTzaUh1DoPB9FJrQI7sZzR9Twik9Ovcdhq5wzlGZNSdVAe
	YIC7ocaEIPpbyPip7MPg88eDfMrqWFtKF2T96uWp+6u8mdwz0Ksp4YewTft4VxofRT8hobVq2S+
	gulqz1LTxvLxFXP6AzsGAFNdFiwfMG8jvQknWdnyvoVFd5Q49Sgz7+XxKmYwZIp0Zp9YQs5hBBq
	KcsiNdIvnBfb5Ys+RqM4w1ul572oFR7ECGtKhc8XDhzpTYfdRlGLfVcYAWFiAUteDTPkBJkzxI3
	1YSRW9VhRLMJ6lTenX0VEnyRj9MgBBRo6M0X3T7LyueTLqMQIfPpZpir7iKiEHxl1NUSnnQvyFV
	ScfYeaxqBJZAcJQdY1LJo29LubJ5t7mZq+PMSGUiAp9NEy2Gm8lVQKTvlD1gdssgzveJReIMIJo
	LdiSFH3MSmlSkKflAPU5SAHkx6p+mrbEExgY+QhT6GDifNPpapg7pxfKtVggFoE9YZ7+dFRmLMp
	USY1BB90Sz6Z8OzothFKCCkmcvBacCGKPfuu/e9+zK4eClfbsA7xJiIW
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr8367697a34.5.1798137822263;
        Thu, 24 Dec 2026 10:43:42 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:41 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:34 -0600
Subject: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=2164;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=CS0E25tj0qZPEjtbXNIhf0HA6BHkeBLTZ7Q31PhuuZg=;
 b=1MDA1TJak5wuaaMsDsnTXvH/BVx5b8Lc4MX9CptTZVlnzmZopC6/NGUkxBa5xmkls/mwOJN7h
 64QRvCiIAY/B0zdGTt+T0x4Eky6ANTOJQYLutTiQ4w9hSxFO1Cpt5sy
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
index 51cfd5951cc5..c4806723892f 100644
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
@@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);

-- 
2.56.1

