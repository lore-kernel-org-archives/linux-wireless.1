Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092387;
	b=2NUXtw0vWz8BRwAV8SFoU/ey7Iu+kYy+9qdZ9umk+3TsD24x/rDrtmMJehITpi070gql
	 g/QSxvM5olKkmRawlx4WI4Q1xteu6EaGqlhPVAohrvmUN76o0kbOJns7X695Pk27QkOB3
	 wm1cmM+LzD74zapdPNDCLy1kbRQgNtA3wZs4PYvkmkc4TdYXbGxgDtLyulhq6dHRo92F4
	 bp7wiZUK2q5DPuJ3qr9LM2C5g913FBx5rUz7QmBYfUwu27+ID5vBllIRh+Lf7uw1yEWsS
	 Gw+Ws8Vlny6VNYbo7UEdaDOWA4bltWxBEpxS9yANMzVa54USmaCO+UfziT07Wbu2skQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092387;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=eu7AgcqmH67EZnCxyFh19y6ZEb5Ow+STzVCwVQtCAHo=;
	b=yNTcxqNntywEFfsu81CvHt0nF3QTt3mziWwXc5FSkvGBDDnzTAZzdcViQLkq3I72JF1F
	 pvMoeL9WHyaQp6iEvitMN3BJPSFT8hG8NdzItg51i0dm7IHudT7UTWQWF2yHuBkT8ut5Q
	 azjWtzj2UHtlXPB6nBDx/W/HeZ0MsmM/OypK9NlClJPQyIznHqRjHRmWIrTHXhnv/LVLW
	 DxrHLzWgdBqZNCPEqPZF3HYBiJJuaXMSDDtMl+HZpHolNyABbRvFby0cB5nSsQ6eAoudq
	 shfuR244VcJDBAN0FcTZQSxE/b/wVdNFI7Xr6W0MyZaH53Hfp4Me3I+WLoyihWEqknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DIZTNhRr;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23857606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23857606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DIZTNhRr
X-UUID: 8751648aed2f11f1b9cf3d4034dccee2-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=eu7AgcqmH67EZnCxyFh19y6ZEb5Ow+STzVCwVQtCAHo=;
	b=DIZTNhRr/d6S02AWA50TI/1YJm69wSZcY+OLyIUwKFdpoZfF8Fli2XwGySOmEbZ5oRuB5rtdzS2pV5dqxn9KDwRPswAlINWwFw5LVzK0NzhWFqwMlniaC3qH1pUZkadFgs79ENjft6WIAQ+PHgRNFDLcaYFKvy0YJcU5i5ES6eU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:52e8ff53-74c8-4aa3-a043-90671ae0eb5c,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:b0318ac,CLOUDID:12c10367-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:102|136|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8751648aed2f11f1b9cf3d4034dccee2-20261201
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 953126148; Tue, 01 Dec 2026 10:33:01 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:33:01 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 10:33:01 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <Yung-lun.Chien@mediatek.com>,
	<jb.tsai@mediatek.com>, allen.chien <yung-lun.chien@mediatek.com>
Subject: [PATCH] wifi: mt76: mt792x: restore deep sleep after chip reset
Date: Tue, 1 Dec 2026 10:32:59 +0800
Message-ID: <20261201023300.401992-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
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
Content-Type: text/plain
X-MTK: N

From: "allen.chien" <yung-lun.chien@mediatek.com>

The firmware is back to its default power setting after a chip reset,
so the chip never sleeps again. Send the deep sleep setting again at
the end of the reset flow, as it is done at init time.

Signed-off-by: allen.chien <yung-lun.chien@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c  | 3 +++
 drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c | 3 +++
 drivers/net/wireless/mediatek/mt76/mt7925/pci_mac.c  | 3 +++
 3 files changed, 9 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
index b3f36a630292..af05a5accf1a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/pci_mac.c
@@ -121,6 +121,9 @@ int mt7921e_mac_reset(struct mt792x_dev *dev)
 	if (err)
 		goto out;
 
+	/* the reloaded firmware is back to its default power setting */
+	mt76_connac_mcu_set_deep_sleep(&dev->mt76, dev->pm.ds_enable);
+
 	if (is_mt7922(&dev->mt76)) {
 		err = mt792x_mcu_set_dyn_pcie_gen(dev);
 		if (err)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
index 416d49e53499..887abd8ff0b0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/sdio_mac.c
@@ -190,6 +190,9 @@ int mt7921s_mac_reset(struct mt792x_dev *dev)
 	if (err)
 		goto out;
 
+	/* the reloaded firmware is back to its default power setting */
+	mt76_connac_mcu_set_deep_sleep(&dev->mt76, dev->pm.ds_enable);
+
 	err = __mt7921_start(&dev->phy);
 out:
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci_mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci_mac.c
index 31667c80ab74..d77e544cd088 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci_mac.c
@@ -199,6 +199,9 @@ int mt7925e_mac_reset(struct mt792x_dev *dev)
 	if (err)
 		goto out;
 
+	/* the reloaded firmware is back to its default power setting */
+	mt7925_mcu_set_deep_sleep(dev, dev->pm.ds_enable);
+
 	if (is_mt7927(&dev->mt76)) {
 		err = mt7925_mcu_set_dbdc(&dev->mphy, true);
 		if (err)
-- 
2.45.2

