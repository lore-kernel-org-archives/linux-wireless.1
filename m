Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346651;
	b=lruJom10QJN7aOUISAYE7eyaxTVgd9x8nSSb9gnN62lyFfDrZoA3hrIQ3ENRMOzontYa
	 2lSZsXIPmvvFodcjCDGLbCbsagdtVYKEx2nuR11ORNMdMh4bTx6PgQTGc7h0GRe5Lv6Wy
	 c69aFmD+L1fVRiHiQPMZIw7VuEOexMV3xK4Czm1ax9ctct13Hz6cwTy1oDvKX9CgenIKL
	 uwFuj0xnSbqQPt/kP5eoy+2urSFHRzhhEnBeKHBf0yvM6IkVmcAPXSohHm7VujI6HD1IL
	 iaQkqBhmqIcf/Makw+HrxSbHX88R/c4i6zP3/e/qhh60xwE2aBY1BZpUeFWj0z2+tjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346651;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=sdj8rcPy3pvARNB8tWAfXtCbBDLN2TdmfDFtv/r5wQA=;
	b=YJTiOv7WHM1ecekHbTOFFv25Tec/scmLaSsyuMANvyL9Bwpz8kGAou6X4OmhvAP/kYFV
	 8opl6c7dv4DWP+k1gC97BxRM7pvfoQo364zB/psICpoECIu0DU9rUls3zx0NACzMCwLtF
	 M5nSk6a4qElrbdQmv/9hBjs7fmgr8+O9xplE0oEmK7uIyH07yHwCDTpOxk2ZgyympiKEL
	 tjmvlG30yem9LIDQ1EzIAzXP+wo9stwU53z0DgJOupEgJOhYsToUkqvML4DQ5RbZUy3Z6
	 /jh2+ZN+xS0B/an6XUQ0B92LbkzMg0UZXIbbW+JJRQ+GVx1ykQGDpVD2bCq2rtayfBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TYVmjbl0;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9278606A690
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9278606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=TYVmjbl0
X-UUID: d5a90e76f89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=sdj8rcPy3pvARNB8tWAfXtCbBDLN2TdmfDFtv/r5wQA=;
	b=TYVmjbl06UDgk44GqYBQnoS5mZGgGTuCKVctURQ0JmMV8hHsJtbwZhcpHrc1A9ZrALt2GCTNNd47A/Z58JQn6dfoeqNl1bljBOv75oQwWx6p+pARECcEVaOzwy8onP5vEz13B0ZjmaCrw57dQWBhkZSN77uGMHqwRrWgpnlnBfM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ab9ae7db-8043-423e-ba49-57c1c5810684,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:97ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5a90e76f89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1056108304; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:22 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:22 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 13/22] wifi: mt76: mt7925: assign a per-MLD firmware link index
Date: Tue, 15 Dec 2026 22:57:02 +0800
Message-ID: <20261215145712.635341-14-emery.hsin@mediatek.com>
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

mt7925_mac_link_bss_add() used hweight16(mvif->valid_links) as the
firmware link index. mvif->valid_links is only updated after the add
loop, so the links added in one call all got the same index. After a
link was removed, a new link could also get the index of a link that is
still in use.

Have the caller pass the index instead: the lowest one that no remaining
link of the MLD uses. Also send it in the BSS_INFO basic TLV, which still
sent the BSS index, so that BSS_INFO and DEV_INFO carry the same value.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  | 26 +++++++++++++++----
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   |  2 +-
 2 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index f7eb24cbbfe6..3611b7e23db2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -389,7 +389,8 @@ static void mt7925_mac_link_bss_unwind(struct mt792x_dev *dev,
 
 static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 				   struct ieee80211_bss_conf *link_conf,
-				   struct mt792x_link_sta *mlink)
+				   struct mt792x_link_sta *mlink,
+				   u8 link_idx)
 {
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct ieee80211_vif *vif = link_conf->vif;
@@ -427,7 +428,10 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 
 	mconf->mt76.wmm_idx = ieee80211_vif_is_mld(vif) ?
 			      0 : mconf->mt76.idx % MT76_CONNAC_MAX_WMM_SETS;
-	mconf->mt76.link_idx = hweight16(mvif->valid_links);
+	/* Per-MLD 0-based link index for the firmware, independent of the
+	 * device-wide BSS index (mt76.idx).
+	 */
+	mconf->mt76.link_idx = ieee80211_vif_is_mld(vif) ? link_idx : 0;
 
 	if (mvif->phy->mt76->chandef.chan &&
 	    mvif->phy->mt76->chandef.chan->band != NL80211_BAND_2GHZ)
@@ -502,7 +506,7 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
 
-	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink);
+	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink, 0);
 	if (ret < 0) {
 		struct mt76_wcid *wcid = &mvif->sta.deflink.wcid;
 
@@ -2721,9 +2725,11 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	unsigned long rem = old_links & ~new_links;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt792x_phy *phy = mt792x_hw_phy(hw);
+	unsigned long added = 0, used_idx = 0;
+	unsigned long keep = old_links & ~rem;
 	struct ieee80211_bss_conf *link_conf;
-	unsigned long added = 0;
 	unsigned int link_id;
+	u8 link_idx;
 	int err;
 
 	if (old_links == new_links)
@@ -2771,6 +2777,13 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		mt792x_mac_link_bss_remove(dev, &mvif->bss_conf,
 					   &mvif->sta.deflink);
 
+	/* firmware link indexes still taken by the links that stay */
+	for_each_set_bit(link_id, &keep, IEEE80211_MLD_MAX_NUM_LINKS) {
+		mconf = mt76_dereference(mvif->link_conf[link_id], &dev->mt76);
+		if (mconf)
+			used_idx |= BIT(mconf->mt76.link_idx);
+	}
+
 	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		mconf = mconfs[link_id];
 		mlink = mlinks[link_id];
@@ -2779,7 +2792,10 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		rcu_assign_pointer(mvif->link_conf[link_id], mconf);
 		rcu_assign_pointer(mvif->sta.link[link_id], mlink);
 
-		err = mt7925_mac_link_bss_add(dev, link_conf, mlink);
+		link_idx = ffz(used_idx);
+		used_idx |= BIT(link_idx);
+
+		err = mt7925_mac_link_bss_add(dev, link_conf, mlink, link_idx);
 		if (err < 0)
 			goto free;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index d5239d12db76..09aae60e089b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3355,7 +3355,7 @@ mt7925_mcu_bss_basic_tlv(struct sk_buff *skb,
 	basic_req->bcn_interval = cpu_to_le16(link_conf->beacon_int);
 	basic_req->dtim_period = link_conf->dtim_period;
 	basic_req->bmc_tx_wlan_idx = cpu_to_le16(bmc_tx_wlan_idx);
-	basic_req->link_idx = mconf->mt76.idx;
+	basic_req->link_idx = mconf->mt76.link_idx;
 	basic_req->sta_idx = cpu_to_le16(sta_wlan_idx);
 	basic_req->omac_idx = mconf->mt76.omac_idx;
 	basic_req->band_idx = mconf->mt76.band_idx;
-- 
2.45.2

