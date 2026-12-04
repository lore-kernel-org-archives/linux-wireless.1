Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344694;
	b=MnK2vH+2Jjf5KUSmxfKMstHkDL3groi0G/RSlunrbMBCqkDtl9U94N7NK6GFeftA6/Xn
	 uT9mHNr3FdnCvPS6sGZsZ68KtlTsbrGTcKSiy6ZMrWyWY9BCnfIndtIqTr3y8Zxmgh8vR
	 EfezBjGCzeF8xuDfOXcE/tA4OYKDvcDeq4fb1u9JJpQ4aachMg00J982tydVG/63E2c3d
	 DT1F35Ai4nT2g4j5bUkPXLXFXoV+dB45BTIPAMIh9SR05c3pnXtgLUwXCGYkDl9eJSTfv
	 o9+7Gw8M0jLOfD2sJwfQVghTY8kKG0rN8WHgBwOWTZ7E3AxZbwhMU2aR/xv2vqvOiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344694;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=EJZ61RMVGhkkQw/8llnNj8twiHkMqaoPCQ2typdJRd0=;
	b=h8VVwbBlB7yu58cxnUhlNYq4vpI10rdMhG4lT6CMxcojRqZgNbpglhia3eqPMUvh2okJ
	 7pnZXqp3Wwxmq2gM89RA05MLGDD7LG7YG98OZo0bomJboQjKeBMmJWrFBgGb1fPlgrWwF
	 btFftWL2t8IHr4l0gbHWbtaCoJZFufCrS2GUjTr2diDSouXLve2orr9+L+iEOeQl4L+yX
	 xq6Z2jCsxcDvZxUwZG1Oo6ZAvtFmmM3HqyFA5SYH51xpPWsj4koUGFc5Dl+kWEEWYRrMH
	 /Sg+PLyd0sLtIOlpucvozrsJ9h8Lavmkj3m4Zh09FIfmh8lUEkFC55ZfiF8yefr0qVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Kc9fUuEu;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF37606A322
	for <linux-wireless@vger.kernel.org>; Fri,  4 Dec 2026 00:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF37606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Kc9fUuEu
X-UUID: f8b26b7cef7a11f1a7aecdb2598be72c-20261204
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=EJZ61RMVGhkkQw/8llnNj8twiHkMqaoPCQ2typdJRd0=;
	b=Kc9fUuEuDT1lz2OqPtNN9tcXMZD5e8NA1i9n67bDKHDP4PmoeEBc35XXIap56SZRRSSPhQYDUoxfcATNNWfwRfwKuQ3ICSoWaeDcoKmkhlphpQ8QrYQJG28IRdmFdH3arPS8myKj8Pnx1uUeTEZwSco5zDq1p6yM+X3ieVwsBL0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:e3e5c7d3-aa3a-4e9f-8c1a-46b6c2b838bd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:4ef77cb4-f106-4523-80cb-ca47b553ee4c,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f8b26b7cef7a11f1a7aecdb2598be72c-20261204
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <eason.lai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1716381416; Fri, 04 Dec 2026 08:38:06 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 08:38:06 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 4 Dec 2026 08:38:06 +0800
From: Eason Lai <eason.lai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<kun.wu@mediatek.com>, <deren.wu@mediatek.com>, <sean.wang@mediatek.com>,
	<quan.zhou@mediatek.com>, <ryder.lee@mediatek.com>, <leon.yen@mediatek.com>,
	<litien.chang@mediatek.com>, <jb.tsai@mediatek.com>, <eason.lai@mediatek.com>
Subject: [PATCH v1] wifi: mt76: mt7928: fix WTBL airtime counter clear
Date: Fri, 4 Dec 2026 08:38:04 +0800
Message-ID: <20261204003804.2864682-1-eason.lai@mediatek.com>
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

MT7928 drops host writes to the WTBLON CRs, so the ADM_COUNT_CLEAR in
mt7925_mac_wtbl_update() never takes effect. Once an airtime counter
passes BIT(30), every poll reports ~2^30 us of airtime to mac80211 and
ieee80211_next_txq() spins on the airtime deficit, dropping throughput
below 10 Mbps until reconnect.

On the MT7925 successors, clear the counters with the new
STA_REC_CLEAR_TX_AIRTIME MCU command from a work, since it sleeps and
the poll runs in NAPI context. Reset the airtime samples only after the
clear is done, and treat a counter drop as a clear.

The WDUCR group switch write is dropped as well, so skip it on MT7928
and keep MT792x_WTBL_SIZE within group 0 (wcid < 128).

Co-developed-by: Sean Wang <sean.wang@mediatek.com>
Signed-off-by: Sean Wang <sean.wang@mediatek.com>
Signed-off-by: Eason Lai <eason.lai@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../net/wireless/mediatek/mt76/mt7925/init.c  |  2 +
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 91 ++++++++++++++++---
 .../net/wireless/mediatek/mt76/mt7925/mac.h   | 18 ++--
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  6 +-
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 20 ++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  6 ++
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  4 +
 .../net/wireless/mediatek/mt76/mt7925/pci.c   |  2 +
 .../net/wireless/mediatek/mt76/mt7925/usb.c   |  9 +-
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  6 ++
 11 files changed, 135 insertions(+), 30 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 2ced2a526fb9..df48d84c0923 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -870,6 +870,7 @@ enum {
 	STA_REC_EML_OP = 0x29,
 	STA_REC_HDR_TRANS = 0x2B,
 	STA_REC_PS_LEAVE = 0x45,
+	STA_REC_CLEAR_TX_AIRTIME = 0x5A,
 	STA_REC_MAX_NUM
 };
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/init.c b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
index b8d629f9bbe5..499be63c038e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/init.c
@@ -323,6 +323,8 @@ int mt7925_register_device(struct mt792x_dev *dev)
 
 	INIT_WORK(&dev->reset_work, mt7925_mac_reset_work);
 	wiphy_work_init(&dev->reset_vif_work, mt7925_mac_reset_vif_work);
+	INIT_WORK(&dev->clear_airtime_work, mt7928_mac_clear_tx_airtime_work);
+	spin_lock_init(&dev->wtbl_update_lock);
 	INIT_WORK(&dev->init_work, mt7925_init_work);
 	INIT_WORK(&dev->nan_deferred_work, mt7925_nan_deferred_work);
 	spin_lock_init(&dev->nan_deferred_lock);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 6d5abedcd507..e5fda265b7b5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -11,20 +11,80 @@
 #include "mac.h"
 #include "mcu.h"
 
+static bool mt7928_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask)
+{
+	unsigned long flags;
+
+	if (WARN_ON_ONCE(idx >= MT792x_WTBL_SIZE ||
+			 mask != MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
+		return false;
+
+	spin_lock_irqsave(&dev->wtbl_update_lock, flags);
+	dev->wtbl_update_mask[idx] |= mask;
+	spin_unlock_irqrestore(&dev->wtbl_update_lock, flags);
+
+	schedule_work(&dev->clear_airtime_work);
+
+	return false;
+}
+
 bool mt7925_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask)
 {
-	u32 wtbl_update;
+	if (is_mt7925(&dev->mt76)) {
+		mt76_rmw(dev, MT7925_WTBL_UPDATE, MT_WTBL_UPDATE_WLAN_IDX,
+			 FIELD_PREP(MT_WTBL_UPDATE_WLAN_IDX, idx) | mask);
 
-	if (is_mt7928(&dev->mt76))
-		wtbl_update = MT7928_WTBL_UPDATE;
-	else
-		wtbl_update = MT7925_WTBL_UPDATE;
+		return mt76_poll(dev, MT7925_WTBL_UPDATE, MT_WTBL_UPDATE_BUSY,
+				 0, 5000);
+	}
+
+	return mt7928_mac_wtbl_update(dev, idx, mask);
+}
+
+void mt7928_mac_clear_tx_airtime_work(struct work_struct *work)
+{
+	struct mt792x_dev *dev = container_of(work, struct mt792x_dev,
+					      clear_airtime_work);
+	int i;
+
+	mt792x_mutex_acquire(dev);
+	for (i = 0; i < MT792x_WTBL_SIZE; i++) {
+		struct mt792x_link_sta *mlink;
+		struct mt792x_bss_conf *mconf;
+		struct mt76_wcid *wcid;
+		u32 mask;
+
+		spin_lock_irq(&dev->wtbl_update_lock);
+		mask = dev->wtbl_update_mask[i];
+		dev->wtbl_update_mask[i] = 0;
+		spin_unlock_irq(&dev->wtbl_update_lock);
+
+		if (!mask)
+			continue;
+
+		wcid = mt76_dereference(dev->mt76.wcid[i], &dev->mt76);
+		if (!wcid || !wcid->sta)
+			continue;
+
+		mlink = container_of(wcid, struct mt792x_link_sta, wcid);
+		mconf = mt792x_vif_to_link(mlink->sta->vif, wcid->link_id);
+		if (!mconf)
+			continue;
 
-	mt76_rmw(dev, wtbl_update, MT_WTBL_UPDATE_WLAN_IDX,
-		 FIELD_PREP(MT_WTBL_UPDATE_WLAN_IDX, idx) | mask);
+		if (mt7925_mcu_sta_clear_tx_airtime(dev, mconf, mlink)) {
+			dev_err(dev->mt76.dev,
+				"failed to clear airtime of wtbl idx %d\n", i);
+			continue;
+		}
+
+		memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
+	}
+	mt792x_mutex_release(dev);
+}
 
-	return mt76_poll(dev, wtbl_update, MT_WTBL_UPDATE_BUSY,
-			 0, 5000);
+static u32 mt7925_mac_airtime_delta(u32 cur, u32 last)
+{
+	return cur >= last ? cur - last : cur;
 }
 
 static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
@@ -75,8 +135,10 @@ static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
 			mlink->airtime_ac[i] = mt76_rr(dev, addr);
 			mlink->airtime_ac[i + 4] = mt76_rr(dev, addr + 4);
 
-			tx_time[i] = mlink->airtime_ac[i] - tx_last;
-			rx_time[i] = mlink->airtime_ac[i + 4] - rx_last;
+			tx_time[i] = mt7925_mac_airtime_delta(mlink->airtime_ac[i],
+							      tx_last);
+			rx_time[i] = mt7925_mac_airtime_delta(mlink->airtime_ac[i + 4],
+							      rx_last);
 
 			if ((tx_last | rx_last) & BIT(30))
 				clear = true;
@@ -84,11 +146,10 @@ static void mt7925_mac_sta_poll(struct mt792x_dev *dev)
 			addr += 8;
 		}
 
-		if (clear) {
-			mt7925_mac_wtbl_update(dev, idx,
-					       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
+		if (clear &&
+		    mt7925_mac_wtbl_update(dev, idx,
+					   MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
 			memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
-		}
 
 		if (!msta || !mlink->wcid.sta)
 			continue;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.h b/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
index 567d072cba02..f13393d132d8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.h
@@ -14,15 +14,15 @@
 
 static inline u32 mt7925_mac_wtbl_lmac_addr(struct mt792x_dev *dev, u16 wcid, u8 dw)
 {
-	u32 wdu_cr;
-
-	if (is_mt7928(&dev->mt76))
-		wdu_cr = MT7928_WTBLON_TOP_WDUCR;
-	else
-		wdu_cr = MT7925_WTBLON_TOP_WDUCR;
-
-	mt76_wr(dev, wdu_cr,
-		FIELD_PREP(MT_WTBLON_TOP_WDUCR_GROUP, (wcid >> 7)));
+	if (is_mt7928(&dev->mt76)) {
+		if (wcid >= 128)
+			dev_err_ratelimited(dev->mt76.dev,
+					    "wtbl idx %u is out of group 0\n",
+					    wcid);
+	} else {
+		mt76_wr(dev, MT7925_WTBLON_TOP_WDUCR,
+			FIELD_PREP(MT_WTBLON_TOP_WDUCR_GROUP, (wcid >> 7)));
+	}
 
 	return MT_WTBL_LMAC_OFFS(wcid, dw);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 471b18b75162..387e0b898661 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1429,9 +1429,9 @@ static void mt7925_mac_link_sta_assoc(struct mt76_dev *mdev,
 
 	ewma_avg_signal_init(&mlink->avg_ack_signal);
 
-	mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
-			       MT_WTBL_UPDATE_ADM_COUNT_CLEAR);
-	memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
+	if (mt7925_mac_wtbl_update(dev, mlink->wcid.idx,
+				   MT_WTBL_UPDATE_ADM_COUNT_CLEAR))
+		memset(mlink->airtime_ac, 0, sizeof(mlink->airtime_ac));
 
 	mt7925_mcu_sta_update(dev, link_sta, vif, mlink, true,
 			      MT76_STA_INFO_STATE_ASSOC, NULL);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index f01172f01984..74922f41da74 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1352,6 +1352,26 @@ int mt7925_mcu_wtbl_update_hdr_trans(struct mt792x_dev *dev,
 				     MCU_WMWA_UNI_CMD(STA_REC_UPDATE), true);
 }
 
+int mt7925_mcu_sta_clear_tx_airtime(struct mt792x_dev *dev,
+				    struct mt792x_bss_conf *mconf,
+				    struct mt792x_link_sta *mlink)
+{
+	struct sk_buff *skb;
+
+	skb = __mt76_connac_mcu_alloc_sta_req(&dev->mt76, &mconf->mt76,
+					      &mlink->wcid,
+					      sizeof(struct sta_req_hdr) +
+					      sizeof(struct sta_rec_clear_tx_airtime));
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	mt76_connac_mcu_add_tlv(skb, STA_REC_CLEAR_TX_AIRTIME,
+				sizeof(struct sta_rec_clear_tx_airtime));
+
+	return mt76_mcu_skb_send_msg(&dev->mt76, skb,
+				     MCU_UNI_CMD(STA_REC_UPDATE), true);
+}
+
 int mt7925_mcu_set_tx(struct mt792x_dev *dev,
 		      struct ieee80211_bss_conf *bss_conf)
 {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index 7a9005db9c00..fbbe785d151d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -476,6 +476,12 @@ struct sta_rec_state_v2 {
 	u8 rsv2[2];
 } __packed;
 
+struct sta_rec_clear_tx_airtime {
+	__le16 tag;
+	__le16 len;
+	u8 rsv[4];
+} __packed;
+
 struct sta_rec_mld {
 	__le16 tag;
 	__le16 len;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 09c2ba580e67..e7133ea56832 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -327,6 +327,7 @@ int mt7925_mac_init(struct mt792x_dev *dev);
 int mt7925_mac_sta_add(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 		       struct ieee80211_sta *sta);
 bool mt7925_mac_wtbl_update(struct mt792x_dev *dev, int idx, u32 mask);
+void mt7928_mac_clear_tx_airtime_work(struct work_struct *work);
 int mt7925_mac_sta_event(struct mt76_dev *mdev, struct ieee80211_vif *vif,
 			 struct ieee80211_sta *sta, enum mt76_sta_event ev);
 void mt7925_mac_sta_remove(struct mt76_dev *mdev, struct ieee80211_vif *vif,
@@ -433,6 +434,9 @@ int mt7925_mcu_wtbl_update_hdr_trans(struct mt792x_dev *dev,
 				     struct ieee80211_vif *vif,
 				     struct mt792x_bss_conf *mconf,
 				     struct mt792x_link_sta *mlink);
+int mt7925_mcu_sta_clear_tx_airtime(struct mt792x_dev *dev,
+				    struct mt792x_bss_conf *mconf,
+				    struct mt792x_link_sta *mlink);
 int mt7925_mcu_wf_rf_pin_ctrl(struct mt792x_phy *phy);
 
 int mt7925_testmode_cmd(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
index e524f9517a75..ab58e272f038 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/pci.c
@@ -129,6 +129,7 @@ static void mt7925e_unregister_device(struct mt792x_dev *dev)
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 	cancel_work_sync(&pm->wake_work);
 	cancel_work_sync(&dev->nan_deferred_work);
+	cancel_work_sync(&dev->clear_airtime_work);
 
 	mt7925_tx_token_put(dev);
 	__mt792x_mcu_drv_pmctrl(dev);
@@ -828,6 +829,7 @@ static int mt7925_pci_suspend(struct device *device)
 	flush_work(&dev->reset_work);
 	if (is_mt7928(&dev->mt76))
 		cancel_delayed_work_sync(&dev->perf.work);
+	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&pm->ps_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 	cancel_work_sync(&pm->wake_work);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
index b1f6ef35fffb..9bd016efcc78 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/usb.c
@@ -283,6 +283,7 @@ static int mt7925u_suspend(struct usb_interface *intf, pm_message_t state)
 	pm->suspended = true;
 	dev->hif_resumed = false;
 	flush_work(&dev->reset_work);
+	flush_work(&dev->clear_airtime_work);
 	cancel_delayed_work_sync(&dev->mlo_pm_work);
 
 	mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, false);
@@ -359,11 +360,13 @@ static void mt7925u_disconnect(struct usb_interface *usb_intf)
 {
 	struct mt792x_dev *dev = usb_get_intfdata(usb_intf);
 
-	/* mt792xu_disconnect() ends in mt76_free_device(), so the work has to
-	 * go before it rather than after mt76_unregister_device() as on PCI.
+	/* mt792xu_disconnect() ends in mt76_free_device(), so the works have
+	 * to go before it rather than after mt76_unregister_device() as on PCI.
 	 */
-	if (dev)
+	if (dev) {
 		cancel_work_sync(&dev->nan_deferred_work);
+		cancel_work_sync(&dev->clear_airtime_work);
+	}
 
 	mt792xu_disconnect(usb_intf);
 }
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index b6de25eccc43..efaaa10f4dc4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -16,6 +16,9 @@
 
 #define MT792x_MAX_INTERFACES	4
 #define MT792x_WTBL_SIZE	20
+#if MT792x_WTBL_SIZE > 128
+#error "MT792x_WTBL_SIZE must not exceed 128"
+#endif
 #define MT792x_WTBL_RESERVED	(MT792x_WTBL_SIZE - 1)
 #define MT792x_WTBL_STA		(MT792x_WTBL_RESERVED - MT792x_MAX_INTERFACES)
 /* Sentinel for a lazily-allocated wcid that has not yet been assigned a slot.
@@ -415,6 +418,9 @@ struct mt792x_dev {
 
 	struct work_struct ipv6_ns_work;
 	struct delayed_work mlo_pm_work;
+	struct work_struct clear_airtime_work;
+	spinlock_t wtbl_update_lock;
+	u32 wtbl_update_mask[MT792x_WTBL_SIZE];
 	/* IPv6 addresses for WoWLAN */
 	struct sk_buff_head ipv6_ns_list;
 
-- 
2.45.2

