Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346654;
	b=gTMcEO2eVxnKj59qjZJpLCvVClCvGD9sHX+Jx0mubIULJSKyoOW9AM3kuG3Kr/skpl/3
	 cFgD+Zksyh1eTqDjDr8NILqrcpvPriTQ19OR1p4gKLAjSxPhvzE1QjA8tL1nbexsAs7hy
	 oNwedk4hOFOOQff0LMKKDflApftaSEzFa/BtI5HV9oXq2guLLX+aS8AQf0y/b+QLh1eCn
	 oSOqBZh+7xhENkiHw7aH3yVLI5gL0FTity1Bi948zU8pQX8mdSKMkEO9BPIFNsszG+vrN
	 WnI3ch0RQzpoghX1zfMRl+rjXV+MtSivXyc0cDE3gUNTnWFWXideJmKL2QxqcetHCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346654;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=lSHdTvdTGCzp6yUrZhNLHd94aQE1uY/DZ5XX02LHEwk=;
	b=YFAA1NkPGIwi1UvOJmm7od7oj0JO34f6OlXTNJUTtWOuySAzSuhZwSxJ51fpa/0MbATR
	 N5yjEYOSvQ+DYjLV3n5XSZoza56Uw3yE62NUhQyA60UJgc33dvrXaHbKoyWSFj4vL6e3y
	 556Bp1hlEzjBVI1gK80H9aDmiHTwgwCjwpiWz7jnbEegyY0mJ07kGKc42K8TiUBcJUtgI
	 ANY92Ov8OfWwca2bqGXQEqZXot4WINDk74RVIi/ACKyWcAnG7P7jLV87v35ms8Hl35uEM
	 sbpJYFbjju8LfOIw7c9f8eEdhdDE0i7HcEIvnGhRIGsmHfu2kbkpU9tAaP1pHujkB+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P+wnA0nY;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2202606A322
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2202606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=P+wnA0nY
X-UUID: d4d3b8caf89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=lSHdTvdTGCzp6yUrZhNLHd94aQE1uY/DZ5XX02LHEwk=;
	b=P+wnA0nYzMrplCcYzHP/NpZBs1ggXiAgUH4zmJFxYK35mCrCI/KDlGU4g1HlRd/1Mtf/1yLiyLAcmZrEXB5jk/5Rbinn7IZTjFhIPEm5ByJdGSUtjUb83xZryOEhJphaHUlNLNBXuOSKgSmE3LkvxhhOZ11QqPnh/1/ydwgl2D0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:27cd9c26-1bea-4358-bcd5-1c152df6a294,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:6f9dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|146|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC
	:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d4d3b8caf89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 606677079; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:20 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:20 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 04/22] wifi: mt76: use named constants for the HT secondary channel offset
Date: Tue, 15 Dec 2026 22:56:53 +0800
Message-ID: <20261215145712.635341-5-emery.hsin@mediatek.com>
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

Replace the hard-coded 0/1/3 sco values with the standard
IEEE80211_HT_PARAM_CHA_SEC_NONE/ABOVE/BELOW constants. No functional
change.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.c  |  4 ++--
 .../net/wireless/mediatek/mt76/mt7921/mcu.c   |  4 ++--
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 19 ++++++++++---------
 3 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
index 230487da1ccf..0e77043db177 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.c
@@ -1633,9 +1633,9 @@ int mt76_connac_mcu_uni_set_chctx(struct mt76_phy *phy, struct mt76_vif_link *mv
 	}
 
 	if (rlm_req.rlm.control_channel < rlm_req.rlm.center_chan)
-		rlm_req.rlm.sco = 1; /* SCA */
+		rlm_req.rlm.sco = IEEE80211_HT_PARAM_CHA_SEC_ABOVE;
 	else if (rlm_req.rlm.control_channel > rlm_req.rlm.center_chan)
-		rlm_req.rlm.sco = 3; /* SCB */
+		rlm_req.rlm.sco = IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 
 	return mt76_mcu_send_msg(mdev, MCU_UNI_CMD(BSS_INFO_UPDATE), &rlm_req,
 				 sizeof(rlm_req), true);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
index 009f35e6a5f5..fa00d7f383a6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
@@ -1341,9 +1341,9 @@ int mt7921_mcu_config_sniffer(struct mt792x_vif *vif,
 		req.tlv.center_ch2 = ieee80211_frequency_to_channel(freq2);
 
 	if (req.tlv.control_ch < req.tlv.center_ch)
-		req.tlv.sco = 1; /* SCA */
+		req.tlv.sco = IEEE80211_HT_PARAM_CHA_SEC_ABOVE;
 	else if (req.tlv.control_ch > req.tlv.center_ch)
-		req.tlv.sco = 3; /* SCB */
+		req.tlv.sco = IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 
 	return mt76_mcu_send_msg(vif->phy->mt76->dev, MCU_UNI_CMD(SNIFFER),
 				 &req, sizeof(req), true);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 007007661296..81abdd864834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1835,9 +1835,9 @@ int mt7925_mcu_set_mlo_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf
 				      MT792x_BAND_AUTO;
 
 		if (chan->hw_value < center_ch)
-			req.roc[i].sco = 1; /* SCA */
+			req.roc[i].sco = IEEE80211_HT_PARAM_CHA_SEC_ABOVE;
 		else if (chan->hw_value > center_ch)
-			req.roc[i].sco = 3; /* SCB */
+			req.roc[i].sco = IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 
 		req.roc[i].band = ch_band[chan->band];
 	}
@@ -1906,12 +1906,13 @@ int mt7925_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf,
 		req.roc.center_chan2_from_ap = center_ch2;
 	}
 
-	/* 1 = SCA, 3 = SCB */
 	if (nl80211_chan_width_to_mhz(chandef.width) >= 40) {
 		pri40_freq = cfg80211_chandef_primary(&chandef,
 						      NL80211_CHAN_WIDTH_40, NULL);
 		if (pri40_freq > 0)
-			req.roc.sco = chan->center_freq < pri40_freq ? 1 : 3;
+			req.roc.sco = chan->center_freq < pri40_freq ?
+				       IEEE80211_HT_PARAM_CHA_SEC_ABOVE :
+				       IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 	}
 
 	switch (chan->band) {
@@ -2820,9 +2821,9 @@ int mt7925_mcu_config_sniffer(struct mt792x_vif *vif,
 		req.tlv.center_ch2 = ieee80211_frequency_to_channel(freq2);
 
 	if (req.tlv.control_ch < req.tlv.center_ch)
-		req.tlv.sco = 1; /* SCA */
+		req.tlv.sco = IEEE80211_HT_PARAM_CHA_SEC_ABOVE;
 	else if (req.tlv.control_ch > req.tlv.center_ch)
-		req.tlv.sco = 3; /* SCB */
+		req.tlv.sco = IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 
 	return mt76_mcu_send_msg(mphy->dev, MCU_UNI_CMD(SNIFFER),
 				 &req, sizeof(req), true);
@@ -2945,7 +2946,7 @@ void mt7925_mcu_bss_rlm_tlv(struct sk_buff *skb, struct mt76_phy *phy,
 	req->ht_op_info = 4; /* set HT 40M allowed */
 	req->rx_streams = hweight8(phy->antenna_mask);
 	req->center_chan2 = 0;
-	req->sco = 0;
+	req->sco = IEEE80211_HT_PARAM_CHA_SEC_NONE;
 	req->band = 1;
 
 	switch (band) {
@@ -2995,9 +2996,9 @@ void mt7925_mcu_bss_rlm_tlv(struct sk_buff *skb, struct mt76_phy *phy,
 	}
 
 	if (req->control_channel < req->center_chan)
-		req->sco = 1; /* SCA */
+		req->sco = IEEE80211_HT_PARAM_CHA_SEC_ABOVE;
 	else if (req->control_channel > req->center_chan)
-		req->sco = 3; /* SCB */
+		req->sco = IEEE80211_HT_PARAM_CHA_SEC_BELOW;
 }
 
 static struct sk_buff *
-- 
2.45.2

