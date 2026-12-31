Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798750006;
	b=bDSjI+wx+GkMsj5oHadgGx6yox2g63/xWtAMdkO5Qm4uugTxi3tCBojemDyDRwUKqN0w
	 JBl5F41EXEnPPXzRkcX66y40eM2lrf7GUAPEtR1RxTidoxw/EBKeCLdw3gAjJe0xmzHSq
	 pGUr9ZtrahYA8SEVkTHhrBdha0nr+djkObBYmEkNIDnekCRLcqhPCg80wCzSyzwFYjM3V
	 YP1A2rXy1FBXG7nLpKdrFLWtBLiYWL6sP8Ck+0EH6itzOf9GluAlk6Kdqykn5qMOU1Bqi
	 Tf07kGO263tVEDs3P2t6dqBc19UCByyrC3mUblKQTDILr/EqoU3pmLAqzrFfdAyU7/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798750006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mvOqNqCdoFjDSFaloYldr19X67obemiC/QwGEAJ/vbw=;
	b=BGFk/hDQ7VJJb9wIdWKfU23ZkhPah9owleDqURxkB/1Y1nFFLa2gjg4WVp12+el+hBYv
	 UArF1PMBN5DBeEiqwOp8EJ7juoBONuDrnbPIPJY6HM+WG3VRIR4qW7itWfpd5ZW/hIefe
	 hqcBkdXyE31PzpkuZXYvRgXNCxQ31Sjymdlo4jFYMncDTwVdLb2Vlzp3WseC6hI82oPLZ
	 43tC0NgE0v2hnhbP5j1VpBC49Wg4b5yB4x8p20zk4Ir54B2wAu0ozp5jSKzMH/T+kfeE1
	 kL5QfIJmK3Ju0d3GSsjvHaDcmeeiQZsuNtLxuLCtEaeexS0oa+MU/g+VtWyS3d7E9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=justthetip.ca;
	spf=pass smtp.mailfrom=justthetip.ca;
	dkim=pass header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=TOzIPnjq;
	arc=none smtp.remote-ip=95.215.58.28
Received: from out-28.mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE24606A684
	for <linux-wireless@vger.kernel.org>; Thu, 31 Dec 2026 20:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE24606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=justthetip.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=TOzIPnjq
X-Envelope-To: linux-wireless@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gztUuUV6A2bEU8NGqjd1BqzUrJhPx4OLawdwIRGazUM=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798750003; v=1; x=1799354803;
 b=TOzIPnjq8ZP9WO2Db1rSZUkr9iqQJ61B3Iy4pFS2iyugMVu/0KRens3lRxvBdqNxE21CVtEF
 lIttVIY+XWAy/p/cPJC6RAcTe5OEVEaXl7J0c2mAU37e/3aoqAN+gmtF8Q+NakouG6UZVIqxU6b
 ac6Q3V7Cyw9b9ttRPDiZIuZfYHSCffG3FlbBg07zureu4WsAbOpT5V+BfSQWMTAZ1/5e7pD2Aci
 JrKFhzKpSFLnu7Aj+Dp0FjGSoex3zEc7fZ52LAEDVx3SmUBUMYOKrHPPu4nF9hDqwSLLrQliSSw
 PsCcEd4Cud0Qw0X1JI7PNGEu4e4bENVwt0gC4rkIgMBIg==
X-Envelope-To: linux-wireless@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e562414e2567f0c;
	Thu, 31 Dec 2026 20:46:43 +0000
X-Mizu-Trace-ID: 5e562414e2567f0c
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com
Cc: shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	albecken@mtu.edu,
	martin@rfdeck.de,
	rob@blue-wave.net,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76] wifi: mt76: connac: set a retry limit so injected rates are used
Date: Thu, 31 Dec 2026 13:46:38 -0700
Message-ID: <20261231204638.29502-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-wireless@vger.kernel.org
List-Id: <linux-wireless.vger.kernel.org>
List-Post: <mailto:linux-wireless@vger.kernel.org>
List-Help: <mailto:linux-wireless+help@vger.kernel.org>
List-Subscribe: <mailto:linux-wireless+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-wireless+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-wireless+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Legacy rates on injected frames are ignored, and so is any rate on an
injected unicast data frame. Both are only used when the frame has a retry
count, which mac80211 caps at the driver's retry limit. mt7915 and mt7921
never set that limit, so the count is always zero.

Set it to one, as mt76x02 does.

Fixes: 3ac989084414 ("wifi: mt76: connac: honour an injected legacy rate")
Fixes: 77ecf4cdb32e ("wifi: mt76: connac: send an injected unicast frame at its injected rate")
Signed-off-by: Devin Wittmayer <lucid_duck@justthetip.ca>
---
Tested on an MT7921AU at USB 2.0 and 3.0, and on an MT7922 PCIe card.
Before, legacy rates all went out at 1 or 6 Mbit/s and nothing heard the
unicast data frames on 5 GHz. Now both go out as asked, and normal traffic
is just as fast.

I don't have an mt7915, so that half is only build tested.

The count check is worth keeping. It also keeps out test mode frames that
carry no rate, which I had missed.

This works with or without Rob's patch from today.

Thanks for taking the series!

 drivers/net/wireless/mediatek/mt76/mt7915/init.c | 1 +
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/init.c b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
index 4b3bf2648d3d..8476e7dbef24 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
@@ -409,6 +409,7 @@ mt7915_init_wiphy(struct mt7915_phy *phy)
 	struct mt7915_dev *dev = phy->dev;
 
 	hw->queues = 4;
+	hw->max_rate_tries = 1;
 	hw->max_rx_aggregation_subframes = IEEE80211_MAX_AMPDU_BUF_HE;
 	hw->max_tx_aggregation_subframes = IEEE80211_MAX_AMPDU_BUF_HE;
 	hw->netdev_features = NETIF_F_RXCSUM;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 0c3d2f13df7f..df9186417ab2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -258,6 +258,7 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	if (ret)
 		return ret;
 
+	hw->max_rate_tries = 1;
 	ret = mt792x_init_wiphy(hw);
 	if (ret)
 		return ret;

base-commit: 238127baf88779c7d6c4656baca0882affd8276d
-- 
2.56.1

