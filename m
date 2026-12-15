Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346648;
	b=dqBFCSM8znBVmrVOx/AAwu9b8HwmTI+rHwwAgnGK0mQGlWHC7sVdU2gdYmj4g/+yEZjo
	 Pd6HZLDGG1XGNSQE+80D+5KXBX6g24lWNmfR5U49G2H/pTZunH4TYqHhBBQ8rg5Agdq7J
	 basIFI7iyYvh6f0uhbdyJ0dpWSZl+toeh5IvYuRdZ9KoR5E/0/VdUDOkPiQeECq7s3ele
	 QICcGxVn1EFZ4zFCWpHgG7pEWLzrKNrtvRPGctZ15LdB7RpPqAHf5EqHocvD7/LZnBLit
	 HAPmLwlBA2Nkb0KfJRNiNV+ASSzfzT3yFXlVLr9/5laqdlaNQjBCnOo4h7J3GjCK8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346648;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=NWSjRPCOFCCg51beuPZuvr6Z7I8WPUeEZ4Oh77o5Xas=;
	b=syHjUXc/WJAbGKhDs5JrH5yjE1HCMNcedk1ZcGDpa6yqoo/Rs5t7JMtx5QpwEpqO0StD
	 f9qkNI+x8OT6oollmOqO7UfDcmz9LBsaF6F40w6VAzGih89vpWH+GJ8+8Dh+SUxcYDWkO
	 82rqQQrzalEYep5bpH/i97TP3/N6puRfHbIKlU+DZgAI0NmslaQbIdv9GIpOLgu6LaNtk
	 Ea7Jqhe3Bb5F0cE70wuMjvCoFOT9/OWeC/idKA1VwERCQXwiPY2WIjC+4VZ6CVslnEkVk
	 HZG4Oh+1DwWwUZoweG1E6iW0d+yPsLJvis/mTv4R+YI91CKJBqY49nFuE80pisODK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=EHrNApJ+;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C74606A33B
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C74606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=EHrNApJ+
X-UUID: d5407d16f89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=NWSjRPCOFCCg51beuPZuvr6Z7I8WPUeEZ4Oh77o5Xas=;
	b=EHrNApJ+ktcHjsubNHdY+GREVgKH6OLDXyk7USENF/2llWdn25C6PnYROeUmBTwvPUWPAu9SRWMU726eZAYHOwXDOl0Ji+YB5SqcKo+I78GQhS6v43e4RUM27t1vqBWapwBHuEnJ0KhQc9fuxNfUp683aisRvtoyZNWD1KzuAJ8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ed190de6-8c53-4467-b0ad-8c828ba92dd8,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:669dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5407d16f89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 356706341; Tue, 15 Dec 2026 22:57:22 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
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
Subject: [PATCH v2 15/22] wifi: mt76: mt7925: carry the STA decap offload to later links
Date: Tue, 15 Dec 2026 22:57:04 +0800
Message-ID: <20261215145712.635341-16-emery.hsin@mediatek.com>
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

.sta_set_decap_offload() runs once with only the first link present.
Remember the setting on the sta, so that a link added later inherits
it, and iterate the links of the sta instead of the links of the vif.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 12 ++++++++++--
 drivers/net/wireless/mediatek/mt76/mt792x.h      |  1 +
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 5485777c2199..70440bbf84b1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -1204,6 +1204,10 @@ static int mt7925_mac_link_sta_add(struct mt76_dev *mdev,
 	if (link_sta->sta->tdls)
 		set_bit(MT_WCID_FLAG_TDLS_PEER, &mlink->wcid.flags);
 
+	/* links added later inherit the sta decap offload setting */
+	if (msta->decap_offload)
+		set_bit(MT_WCID_FLAG_HDR_TRANS, &mlink->wcid.flags);
+
 	wcid = &mlink->wcid;
 	ewma_signal_init(&wcid->rssi);
 	rcu_assign_pointer(dev->mt76.wcid[wcid->idx], wcid);
@@ -2170,7 +2174,7 @@ static void mt7925_sta_set_decap_offload(struct ieee80211_hw *hw,
 	struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
 	struct mt792x_vif *mvif = (struct mt792x_vif *)vif->drv_priv;
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
-	unsigned long valid = mvif->valid_links;
+	unsigned long valid;
 	u8 i;
 
 	if (!msta->vif)
@@ -2178,7 +2182,11 @@ static void mt7925_sta_set_decap_offload(struct ieee80211_hw *hw,
 
 	mt792x_mutex_acquire(dev);
 
-	valid = ieee80211_vif_is_mld(vif) ? mvif->valid_links : BIT(0);
+	/* remember the setting, links added later inherit it */
+	msta->decap_offload = enabled;
+
+	/* only the links of the sta carry the flag */
+	valid = ieee80211_vif_is_mld(vif) ? msta->valid_links : BIT(0);
 
 	for_each_set_bit(i, &valid, IEEE80211_MLD_MAX_NUM_LINKS) {
 		struct mt792x_bss_conf *mconf;
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index c19ecfdc0edf..e8523fe59a1d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -187,6 +187,7 @@ struct mt792x_sta {
 	u8 deflink_id;
 	u8 seclink_id;
 	bool deflink_idx_kept;
+	bool decap_offload; /* remembered, applied to links added later */
 
 	/* NAN peer schedule */
 	struct mt792x_sta_nan_sched nan_sched;
-- 
2.45.2

