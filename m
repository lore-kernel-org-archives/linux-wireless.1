Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346654;
	b=QqKEJA4JVytVwGSXMqOnQdcNir/ffQk6ZDhdffbEz7kui3GvViP9jT6d7o1sTsDplDO6
	 VvhQCRV2jKYaUineasG1f6q4bF6oFthmDpTxHWQJ+n6tfXl+EM0nJHaGC9+K63NENKYNL
	 X/Xcezom0djNasiyIHBF5Td/tgCtsiGaahEHUz6FxjzRljZK5jBW63biB8HkASoDmYITx
	 nIlOrhssszLtcGQRIVzKPcSOyQs2pA2dDzv26hQN7oGbCl3v+UYMAxL+zenOq+1/wkCLn
	 RSsFABdVLo5Oi85Yhy4Jkh+UF5PQtZZTjw1kIZiyKTz9d5AWNRoYorZNhjIcJfnfw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346654;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=TnbDp8hxGGBAVJdzdzpWsCElfcudVNMOgZZLsbJudRI=;
	b=d19gSmB5XVVi3ews9Ed1No4xfS2MwobxmDoLAMdTBMFA6IaTQxtSfkQ6xjAUnVZxww7B
	 somVmgf1vMn+oYwW16OdyyPWDR1weZ29ZqMaWNVdYznZu3mN+ddoGbzNy0ofaSn1C9Aqk
	 o0NcEz1tS/+6qn3nXgOeVJrhPdUZs3cTLE05wS15D3R7Bckf/SPxzf8Zre4hQRnY0K6ak
	 2Y/TQ6HSdTaLTjvsRXhZ/YH+pubR8EDPXc8hZLnSiLvDetWMqTyeUQQur0vFd54tu7AE3
	 c5XCbYDW7jOzsMVxtUQmAN8A+8fZEvVIVsrFs+iCcx0LzcZNCP/Gt2AdhYX1pw3HLgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qQWEhFxO;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FE2606A695
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FE2606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qQWEhFxO
X-UUID: d49409b4f89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=TnbDp8hxGGBAVJdzdzpWsCElfcudVNMOgZZLsbJudRI=;
	b=qQWEhFxOozwD0qj9wnJooaCE649s6CoBapFnKbyyfzJpVFLafB5vr7Ky/5cx4U6Cv0MNH6WCC1P0Y1ePZ9uRPzKd+aF1Pe9wEUo56Y1F5E+iqUBkMyIGlEfCy7be2gr4cK+BYKPN6nimqDWTP6iD3YVUVpGtcQFqDMEZhSpJQWs=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:90bed5d7-6e29-45df-9546-8a1d04f6ef53,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:61a3d4cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d49409b4f89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1746329113; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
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
Subject: [PATCH v2 01/22] wifi: mt76: mt7925: fix the basic rate sent in the STA phy TLV
Date: Tue, 15 Dec 2026 22:56:50 +0800
Message-ID: <20261215145712.635341-2-emery.hsin@mediatek.com>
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

phy->basic_rate took link_conf->basic_rates, indexes into the mac80211
rate table of the band, but the firmware reads its own rate set and pinned
the MMPDU rate to CCK 1M on 5/6 GHz. Convert the BSS basic rates to the
firmware rate set; a NAN vif gets them from the NAN PHY setting instead.

Fixes: 479146078a21 ("wifi: mt76: mt7925: fix connect to 80211b mode fail in 2Ghz band")
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 40 ++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 96a03f5fcb93..a8c6540dd16c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2255,18 +2255,45 @@ mt7925_mcu_sta_amsdu_tlv(struct sk_buff *skb,
 	}
 }
 
+/* Convert the basic rates of a BSS, indexes into the mac80211 rate table of
+ * the band, to the firmware rate set. fw_rates[] lists the rates of the
+ * firmware rate set bits in order, in units of 100 kbps.
+ */
+static u16
+mt7925_mcu_basic_rate_set(struct ieee80211_supported_band *sband,
+			  u32 basic_rates)
+{
+	static const u16 fw_rates[] = {
+		10, 20, 55, 110, 220, 330,		/* CCK */
+		60, 90, 120, 180, 240, 360, 480, 540,	/* OFDM */
+	};
+	unsigned long basic = basic_rates;
+	u16 rate_set = 0;
+	int i, j;
+
+	for_each_set_bit(i, &basic, sband->n_bitrates)
+		for (j = 0; j < ARRAY_SIZE(fw_rates); j++)
+			if (sband->bitrates[i].bitrate == fw_rates[j])
+				rate_set |= BIT(j);
+
+	return rate_set;
+}
+
 static void
 mt7925_mcu_sta_phy_tlv(struct sk_buff *skb,
 		       struct ieee80211_vif *vif,
 		       struct ieee80211_link_sta *link_sta)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+	struct wiphy *wiphy = mvif->phy->mt76->hw->wiphy;
 	struct ieee80211_bss_conf *link_conf;
 	struct cfg80211_chan_def *chandef;
 	struct mt792x_bss_conf *mconf;
 	struct sta_rec_phy *phy;
+	enum nl80211_band band;
 	struct tlv *tlv;
 	u8 af = 0, mm = 0;
+	u16 basic_rate;
 
 	link_conf = mt792x_vif_to_bss_conf(vif, link_sta->link_id);
 	mconf = mt792x_vif_to_link(mvif, link_sta->link_id);
@@ -2287,7 +2314,18 @@ mt7925_mcu_sta_phy_tlv(struct sk_buff *skb,
 							    link_sta);
 	}
 
-	phy->basic_rate = cpu_to_le16((u16)link_conf->basic_rates);
+	/* A NAN vif has no channel or BSS basic rates; its basic rates are set
+	 * by mt7925_nan_update_phy_setting(), so leave the field at 0 here.
+	 */
+	if (!mt7925_vif_is_nan(vif)) {
+		band = chandef->chan->band;
+		basic_rate = mt7925_mcu_basic_rate_set(wiphy->bands[band],
+						       link_conf->basic_rates);
+		if (!basic_rate)
+			basic_rate = band == NL80211_BAND_2GHZ ?
+				     HR_DSSS_ERP_BASIC_RATE : OFDM_BASIC_RATE;
+		phy->basic_rate = cpu_to_le16(basic_rate);
+	}
 	if (link_sta->ht_cap.ht_supported) {
 		af = link_sta->ht_cap.ampdu_factor;
 		mm = link_sta->ht_cap.ampdu_density;
-- 
2.45.2

