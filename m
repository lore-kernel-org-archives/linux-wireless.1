Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658212;
	b=4BZVyhoZpuEQ16NXk2PfqZOL/2JDaOYB9arU08YFj8PG0eCyB8KUgaJQItMsaGexOrrI
	 LnhuhrIXXC09daFVI+Y3HTxrbHjpZnqTnoSEpeNWW3Ufk/9t33i8qfStw2HDoZkzed1Ab
	 SusZixOVBLWPQKfrYefS7CghLmtr9PenqCMkOBMTjzT/ShaIxTEzkSGZ2WCwpiVhhoj2Q
	 ujiRNQ/QwLWQInGwo2tkxA/hzoTp3BC9wJFpRN6fTuQ29elnjKW7xn7FP2g7sQjRPqjfg
	 hIdcLmKU3+iHM3vDkSi//5uglkdi8AVU9tYZjJx1Rgmng4tyGp8YPO/mg3kfRetkdHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=;
	b=04EMDFSloqfPN/x6qwWcQJyeyt1c7tYxUT51L7gQEmGhZ31gZ55aBdZ/HXrhd2zC26Ej
	 zhu8deSMmRqpoLIkrfNGlsggvJy/jHG7Lb7YCOVYIurxV/+ntb+RiacBMrL2iL7E8pGUR
	 RQhACX//98ZkkHOcJU0m8L525V7RgExzaA1z2ciaN5T2Sg2LOkRC9+wRyNOifWFUu+JF4
	 cTWUcaiuPrC1TIjZVNLfBEcDEIe7S2b9XFjjHB3hIZ+DXMdJ4xRcnQLY44bsQaDnTQ+BQ
	 xfhKBjpSOLey1Ss4hAOVnp0JDDoXGKPxEqGEtAeMfqpPKGpijK1DQJjaL3+MFHHvxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUDY4oPP;
	arc=none smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961FA606A691
	for <linux-wireless@vger.kernel.org>; Sat, 19 Dec 2026 05:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 961FA606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUDY4oPP
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso725916eaf.1
        for <linux-wireless@vger.kernel.org>; Fri, 18 Dec 2026 21:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658210; x=1798263010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=;
        b=HUDY4oPPsGEdFuWPqwEU5hn/kzENYNyaaFLLVit8u576Jd7YGwC3G0WJki1DGIVTdN
         OD4SqBbDhhO+S1HlFC9+YybylWOEA71SNOeKtuQiH5QQxpAY5g5WI8FeABQFig9wgmBv
         Qvfzv5+r6kyaxkCSXkpgWr2PT01r0Dvn3i4sURwYMdWO7JXxNOoIOWARnXcQlv85fK9o
         hEgAfb1plXOy1IZf2tySkxbmwMI8R8dpm2NPPQvdxGrHzjuGkI+F/XjxP319WzrgfKor
         t1ALr4BHClHbiRrGSCVis0Ep9bbng4Cu4REDfyKT8MDaVst/81u2TuJpW3w+1yUfNIdG
         Drcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658210; x=1798263010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTbmcNqxm25RnJHwwQXO0dSr8GxxqWERUtZPdq3BRVI=;
        b=fyRPaN9WNhUK1HMu0NiAJdaiP5emUqXEhENfaX07gF2tBqohUKfsRds4DYmQSFEww1
         kpTody5c9iqe+SC4MjMnnnLonlbgUc574CtXFYD6IOgxuFn094Bz9NnhV+PX2VsV1ksi
         Dyv67J2xA+or8vT/fkAwbu2+mJD8sKa0B03S3fh1B8rrnd8nbfZMFgSN/GpQDHu1psVn
         JoUx68D32lHnRIz04Ta7LIIen4hIc9nrnImYAsZN9Vi3y9Rndh0WR6g1Gzl5pYZtYBmd
         SyRCK62ZHiR4IBd44nT9rSeddg6+3ZKb8VVu8YT5z37aQg2/wqLao0ZYqEqVaegxRoWN
         UReA==
X-Gm-Message-State: AB4q+uFXilsBZ/1wtFCJ3qG7zBz2BwfQOi4OHK2Wpzbtlp2VtmKkCFfm
	tW5ZrKJtLzNzZoQJ70u0Sw2II7MvEvE16p+ofJKrmLGXjEmtxwGU9NQK
X-Gm-Gg: AZFdTZdFBLw52T+bTh+xNq54CUmAf3qhE+lToL9kgpXBRSM7NzDu5tAhZuB3HFL1Leu
	NdBbwNj5xUmoXo0nIu2vfJyoIBfRCSITslUMMkSt5+a2eHbK0poBzCOrVGX8354ffQwYOLGdA86
	+9LSkbfhv+R2JUly50HTtVGFMty1+IwjzDSw/OBl1yCjk3y9eJ3iuSBnCe+Kch6Tu4sXMdIWnOB
	qdACNn0qZj5uo5Bcjt5ZWety5RFUz9dhPB43t50chEORJ6mKn5oukKKrLprwx5az5tPAv1W005Z
	0I9+PSdrcJ1FuApE7L5eKw4wgWr0ToUxx9CqvwWS6gQNpfNXU7n8J/f5/kaoV5iBp79j4hfmgWW
	4BNLd05m8sw6uMUWMBGDnpXKTZzDQ8q7kXcMIHajCes/LxDD/tWAQilJDVl8jzroMzigTzILwtm
	wHuC54q4vMHocj37NJVjFfBcGqnASl2kpoMQTB1r9fFCb7RYhoJBr9UZyWmDccplfwA53kaxlnZ
	9cIeTU82QdpMsy9iZXIafL63e449pZY8z6tNAsI2oCm55V9x9sYfofcTbh3roXB9Zs8XHYkxEPz
	ysXw/11itLwAPgqaIaaFxXK2em5iWneoST5MgP5zyv/xZFc=
X-Received: by 2002:a4a:e907:0:b0:71a:17b:11e0 with SMTP id 006d021491bc7-72edf2c8a85mr310644eaf.42.1797658210634;
        Fri, 18 Dec 2026 21:30:10 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:10 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:59 -0600
Subject: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works off
 a suspended chip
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
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=3112;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=Zjb5iSQnP0G6WKzD8ParRo/U4aCt1pfkIaSZOM3r8DU=;
 b=XPCdc4qTQWW+zwMuYnjsgAwKIVeOBij3buIhVHpO7FHKCVZslLAZ+0JjlkG0bGzdJu5TZRSpB
 NuRBDakSfgYBtik+eJPDDEha5EP/N0yZTkrPCyZ0rUlUbET3FwegCyo
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
rate work and the SDIO stat worker can still send some. Each waits 20 s
with the driver mutex held, which blocks the resume. Skip both while
suspended, and clear the flag if the suspend or the resume fails, so that
they don't stay off.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
 .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++++----
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..f6b92022937c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1288,6 +1288,9 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
 	if (!mt7615_dev_running(dev))
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
 
+	if (err < 0)
+		clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
+
 	mt7615_mutex_release(dev);
 
 	return err;
@@ -1319,6 +1322,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
 		if (err < 0) {
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
 			mt7615_mutex_release(dev);
 			return err;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
index 9525d8062b44..2a838eb30dcb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
@@ -128,6 +128,11 @@ static int mt7663_usb_sdio_set_rates(struct mt7615_dev *dev,
 	return 0;
 }
 
+static bool mt7663_usb_sdio_suspended(struct mt7615_dev *dev)
+{
+	return test_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+}
+
 static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 {
 	struct mt7615_wtbl_rate_desc *wrd, *wrd_next;
@@ -145,9 +150,13 @@ static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 	list_for_each_entry_safe(wrd, wrd_next, &wrd_list, node) {
 		list_del(&wrd->node);
 
-		mt7615_mutex_acquire(dev);
-		mt7663_usb_sdio_set_rates(dev, wrd);
-		mt7615_mutex_release(dev);
+		/* MT76_STATE_SUSPEND changes under the mutex: check it again. */
+		if (!mt7663_usb_sdio_suspended(dev)) {
+			mt7615_mutex_acquire(dev);
+			if (!mt7663_usb_sdio_suspended(dev))
+				mt7663_usb_sdio_set_rates(dev, wrd);
+			mt7615_mutex_release(dev);
+		}
 
 		kfree(wrd);
 	}
@@ -157,8 +166,12 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev *mdev, u8 *update)
 {
 	struct mt7615_dev *dev = container_of(mdev, struct mt7615_dev, mt76);
 
+	if (mt7663_usb_sdio_suspended(dev))
+		return false;
+
 	mt7615_mutex_acquire(dev);
-	mt7615_mac_sta_poll(dev);
+	if (!mt7663_usb_sdio_suspended(dev))
+		mt7615_mac_sta_poll(dev);
 	mt7615_mutex_release(dev);
 
 	return false;

-- 
2.56.1

