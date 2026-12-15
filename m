Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346651;
	b=D2y47jI8KB4K1JVFQ9is238JBLoZvyHCmoY79BnnoX/xEQQTLEAMKieVnhbpCWYjTuKV
	 qve2UVtDjF/TQ+nMCeO8YolQ7kB+xq63RHLP+WFJyoWH1TFvr3tFYjelXWqILI7ZRl9WH
	 0M6RFmQiTbf9gXfwTdLcSIBLFPATiQtPZOMrk8C55qOf+JejoJEewBHdtXf1oMkDaSuVq
	 XYdCauJ4fpQoWiKBvWYl+zU4F6hsbuEvq+M9bqkoW8dqL+lHO2sbacZTbBYsk4xl0mDTO
	 qPXTUXmbNC6HJ4JDK6nquC3RPV9bUe5B1h6TGLRDg0lsWw89FSdf+sm4lD0H48kF01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346651;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=TD0QaEd+MDclJW/MU5pnnVFI8+MqVaRnNQf+BejAh+c=;
	b=OymkIWOj57YhThl3Z1kO927BB0lxRfBnsdNiiobXwK2bDWtAs+B+VGBj1l/ri4DIzZq+
	 g5aSy3G2LFVMitw8FcDBYAYj2UQd2mXUO8M8ds6tvN2v08QGWtv20joyVmUkos6YQ4Op5
	 L4pqD7NVzpG/nQpE9u4O6S8gyywnEjIvl7OOxr+RCIgssjlMrwB4qaK03VOJsTQs3jhy7
	 eeLM2TBz4uLRnmqI72woTk76ZoffmweI/TkI8Q4y59OINrbiQ+8o0vTcPNJOkFGIObn3p
	 NgBSgxoPh7q4pwNfGxFwyyKbmg4rezbPsTjosvxjk3KdB+KJ1lB/PnuInxRBrlp8jLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hj3TI3AT;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AB3606A329
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AB3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hj3TI3AT
X-UUID: d51fc74cf89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=TD0QaEd+MDclJW/MU5pnnVFI8+MqVaRnNQf+BejAh+c=;
	b=hj3TI3ATRvOSk1NfDOdyh7kIMSIHFYpI9DZFaadKvSQunJ8MA6OGvzpNa6nl49blbE6qLXKXctb6An8Irg2yQvSaIsfo799I9+7NDUxs5N9kOgA80mnqEvaogmCiLYb6cFMYVGiKUBoF5P9s0Tdzk0kCun9M4yR95Ww+2uxeccA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2209e5da-0356-40cd-8772-d33210c789be,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6d9dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d51fc74cf89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1193837738; Tue, 15 Dec 2026 22:57:22 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:21 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 07/22] wifi: mt76: mt792x: route DEV (de)activation through mt792x_mcu_set_dev_active()
Date: Tue, 15 Dec 2026 22:56:56 +0800
Message-ID: <20261215145712.635341-8-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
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

Convert the mt7921 and mt7925 DEV (de)activation call sites to the gated
helper so the per-link dev_active flag stays in sync. The firmware-reset
reconnect paths clear the flag first to force the reactivation. Redundant
DEV commands are skipped.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/mac.c  |  7 ++++---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c |  5 ++---
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c  |  6 ++++--
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 14 ++++++--------
 drivers/net/wireless/mediatek/mt76/mt792x_core.c |  3 +--
 5 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
index 1eb33d75c35d..c379be5b128b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mac.c
@@ -646,9 +646,10 @@ mt7921_vif_connect_iter(void *priv, u8 *mac,
 	if (vif->type == NL80211_IFTYPE_STATION)
 		ieee80211_disconnect(vif, true);
 
-	mt76_connac_mcu_uni_add_dev(&dev->mphy, &vif->bss_conf,
-				    &mvif->bss_conf.mt76,
-				    &mvif->sta.deflink.wcid, true);
+	/* firmware was reset: force the DEV reactivation */
+	mvif->bss_conf.dev_active = false;
+	mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+				  &mvif->sta.deflink.wcid, true);
 	mt7921_mcu_set_tx(dev, vif);
 
 	if (vif->type == NL80211_IFTYPE_AP) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 3d896a23c716..d5df5d4e0ae8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -321,9 +321,8 @@ mt7921_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->bss_conf.mt76.band_idx = 0;
 	mvif->bss_conf.mt76.wmm_idx = mvif->bss_conf.mt76.idx % MT76_CONNAC_MAX_WMM_SETS;
 
-	ret = mt76_connac_mcu_uni_add_dev(&dev->mphy, &vif->bss_conf,
-					  &mvif->bss_conf.mt76,
-					  &mvif->sta.deflink.wcid, true);
+	ret = mt792x_mcu_set_dev_active(dev, &vif->bss_conf, &mvif->bss_conf,
+					&mvif->sta.deflink.wcid, true);
 	if (ret)
 		goto out;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 39128936d2f1..a404765c379b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -1645,8 +1645,10 @@ mt7925_vif_connect_iter(void *priv, u8 *mac,
 		mconf = mt792x_vif_to_link(mvif, i);
 		mconf->absent = false;
 
-		mt76_connac_mcu_uni_add_dev(&dev->mphy, bss_conf, &mconf->mt76,
-					    &mvif->sta.deflink.wcid, true);
+		/* firmware was reset: force the DEV reactivation */
+		mconf->dev_active = false;
+		mt792x_mcu_set_dev_active(dev, bss_conf, mconf,
+					  &mvif->sta.deflink.wcid, true);
 		mt7925_mcu_set_tx(dev, bss_conf);
 	}
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index de858aef7607..00b80c2b99f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -458,8 +458,8 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 
 	rcu_assign_pointer(dev->mt76.wcid[idx], &mlink->wcid);
 
-	ret = mt76_connac_mcu_uni_add_dev(&dev->mphy, link_conf, &mconf->mt76,
-					  &mlink->wcid, true);
+	ret = mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+					&mlink->wcid, true);
 	if (ret) {
 		if (mconf != &mvif->bss_conf)
 			mt7925_mac_link_bss_unwind(dev, mconf, mlink);
@@ -2825,17 +2825,15 @@ mt7927_reconfig_band(struct mt792x_dev *dev, struct ieee80211_vif *vif,
 	struct mt792x_link_sta *mlink = &mvif->sta.deflink;
 	int ret;
 
-	ret = mt76_connac_mcu_uni_add_dev(&dev->mphy, link_conf,
-					  &mconf->mt76, &mlink->wcid,
-					  false);
+	ret = mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+					&mlink->wcid, false);
 	if (ret)
 		return ret;
 
 	mconf->mt76.band_idx = band_idx;
 
-	return mt76_connac_mcu_uni_add_dev(&dev->mphy, link_conf,
-					   &mconf->mt76, &mlink->wcid,
-					   true);
+	return mt792x_mcu_set_dev_active(dev, link_conf, mconf,
+					 &mlink->wcid, true);
 }
 
 static int mt7925_assign_vif_chanctx(struct ieee80211_hw *hw,
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index 9303f3281666..e7a155c3edef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -288,8 +288,7 @@ void __mt792x_mac_link_bss_remove(struct mt792x_dev *dev,
 	int idx = mlink->wcid.idx;
 
 	mt76_connac_free_pending_tx_skbs(&dev->pm, &mlink->wcid);
-	mt76_connac_mcu_uni_add_dev(&dev->mphy, link_conf, &mconf->mt76,
-				    &mlink->wcid, false);
+	mt792x_mcu_set_dev_active(dev, link_conf, mconf, &mlink->wcid, false);
 
 	rcu_assign_pointer(dev->mt76.wcid[idx], NULL);
 
-- 
2.45.2

