Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966684;
	b=4H69VOxkbKRFJCuDBZrk6RTWikc392HfTPBeuIzfOTVo3pfGKAr+QZizJx1pOZHWv2cg
	 aILAOt8bBcEi3yQzQej99M3sdlJWmvaoim2CeZO8UZx3vyTTmFksyL0dSvrPMBh/OkoXj
	 ePrBlaGyjBxWMElWSujtTNmRmjgEiVOu7vPUytwkFOj3OqG+N2oDEGJJ+XDY5DUTBsf8f
	 hQ0ri8nfWZYigf4KT8G9vTj9/4sW5V9Hvw6QUotK8xj2uw962yVlPsruy/B3HbdsbAEnD
	 lF4DinSsXc2gP2fWe2+9rb4n1CQReH5BKaFDDjzG2ArtJXaHaLpxEWhXaMKDfCXvcfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966684;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=de4uPDBKcfMquq6WtLy+dwnP+qYVvCUjbbggJUi34NM=;
	b=2LtjK4cBKCRaTQEObyVq3p+8S884Bro4jfkkJQH2kiG1v+oU4YeGkuhhNDL7Rxdz7AUM
	 2PcN5CHnF/cl8OsBQXvmpyhGRx3YOF0TBaenTSUl9zBIISe/C5uV/yBKI0dj3pLfrqsWV
	 hbE+1qbgC/2I+I3azUgpTKIyvXoQQXmJ8OH7/xdgurtBlPgZQgx/REXw9LaC8rE0rThQL
	 rb0Ec3Nebwponvcf/K2zCPx74vMRd2Cgzi0JlcbPKZZh8HA/WuIy5FMijGdcj2pppds7z
	 QiNpk077tRZbVwJBhxOndV+TSnQXGFJn3sP+kOB8WKzn/AdJj9sAT0MXZ9bjsL5ssqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Tj5m9Mz0;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B252606A32A
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B252606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Tj5m9Mz0
X-UUID: d7475bd2ec0a11f1a7aecdb2598be72c-20261129
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=de4uPDBKcfMquq6WtLy+dwnP+qYVvCUjbbggJUi34NM=;
	b=Tj5m9Mz0ZD6wZHVWb5z3ag9yWsPwNiND+kvkFIZ94+ZC8v4kBJ8Ip5x3wIXG53q8m+U2RUQyN5qyD0w5kfaFPGQKIlHGNZQi8heT9ouaONXVNjmZQ/Ss+1GhNXTZeV0qDzvSF2MgCGFXUnW1vyuIZ3XrZIcyHi/w53ENqzA3qjI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:966a78b3-62dc-4e3f-b881-80d37a7c2f84,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:1f2cf166-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d7475bd2ec0a11f1a7aecdb2598be72c-20261129
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 165424374; Sun, 29 Nov 2026 23:37:53 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 29 Nov 2026 23:37:51 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 29 Nov 2026 23:37:51 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [mt76-next,1/2] wifi: mt76: mt792x: factor out FW channel width mapping
Date: Sun, 29 Nov 2026 23:37:34 +0800
Message-ID: <20261129153735.2141924-2-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261129153735.2141924-1-emery.hsin@mediatek.com>
References: <20261129153735.2141924-1-emery.hsin@mediatek.com>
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

mt7925 maps a chandef to the firmware channel width
(ENUM_CHANNEL_WIDTH_T), which differs from CMD_CBW_*. Move the enum and
the helper to mt792x so mt7921 can reuse them, and rename them accordingly.

No functional change.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 22 +------------------
 .../wireless/mediatek/mt76/mt7925/mt7925.h    | 11 ----------
 drivers/net/wireless/mediatek/mt76/mt792x.h   | 12 ++++++++++
 .../net/wireless/mediatek/mt76/mt792x_core.c  | 21 ++++++++++++++++++
 4 files changed, 34 insertions(+), 32 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 0afe38348bc9..41ddcb516dc0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1646,26 +1646,6 @@ mt7925_mcu_roc_chandef(struct mt792x_bss_conf *mconf,
 	cfg80211_chandef_create(chandef, chan, NL80211_CHAN_NO_HT);
 }
 
-static u8 mt7925_chandef_to_cw(const struct cfg80211_chan_def *chandef)
-{
-	static const u8 width_to_cw[] = {
-		[NL80211_CHAN_WIDTH_20_NOHT] = MT7925_CW_20_40MHZ,
-		[NL80211_CHAN_WIDTH_20] = MT7925_CW_20_40MHZ,
-		[NL80211_CHAN_WIDTH_40] = MT7925_CW_20_40MHZ,
-		[NL80211_CHAN_WIDTH_80] = MT7925_CW_80MHZ,
-		[NL80211_CHAN_WIDTH_160] = MT7925_CW_160MHZ,
-		[NL80211_CHAN_WIDTH_80P80] = MT7925_CW_80P80MHZ,
-		[NL80211_CHAN_WIDTH_5] = MT7925_CW_5MHZ,
-		[NL80211_CHAN_WIDTH_10] = MT7925_CW_10MHZ,
-		[NL80211_CHAN_WIDTH_320] = MT7925_CW_320MHZ,
-	};
-
-	if (chandef->width >= ARRAY_SIZE(width_to_cw))
-		return 0;
-
-	return width_to_cw[chandef->width];
-}
-
 int mt7925_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf,
 		       struct ieee80211_channel *chan, int duration,
 		       enum mt7925_roc_req type, u8 token_id)
@@ -1694,7 +1674,7 @@ int mt7925_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf,
 
 	mt7925_mcu_roc_chandef(mconf, chan, type, &chandef);
 	center_ch = ieee80211_frequency_to_channel(chandef.center_freq1);
-	bw = mt7925_chandef_to_cw(&chandef);
+	bw = mt792x_chandef_to_cw(&chandef);
 
 	req.roc.bw = bw;
 	req.roc.bw_from_ap = bw;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index 09c2ba580e67..8d449cf36a2d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -63,17 +63,6 @@ enum {
 	UNI_ROC_NUM
 };
 
-/* FW ENUM_CHANNEL_WIDTH_T, which differs from CMD_CBW_* */
-enum mt7925_fw_chan_width {
-	MT7925_CW_20_40MHZ,
-	MT7925_CW_80MHZ,
-	MT7925_CW_160MHZ,
-	MT7925_CW_80P80MHZ,
-	MT7925_CW_5MHZ,
-	MT7925_CW_10MHZ,
-	MT7925_CW_320MHZ,
-};
-
 enum mt7925_roc_req {
 	MT7925_ROC_REQ_JOIN,
 	MT7925_ROC_REQ_ROC,
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index b6de25eccc43..9281e4aab80b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -112,6 +112,17 @@ enum mt792x_mlo_pm_state {
 	MT792x_MLO_CHANGED_PS,
 };
 
+/* FW ENUM_CHANNEL_WIDTH_T, which differs from CMD_CBW_* */
+enum mt792x_fw_chan_width {
+	MT792x_CW_20_40MHZ,
+	MT792x_CW_80MHZ,
+	MT792x_CW_160MHZ,
+	MT792x_CW_80P80MHZ,
+	MT792x_CW_5MHZ,
+	MT792x_CW_10MHZ,
+	MT792x_CW_320MHZ,
+};
+
 DECLARE_EWMA(avg_signal, 10, 8)
 
 struct mt792x_link_sta {
@@ -656,6 +667,7 @@ void mt792x_set_tsf(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		    u64 timestamp);
 void mt792x_tx_worker(struct mt76_worker *w);
 void mt792x_roc_timer(struct timer_list *timer);
+u8 mt792x_chandef_to_cw(const struct cfg80211_chan_def *chandef);
 void mt792x_csa_timer(struct timer_list *timer);
 void mt792x_flush(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		  u32 queues, bool drop);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_core.c b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
index fc947dd38e81..fc96ea5805c5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_core.c
@@ -611,6 +611,27 @@ void mt792x_roc_timer(struct timer_list *timer)
 }
 EXPORT_SYMBOL_GPL(mt792x_roc_timer);
 
+u8 mt792x_chandef_to_cw(const struct cfg80211_chan_def *chandef)
+{
+	static const u8 width_to_cw[] = {
+		[NL80211_CHAN_WIDTH_20_NOHT] = MT792x_CW_20_40MHZ,
+		[NL80211_CHAN_WIDTH_20] = MT792x_CW_20_40MHZ,
+		[NL80211_CHAN_WIDTH_40] = MT792x_CW_20_40MHZ,
+		[NL80211_CHAN_WIDTH_80] = MT792x_CW_80MHZ,
+		[NL80211_CHAN_WIDTH_160] = MT792x_CW_160MHZ,
+		[NL80211_CHAN_WIDTH_80P80] = MT792x_CW_80P80MHZ,
+		[NL80211_CHAN_WIDTH_5] = MT792x_CW_5MHZ,
+		[NL80211_CHAN_WIDTH_10] = MT792x_CW_10MHZ,
+		[NL80211_CHAN_WIDTH_320] = MT792x_CW_320MHZ,
+	};
+
+	if (chandef->width >= ARRAY_SIZE(width_to_cw))
+		return 0;
+
+	return width_to_cw[chandef->width];
+}
+EXPORT_SYMBOL_GPL(mt792x_chandef_to_cw);
+
 void mt792x_csa_timer(struct timer_list *timer)
 {
 	struct mt792x_vif *mvif = timer_container_of(mvif, timer, csa_timer);
-- 
2.45.2

