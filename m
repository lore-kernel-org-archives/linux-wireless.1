Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966687;
	b=ua5XR0NZS1fcarqI+4/CoS1MLWuxgWLuWXA3J9zDxmT1W4GymJeePDml7k7UchQUH9Cu
	 gvQu7Pj2IHVw3OyIzdWQo9qJUKVYnyw9ND4meF2IdpRGzUpj2UcsYu44cvoyAuDIf3Q5+
	 1h+5uBAZiP0r1tWgseKbEMzmYeZmAnzOtCYo1mAHvC+97D0s720O+za9aDD97hWgbhKTj
	 DSFMk+LUo7SwdJ7LTNugZXXslZO83irHdvVdQiVFUDneza4oxKttNSsrDd4M841R2aSQH
	 XfIPk0pszdlBGw1OVyAOE9qU4fA3W47PPEc1BdakhIS9VP3AXBNTFPQLa32g+Jx2YlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966687;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=SudLqTZVzgPjo55QJfOt2tRojfAFH3guH/AcTJY1Baw=;
	b=XfO8TvH0b/raIE306Yqjg2GruTgaT72BgpJFQlT8YwDJgQxSJwjJ0S9HCO/PdhGMyplN
	 6WOnQF7fnGNRqxvT5OzYMjaDCjtOnwbI3qZxn2fl9xSmPfDPfzsV7fPRvZ3QO9qoAwDp5
	 10ePkwde0c+gDPCaE+OcY8xpTdkVcFyAfnk+FHykFF3L36SsMCELcoA5wCMPs0smMgt/8
	 olLQ/Na4eWaN76qtnWrjk35c3I/wkvlTbzyba5+wnQTIC+4iS2RwiM2oWtcmiaOgrmjOO
	 3saKoB3tQe+PTT0ZNLFu38SnhV0rUOpdgbkKaLo9EpODD3vZQ7mvB6Qcu/hsg4Funqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PXrx7FcY;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82BC606A323
	for <linux-wireless@vger.kernel.org>; Sun, 29 Nov 2026 15:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82BC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=PXrx7FcY
X-UUID: d8071f8aec0a11f1b9cf3d4034dccee2-20261129
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=SudLqTZVzgPjo55QJfOt2tRojfAFH3guH/AcTJY1Baw=;
	b=PXrx7FcY+mP5eh2QUHsCL2+iVM0WWIBNOnc/IpRN+rEl/CtS10xPEBbY5sljnBNAoRpysWrrFpjPCu8axYpyj9YRa41qNuygj8v+JZppp1cwJFn2Ln6koTg5luAXN0CjWfg3i8vyfrxKj9f7JifjVcvX/MgGaVeMW6VPFVJlmYE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:b3d71dbf-6465-4eed-aa4a-8068320cf05b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:5df07f31-f289-4656-bb36-27baf4489f11,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,CO
	L:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d8071f8aec0a11f1b9cf3d4034dccee2-20261129
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1763189461; Sun, 29 Nov 2026 23:37:54 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 29 Nov 2026 23:37:53 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 29 Nov 2026 23:37:53 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [mt76-next,2/2] wifi: mt76: mt7921: use the BSS channel definition for ROC requests
Date: Sun, 29 Nov 2026 23:37:35 +0800
Message-ID: <20261129153735.2141924-3-emery.hsin@mediatek.com>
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

The ROC request always carried a 20 MHz bandwidth and a secondary channel
offset that was always 0. Use the chandef of the BSS channel context when
joining on the BSS channel, and a 20 MHz no-HT chandef otherwise, as
mt7925 does. Fill the bandwidth from the firmware channel width enum.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7921/mcu.c   | 51 +++++++++++++++----
 1 file changed, 42 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
index 77d3c07486cb..6171fa567d6b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
@@ -848,12 +848,29 @@ int mt7921_mcu_set_tx(struct mt792x_dev *dev, struct ieee80211_vif *vif)
 				 &req_mu, sizeof(req_mu), false);
 }
 
+static void
+mt7921_mcu_roc_chandef(struct mt792x_vif *vif, struct ieee80211_channel *chan,
+		       enum mt7921_roc_req type, struct cfg80211_chan_def *chandef)
+{
+	struct mt76_vif_link *mlink = &vif->bss_conf.mt76;
+
+	if (type == MT7921_ROC_REQ_JOIN && mlink->ctx &&
+	    mlink->ctx->def.chan == chan) {
+		*chandef = mlink->ctx->def;
+		return;
+	}
+
+	cfg80211_chandef_create(chandef, chan, NL80211_CHAN_NO_HT);
+}
+
 int mt7921_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_vif *vif,
 		       struct ieee80211_channel *chan, int duration,
 		       enum mt7921_roc_req type, u8 token_id)
 {
-	int center_ch = ieee80211_frequency_to_channel(chan->center_freq);
 	struct mt792x_dev *dev = phy->dev;
+	struct cfg80211_chan_def chandef;
+	int center_ch, pri40_freq;
+	u8 bw;
 	struct {
 		struct {
 			u8 rsv[4];
@@ -886,18 +903,34 @@ int mt7921_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_vif *vif,
 			.maxinterval = cpu_to_le32(duration),
 			.bss_idx = vif->bss_conf.mt76.idx,
 			.control_channel = chan->hw_value,
-			.bw = CMD_CBW_20MHZ,
-			.bw_from_ap = CMD_CBW_20MHZ,
-			.center_chan = center_ch,
-			.center_chan_from_ap = center_ch,
 			.dbdcband = 0xff, /* auto */
 		},
 	};
 
-	if (chan->hw_value < center_ch)
-		req.roc.sco = 1; /* SCA */
-	else if (chan->hw_value > center_ch)
-		req.roc.sco = 3; /* SCB */
+	mt7921_mcu_roc_chandef(vif, chan, type, &chandef);
+	center_ch = ieee80211_frequency_to_channel(chandef.center_freq1);
+	bw = mt792x_chandef_to_cw(&chandef);
+
+	req.roc.bw = bw;
+	req.roc.bw_from_ap = bw;
+	req.roc.center_chan = center_ch;
+	req.roc.center_chan_from_ap = center_ch;
+
+	if (chandef.center_freq2) {
+		u8 center_ch2 = ieee80211_frequency_to_channel(chandef.center_freq2);
+
+		req.roc.center_chan2 = center_ch2;
+		req.roc.center_chan2_from_ap = center_ch2;
+	}
+
+	if (nl80211_chan_width_to_mhz(chandef.width) >= 40) {
+		pri40_freq = cfg80211_chandef_primary(&chandef,
+						      NL80211_CHAN_WIDTH_40, NULL);
+		if (pri40_freq > 0)
+			req.roc.sco = chan->center_freq < pri40_freq ?
+				      IEEE80211_HT_PARAM_CHA_SEC_ABOVE :
+				      IEEE80211_HT_PARAM_CHA_SEC_BELOW;
+	}
 
 	switch (chan->band) {
 	case NL80211_BAND_6GHZ:
-- 
2.45.2

