Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137825;
	b=0j8sUtHgvcoZOrHk5kcDxDJMCQu4I6FnGOvP4PlVedyoRpJwax9sjNx8EkhUIWa8JSzw
	 TvYjbtYY1ciC+sLQn2whTWZrkVMd9QNdGGbp2d4tIqNYif5Q5IB6Q4kg0XdTNMpkxHIzr
	 B6OgaduyNOQaNvMygPUmD70cxQ+eVNV6e4S/2kz1Q0j9Al32bb5Hi3K/1TDE8D8t64IEF
	 Ghrajobt0VxlGz5cSiHeXxEeCgBGXpL+VAj3zk5neSPR2HZHnwirvMVpZdDIYaHT9ABy5
	 pCrZFyUK1oA91+o+rcQF4pmeaUY+hjcbHJF1Y/uwB5ctZ69dBLH1efA1HzAoywpCjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
	b=vh2OjmNQqqIASflx0Zm08l4PdTR9td3deZTuarJjxXxtNxQOQJWbZfxjVHvNZQQ0j79u
	 e5+7udmEshsP30CvvR37KWpGliWFpuMnky3wK0M0T2jAQGOMyOnflzT3MmuIIWiiZP0kp
	 zwzpeSYz0sktVYQczXxoPw70/nU14fPPJ5VaCpLNMMXqTAC5dg4lzgvncW2482eF1lh5j
	 EmDfc1dGN4pxTBv/lmQ1fJeVKfFLZ2ira5jkax6Rdb9uKQem66AYuDzFBL7tOoGU6jkke
	 Ae3KmHO+bMaLhtftRwF6vt93VQVcWa1q7vBTwsdYgok032TeZtimsg9oQ/FJz1OPgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSNwNqS4;
	arc=none smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F04606A69A
	for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 18:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F04606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSNwNqS4
Received: by mail-oo2-f11.google.com with SMTP id 46e09a7af769-8667f7cff71so1203427a34.1
        for <linux-wireless@vger.kernel.org>; Thu, 24 Dec 2026 10:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137824; x=1798742624; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=QSNwNqS4+n9OubNzhhxWi23/oww4VItwJ7Lnb8mAl0XRoQC3PMKYHFspt7mi0q2I7R
         vLkQzVmZoaJE61jzHyHzsHN/T9fRH46He3EdTzmeJTe06hXzKIQfHi5AmtIHytX0/Kv/
         n05VVKmxH/blsz6zdO/zg3BR+xuzxHsN+oN07H5/R/euWasxSxwrU5QEUk1Qb6a9ykXZ
         xF06rmwJ6e6tINt5V7had++GxK+lzsdezEG+Nc8bn7vppIshUVJgMhBH+DK9NDJrXLlf
         s/HLkgCkPPKJVndBjJXaLV67n6bWCD6loxbOI48n7kLd9HXGiJB9Xr9ziQKVi4Lez+b0
         WEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137824; x=1798742624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=uMgON8HdVbpP76i5CdSuw3IlN7NwpxRFKD3i3C8epjlfzhJ8xgTxYJJ/Q4mN7WDu6D
         k8fJldwf2tPOcS6ehBuSlo7k48PFllLNMomNaBIqE220eY/ibsD19mzImyfuXxVt/jRN
         tepQBB10HcjOq4gL3BthGN9UAUs/BkTs2meuCFkuS+peerZcNEPWcTSUg7QlBUXy2YFg
         n/PNT5DDjg+5Kxbjipm9u/557kTm8m9wWgo3BlKtq5BQvbGjvOewPlE2Op3s/+rhUt96
         TqQVYrO93xC5BFva2FnMFx80vLQQ8PyYH/H6nLx9TPo3+hrNv3PWoRmiNAfdffJ48PZj
         vfzQ==
X-Gm-Message-State: AB4q+uFWUTJlXXpcm5rFIuNs/AQJb/r3kqsqzFSQvzZfxnq4BVtIS/av
	LCW+2gDK3VeXd99gLcmUUUVbqSDrp+/72tR+ox1hdBAnRrdkRwwt6W6r
X-Gm-Gg: AZFdTZeXqRzYj4kkFkJec+qIV77rG2JNNPXUExw6R47XSMj/Nkc5TtOVTXUvbsr7SlQ
	isw9actbqo5f42n4bBcvIMC/MYFbndZnHhTtFXcmdMRFRMV0AdNUiHi7X3jX5GgxMD5s0yGBCCA
	oGTz6P/YYNqN5mwVJHQ6ZnG6Htz7A/wM9/lJ4S3Tu4CIk+sfecIu92sC9rVgglx4T6sX7WuSy6Q
	wuray497aS3LOthQpOsYLpJfOhp+wYGs/M6wkTZOEfZKwPv4HLPQaakYLVcMLU+9VRCPa4ur3TC
	HIHCAmk9frQ4EpS/QozT1EzxBxQsLp/plfb6rdgCnuMtHYn3el42/0BoEjvO3fsCykVPrKTKNX5
	CQwi2mZqcC/RxQRVeX5Vdu69uR5o5SMjBJVLJQJNzxApBuJhi652BOwfWgxyc9ynHA9GegKVxpj
	UpiobVy2RfFJhPmEsizSzO73/JhoIYAGzmBxu6m6+Z3jFmbhpYJXIXaZYXLS3RQRbKIYUA3R+F6
	86Y4/A+17z0jWX3HPH5Pw/1eR83bn05NqFIYrEa4Q2cHzgxA1y/so86sajgLroMujK7z0hQ9v9M
	ViWP0APtYw/MfhyUtTEy11WsxiR4Qi0A9LnW9TIeAjv+UGdF/1x2mjG0apiSHWoljuLeD9BHa2M
	QtA==
X-Received: by 2002:a05:6830:264b:b0:866:7a1a:fd72 with SMTP id 46e09a7af769-86684003509mr8654452a34.11.1798137823779;
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:35 -0600
Subject: [PATCH v2 3/4] wifi: mt76: mt7615: keep the rate and stats works
 off a suspended chip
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
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-3-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=3696;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=3Oad8E4QxNIVFE6Qls51QsKpzYb1VAZ72vHJt5UAix0=;
 b=hoesa6UFI0tvB9m30Sosn0fDt13A5G9fC/qrc1/tlB7H8wbCy1ckszVEa95PdnQsNN+agSYse
 KHhZD7JgqGYAFS+iNt8u6eelnX9ZZbohPPOZXJrsN1LtKGWRS9BMxiy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
rate work and the SDIO stat worker can still send some. Each waits 20 s
with the driver mutex held, which blocks the resume. Skip both while
suspended, and clear the flag if the suspend or the resume fails, so that
they don't stay off.

Taking the mutex also wakes the chip up, so set pm.suspended on mt7663s
to prevent that, as mt7921s does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c     | 6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 4 ++++
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c | 6 ++++--
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index b79de84b80d5..afda931fe945 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1289,8 +1289,11 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
-	if (!mt7615_dev_running(dev))
+	if (!mt7615_dev_running(dev)) {
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
+		if (err < 0)
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
+	}
 
 	mt7615_mutex_release(dev);
 
@@ -1323,6 +1326,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
 		if (err < 0) {
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
 			mt7615_mutex_release(dev);
 			return err;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index c4806723892f..e5708a66af76 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,6 +201,8 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mdev->pm.suspended = true;
+
 	/* The TX worker would take the chip back from the firmware. */
 	mt76_worker_disable(&mdev->mt76.tx_worker);
 
@@ -230,6 +232,7 @@ static int mt7663s_suspend(struct device *dev)
 
 restore_tx_worker:
 	mt76_worker_enable(&mdev->mt76.tx_worker);
+	mdev->pm.suspended = false;
 
 	return err;
 }
@@ -246,6 +249,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mdev->pm.suspended = false;
 	if (err)
 		return err;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
index 9525d8062b44..7187535e2686 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
@@ -146,7 +146,8 @@ static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 		list_del(&wrd->node);
 
 		mt7615_mutex_acquire(dev);
-		mt7663_usb_sdio_set_rates(dev, wrd);
+		if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+			mt7663_usb_sdio_set_rates(dev, wrd);
 		mt7615_mutex_release(dev);
 
 		kfree(wrd);
@@ -158,7 +159,8 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev *mdev, u8 *update)
 	struct mt7615_dev *dev = container_of(mdev, struct mt7615_dev, mt76);
 
 	mt7615_mutex_acquire(dev);
-	mt7615_mac_sta_poll(dev);
+	if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+		mt7615_mac_sta_poll(dev);
 	mt7615_mutex_release(dev);
 
 	return false;

-- 
2.56.1

