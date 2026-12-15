Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346652;
	b=Hpj50dREo9jD9IpZQ1qRzfTyNJq1g5rzwqGHV7bYqk+o68q+D6tdwZaodUzheKtkTRUB
	 QNNfaSQPRbBDPb5HdTFPycVoHTwcLL/NEavdo42Y1z7+9IW/5Aqe0VRGO8YdbfSmmOFVE
	 ediKDdV5zLLZJERthKRFaW093zEWSxc61SvnlppljCgObvRpNznvL4/zqlRY+axhgOqof
	 AicfeyOHx+alNFyfzQHCQTwV+sQCTjqTHgTDNK9lhn5J3UDTOZ2qm8DnFYzt/ckXz36P8
	 7wjo5DdC1B0s19+3JWOlz16pY17ow8BwljPESsI+WPLXAE6oPlEse+rPxT4NOadHVmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346652;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=qeeBsP/pBx1lbSSr9nD1dTzhp5gLtBlpuMDinFXfiJA=;
	b=lcSYwZtuGM24g4AQ826YPOd6wuHoIujjiSCvlu8NHGvCD60GGgYju8tZJaq/BIzx6xcu
	 guK92uBGuBky/huCHNra+0TOXuL7JzT3vDupoW4njGa9bKaoQy5HCMF/zjZIFVswNzRke
	 msvtOhvUj0yvnMgXV5JDI4ihkEkfQM0n2XX4QSffjAsS6/E+YLBES68tC/U2imDkhWVAi
	 26NfxJWBlbHi8bvt1gReXjBXSsvNUtdj5/iI6pYbzNoJEWL5U5PFdnY8G47LqQjMOBRfr
	 R9xO8kKmdtmo9JNZQOgy93gwCH9WpEx07IeqrJzLRoycAfackamImv3hW7DwB/0gxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="FFDF/Cx/";
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E729D606A6BC
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E729D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=FFDF/Cx/
X-UUID: d6877b0cf89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=qeeBsP/pBx1lbSSr9nD1dTzhp5gLtBlpuMDinFXfiJA=;
	b=FFDF/Cx/YLBjKVHsOl9cO94WoGe038M0gTXyaC+cerYact0wgLk+WOFANP+1YNjNCzsjpIi2TSqRK4EzAVaKVwdIxXaAEz/AKOlt3UigSsXXif85BP9Nlhq5MK+GyBnIsV7j8usdk/dY0OLMCfB3pMAEjGbyUBvMhuVwBRV/6GU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:dcd6dacf-7c08-420e-a9b9-f668b65906c9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:99ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d6877b0cf89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1234022085; Tue, 15 Dec 2026 22:57:24 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:23 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 21/22] wifi: mt76: mt7925: remap hybrid-MLO TX to the primary link OMAC
Date: Tue, 15 Dec 2026 22:57:10 +0800
Message-ID: <20261215145712.635341-22-emery.hsin@mediatek.com>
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

In 3-link hybrid MLO the firmware aggregates all links under the primary
link OMAC. Derive the OM remap index from valid_links when the BSS MLD
TLV is built, set it in the TLV and the TXD (OM_MAP is BIT(8) on MT7927,
BIT(9) on the others), and enable hybrid mode in the TLV. Nothing changes
without MT792x_CHIP_CAP_MLO_HYBRID_EN.

On deactivate clear the group, link, remap and hybrid mode of the BSS
MLD TLV, so the firmware drops the OM remap and the deflink TX OWN_MAC
no longer points at the old MLO primary OMAC after a reconnect.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/mac.c   | 13 +++++++++-
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  5 ++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 24 ++++++++++++++-----
 drivers/net/wireless/mediatek/mt76/mt792x.h   |  5 ++++
 4 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 27088c921610..7bbeaec60023 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -874,6 +874,7 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 	bool inband_disc = !!(changed & (BSS_CHANGED_UNSOL_BCAST_PROBE_RESP |
 					 BSS_CHANGED_FILS_DISCOVERY));
 	struct mt792x_bss_conf *mconf;
+	u32 om_map = 0;
 
 	mconf = vif ? mt792x_vif_to_link_rcu((struct mt792x_vif *)vif->drv_priv,
 					     wcid->link_id) : NULL;
@@ -885,6 +886,16 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 		band_idx = mvif->band_idx;
 	}
 
+	/* hybrid MLO: send every link under the primary OMAC via the OM remap
+	 * table
+	 */
+	if (mconf && mconf->om_remap_idx != MT792x_OM_REMAP_IDX_NONE) {
+		omac_idx = mconf->om_remap_idx;
+		/* OM_MAP is BIT(8) on MT7927, BIT(9) on the others */
+		om_map = is_mt7925(dev) || is_mt7928(dev) ?
+			 MT_TXD2_OWN_MAC_MAP_V2 : MT_TXD2_OWN_MAC_MAP;
+	}
+
 	if (inband_disc) {
 		p_fmt = MT_TX_TYPE_FW;
 		q_idx = MT_LMAC_ALTX0;
@@ -917,7 +928,7 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 		val |= FIELD_PREP(MT_TXD1_TGID, band_idx);
 
 	txwi[1] = cpu_to_le32(val);
-	txwi[2] = 0;
+	txwi[2] = cpu_to_le32(om_map);
 
 	val = FIELD_PREP(MT_TXD3_REM_TX_COUNT, 15);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 4dd960b166df..64548bd2bcdf 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -414,6 +414,11 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 		mconf->mt76.omac_idx = mvif->bss_conf.mt76.idx;
 	else
 		mconf->mt76.omac_idx = mconf->mt76.idx;
+	/* The hybrid-MLO TX OM remap index is derived per BSS_INFO from the
+	 * current valid_links in mt7925_mcu_bss_mld_tlv(), not here: the deflink
+	 * is added before the MLD exists.
+	 */
+	mconf->om_remap_idx = MT792x_OM_REMAP_IDX_NONE;
 	mconf->mt76.band_idx = MT792x_BAND_AUTO;
 
 	mconf->absent = false;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 9e5106f17f1b..b9312c7f6077 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3558,18 +3558,21 @@ mt7925_mcu_bss_bmc_tlv(struct sk_buff *skb, struct mt792x_phy *phy,
 
 static void
 mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
-		       struct ieee80211_bss_conf *link_conf)
+		       struct ieee80211_bss_conf *link_conf, bool enable)
 {
 	struct ieee80211_vif *vif = link_conf->vif;
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct mt792x_vif *mvif = (struct mt792x_vif *)link_conf->vif->drv_priv;
 	struct mt792x_phy *phy = mvif->phy;
 	struct bss_mld_tlv *mld;
+	bool is_mld, is_hybrid;
 	struct tlv *tlv;
-	bool is_mld;
 
-	is_mld = ieee80211_vif_is_mld(link_conf->vif) ||
-		 (hweight16(mvif->valid_links) > 1);
+	/* deactivate drops the MLD and its OM remap */
+	is_mld = enable && (ieee80211_vif_is_mld(link_conf->vif) ||
+			    (hweight16(mvif->valid_links) > 1));
+	is_hybrid = enable &&
+		    mt7925_mlo_is_3_links_hybrid(phy, mvif->valid_links);
 
 	tlv = mt76_connac_mcu_add_tlv(skb, UNI_BSS_INFO_MLD, sizeof(*mld));
 	mld = (struct bss_mld_tlv *)tlv;
@@ -3578,7 +3581,16 @@ mt7925_mcu_bss_mld_tlv(struct sk_buff *skb,
 	/* apply the index of the primary link */
 	mld->group_mld_id = is_mld ? mvif->bss_conf.mt76.idx : 0xff;
 	mld->own_mld_id = mconf->mt76.idx + 32;
-	mld->remap_idx = 0xff;
+	/* Hybrid MLO remaps every link's TX OWN_MAC to the primary link OMAC;
+	 * derive it here from the current valid_links so the deflink (added
+	 * before the MLD existed) is covered too, and cache it for the TX path.
+	 */
+	mld->remap_idx = is_hybrid ? mvif->bss_conf.mt76.omac_idx :
+				     MT792x_OM_REMAP_IDX_NONE;
+	mconf->om_remap_idx = mld->remap_idx;
+
+	/* enable hybrid MLO in firmware */
+	mld->hybrid_mode = is_hybrid;
 
 	/* single active link, STR is not supported */
 	mld->max_link_num = 0;
@@ -3724,7 +3736,7 @@ int mt7925_mcu_add_bss_info_sta(struct mt792x_phy *phy,
 	mt7925_mcu_bss_sec_tlv(skb, link_conf);
 	mt7925_mcu_bss_bmc_tlv(skb, phy, ctx, link_conf);
 	mt7925_mcu_bss_qos_tlv(skb, link_conf);
-	mt7925_mcu_bss_mld_tlv(skb, link_conf);
+	mt7925_mcu_bss_mld_tlv(skb, link_conf, enable);
 	mt7925_mcu_bss_ifs_tlv(skb, link_conf);
 
 	if (link_conf->he_support) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 08735671cb09..0a007abedaee 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -95,6 +95,9 @@ enum mt792x_chip_cap {
 #define MT792x_SDIO_HDR_TX_BYTES	GENMASK(15, 0)
 #define MT792x_SDIO_HDR_PKT_TYPE	GENMASK(17, 16)
 
+/* no OM remap */
+#define MT792x_OM_REMAP_IDX_NONE	0xff
+
 struct mt792x_vif;
 struct mt792x_sta;
 
@@ -207,6 +210,8 @@ struct mt792x_bss_conf {
 	bool dev_active;
 
 	bool absent;
+	/* TX OM remap index, MT792x_OM_REMAP_IDX_NONE if none */
+	u8 om_remap_idx;
 
 	/* For group-addressed frames that are sent outside a TXQ */
 	struct mt792x_link_sta bmc;
-- 
2.45.2

