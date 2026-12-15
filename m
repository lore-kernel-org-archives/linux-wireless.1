Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346652;
	b=HNwHNx30Unv/XWfufLXTxYmLx0/sR1x/QEm1BFUVzMeii2h5jpxoi4YnWHifYODHRu9d
	 p4Y4/T697q0T/7TBX3G60Co5M/sBhgP25QdPGLHcw/JgUODfnTJpO/0j/9b3+26JFAEGb
	 BT6TWSFCySUOHMm5UQsX7lSsN63IJ+iuWZzWIgboJUc8IWgHA12zCWEqKrthP1Tep7WUc
	 v7Z07TpKG0BCdwmwe99WS0ea3fLBh3v3k7JKO+osHxBM93lXNehk9W+2xh3o2kmGdqsOq
	 NExhfRW4xzwlc+4T2N1pXkv5R4FB27h486HVFW8e/JrOL3y0KZvQ8t0BsvYawrYjJDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346652;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=Q57IXm4IC+jaoTTMJUh54sn36UWCqOxbrvAT7MB65Lo=;
	b=xqZaZlfE+0m6fiympey6E637+iG5YD6YcqLtWNU+Ng5IEGKD5AbK9eSABJz7RwIv8Jkf
	 W21l2vD486V88QgrYpMA1TBkv0CmRzlSVzGqfr8Z14HmpjuNPhvEVlmpugk3U08ox3hIB
	 1koc7VNzLPCYO3I8lRZBBH//e7sM5Rjda+H9jifX3yKiXcR4pbOyV/sdcuWY7Hf8WhwN1
	 2oPqw7eHaId6Ev16CXLN6DC/zijXTc3/8jSuRUvZqy+PMqACTgcXSH5iWCW1i0g+EU9fD
	 jusNcRln5l8v2w/oSrfoKKRdtM+UwjDtDBJ25MK1Wgtl8Zz/3OtOQndhlfJbHcpUAVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hRLpxFJe;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F047E606A69A
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F047E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=hRLpxFJe
X-UUID: d58e7624f89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=Q57IXm4IC+jaoTTMJUh54sn36UWCqOxbrvAT7MB65Lo=;
	b=hRLpxFJeygYLX3q+9+tzYDquvlC5fRx7J4o5K25BWyo6yidsjIwIhI0tI3XP/r0ip3xmNrnSApsO3W06YN1mS/ALO8XS9hIZQDZV7FioVPFwEhbwhk1pq6cQjynZXeaw8z/d76rCoOl9fHDzwNHIZxD4hsRF3M0T2ZydRWWukDQ=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a8114154-c188-4c8b-8fa6-ce13501943cf,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9bef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d58e7624f89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1810118434; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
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
Subject: [PATCH v2 12/22] wifi: mt76: mt7925: describe the whole MLD in the STA/BSS MLD TLVs
Date: Tue, 15 Dec 2026 22:57:01 +0800
Message-ID: <20261215145712.635341-13-emery.hsin@mediatek.com>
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

The firmware drops a per-link STA_REC update with link_num == 1, so
mid-add links were never registered. Describe every existing link in
the MLD TLV (now up to 3 links), and limit EMLSR to fewer than 3 links.
Keep recording the link of the secondary entry in msta->seclink_id, so
that mt7925_mac_sta_deflink_move() still prefers it.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 107 +++++++++---------
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |   2 +-
 .../wireless/mediatek/mt76/mt7925/mt7925.h    |  11 ++
 3 files changed, 63 insertions(+), 57 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 5e5a97551061..d5239d12db76 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -2613,7 +2613,7 @@ mt7925_mcu_sta_eht_mld_tlv(struct sk_buff *skb,
 		  (ext_capa->eml_capabilities & (IEEE80211_EML_CAP_EML_PADDING_DELAY |
 						IEEE80211_EML_CAP_EML_TRANSITION_DELAY));
 
-	if (eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP) {
+	if (mt7925_mlo_is_emlsr(mvif->phy, vif)) {
 		eht_mld->eml_cap[0] = u16_get_bits(eml_cap, GENMASK(7, 0));
 		eht_mld->eml_cap[1] = u16_get_bits(eml_cap, GENMASK(15, 8));
 	} else {
@@ -2625,86 +2625,77 @@ static void
 mt7925_mcu_sta_mld_tlv(struct sk_buff *skb,
 		       struct ieee80211_vif *vif,
 		       struct ieee80211_sta *sta,
-		       struct mt792x_bss_conf *mconf,
 		       struct mt792x_link_sta *mlink,
 		       struct mt792x_link_sta *pending)
 {
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
-	struct mt792x_link_sta *mlink_pri = NULL;
-	struct mt792x_bss_conf *mconf_pri = NULL;
 	struct mt792x_dev *dev = mvif->phy->dev;
-	unsigned long valid = msta->valid_links;
+	unsigned long valid = mvif->valid_links;
+	struct mt792x_link_sta *pri_mlink;
+	struct mt792x_bss_conf *mconf;
+	unsigned int link_id, cnt = 0;
 	struct sta_rec_mld *mld;
-	unsigned int link_id;
 	struct tlv *tlv;
-	u8 max_links;
-	u8 cnt = 0;
-
-	if (msta->deflink_id != IEEE80211_LINK_UNSPECIFIED) {
-		mlink_pri = mt792x_sta_to_link(msta, msta->deflink_id);
-		mconf_pri = mt792x_vif_to_link(mvif, msta->deflink_id);
-	}
-
-	/* If caller is operating on deflink, reuse its mconf as primary. */
-	if (!mlink_pri && mlink == &msta->deflink) {
-		mlink_pri = mlink;
-		mconf_pri = mconf;
-	}
-
-	if (!mlink_pri) {
-		dev_warn_ratelimited(dev->mt76.dev,
-				     "mt7925: MLD_TLV_LINK skip (no primary mconf) sta=%pM\n",
-			sta->addr);
-		return;
-	}
 
 	tlv = mt76_connac_mcu_add_tlv(skb, STA_REC_MLD, sizeof(*mld));
 	mld = (struct sta_rec_mld *)tlv;
 	memcpy(mld->mac_addr, sta->addr, ETH_ALEN);
 
-	mld->primary_id = cpu_to_le16(mlink_pri->wcid.idx);
-	mld->wlan_id = cpu_to_le16(mlink_pri->wcid.idx);
-
-	/* Always encode primary link first. */
-	mld->link[cnt].wlan_id = cpu_to_le16(mlink_pri->wcid.idx);
-	mld->link[cnt++].bss_idx = mconf_pri->mt76.idx;
-
-	max_links = ARRAY_SIZE(mld->link);
-
-	/* A link being added is not set in msta->valid_links yet */
-	if (pending && pending != mlink_pri)
-		valid |= BIT(pending->wcid.link_id);
+	/* primary_id is the wcid of the primary link; the link being added is
+	 * not in msta->link[] yet.
+	 */
+	pri_mlink = (mlink && mlink->wcid.link_id == msta->deflink_id) ?
+		    mlink : mt792x_sta_to_link(msta, msta->deflink_id);
+	if (!pri_mlink && pending && pending->wcid.link_id == msta->deflink_id)
+		pri_mlink = pending;
+	if (!pri_mlink)
+		pri_mlink = &msta->deflink;
+
+	mld->primary_id = cpu_to_le16(pri_mlink->wcid.idx);
+	/* secondary defaults to primary for a single link */
+	mld->secondary_id = cpu_to_le16(pri_mlink->wcid.idx);
+	mld->wlan_id = cpu_to_le16(pri_mlink->wcid.idx);
+
+	/* Describe every link, primary first; firmware ignores an MLD TLV
+	 * with link_num == 1.
+	 */
+	mconf = mt792x_vif_to_link(mvif, msta->deflink_id);
+	mld->link[cnt].wlan_id = cpu_to_le16(pri_mlink->wcid.idx);
+	mld->link[cnt++].bss_idx = mconf->mt76.idx;
 
+	/* mt7925_mac_sta_deflink_move() prefers the secondary link */
 	msta->seclink_id = IEEE80211_LINK_UNSPECIFIED;
 	for_each_set_bit(link_id, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
-		struct mt792x_link_sta *mlink_sec;
-		struct mt792x_bss_conf *mconf_sec;
+		struct mt792x_link_sta *mlink_i;
 
-		if (cnt == max_links)
+		if (cnt == ARRAY_SIZE(mld->link))
 			break;
 
 		if (link_id == msta->deflink_id)
 			continue;
 
-		mlink_sec = mt792x_sta_to_link(msta, link_id);
-		if (!mlink_sec && pending && link_id == pending->wcid.link_id)
-			mlink_sec = pending;
-		if (!mlink_sec || mlink_sec == mlink_pri)
+		/* the link being added is not in msta->link[] yet, the
+		 * caller passes it in as mlink or pending
+		 */
+		mlink_i = (mlink && mlink->wcid.link_id == link_id) ?
+			  mlink : mt792x_sta_to_link(msta, link_id);
+		if (!mlink_i && pending && pending->wcid.link_id == link_id)
+			mlink_i = pending;
+		if (!mlink_i || mlink_i == pri_mlink)
 			continue;
 
-		mconf_sec = rcu_dereference_protected(mvif->link_conf[link_id],
-						      lockdep_is_held(&dev->mt76.mutex));
-		if (!mconf_sec)
+		mconf = mt76_dereference(mvif->link_conf[link_id], &dev->mt76);
+		if (!mconf)
 			continue;
 
 		if (cnt == 1) {
-			mld->secondary_id = cpu_to_le16(mlink_sec->wcid.idx);
+			mld->secondary_id = cpu_to_le16(mlink_i->wcid.idx);
 			msta->seclink_id = link_id;
 		}
 
-		mld->link[cnt].wlan_id = cpu_to_le16(mlink_sec->wcid.idx);
-		mld->link[cnt++].bss_idx = mconf_sec->mt76.idx;
+		mld->link[cnt].wlan_id = cpu_to_le16(mlink_i->wcid.idx);
+		mld->link[cnt++].bss_idx = mconf->mt76.idx;
 	}
 
 	mld->link_num = cnt;
@@ -2766,10 +2757,12 @@ mt7925_mcu_sta_cmd(struct mt76_phy *phy,
 					    info->vif, info->rcpi,
 					    info->state);
 
-		if (info->state != MT76_STA_INFO_STATE_NONE) {
+		/* A non-MLD vif needs no MLD TLVs */
+		if (info->state != MT76_STA_INFO_STATE_NONE &&
+		    ieee80211_vif_is_mld(info->vif)) {
 			mt7925_mcu_sta_mld_tlv(skb, info->vif,
-					       info->link_sta->sta,
-					       mconf, mlink, pending);
+					       info->link_sta->sta, mlink,
+					       pending);
 
 			mt7925_mcu_sta_eht_mld_tlv(skb, info->vif, info->link_sta->sta);
 		}
@@ -3508,8 +3501,10 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	mld->own_mld_id = mconf->mt76.idx + 32;
 	mld->remap_idx = 0xff;
 
-	if ((phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) &&
-	    (vif->cfg.eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP))
+	/* single active link, STR is not supported */
+	mld->max_link_num = 0;
+
+	if (mt7925_mlo_is_emlsr(phy, vif))
 		mld->eml_enable = mt7925_emlsr_oui_allowed(phy, link_conf);
 	else
 		mld->eml_enable = 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index cda3cee843be..9d39a02ff093 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -530,7 +530,7 @@ struct sta_rec_mld {
 		__le16 wlan_id;
 		u8 bss_idx;
 		u8 rsv;
-	} __packed link[2];
+	} __packed link[3];
 } __packed;
 
 struct sta_rec_eht_mld {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
index f22358ba1ac7..df4891f815cf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mt7925.h
@@ -305,6 +305,17 @@ mt7925_mlo_is_3_links_hybrid(struct mt792x_phy *phy, u16 links)
 	       hweight16(links) >= 3;
 }
 
+/* EMLSR runs on two links with an EMLSR capable AP */
+static inline bool
+mt7925_mlo_is_emlsr(struct mt792x_phy *phy, struct ieee80211_vif *vif)
+{
+	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
+
+	return (phy->chip_cap & BIT_ULL(MT792x_CHIP_CAP_MLO_EML_EN)) &&
+	       (vif->cfg.eml_cap & IEEE80211_EML_CAP_EMLSR_SUPP) &&
+	       hweight16(mvif->valid_links) < 3;
+}
+
 extern const struct ieee80211_ops mt7925_ops;
 
 int __mt7925_start(struct mt792x_phy *phy);
-- 
2.45.2

