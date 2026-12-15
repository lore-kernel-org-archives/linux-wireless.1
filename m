Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346654;
	b=3a8813UPa6mrzSZMy6HfzeZxXOyCPCH0HacrOI6Q2Tyu9oaAVWZKfFHIX1UUx3Hqk5cL
	 p/7gHCAiG5AV21htcX1joVZmyeLDg0qvn13wgALeFiFEob+d9cZuA43iI7GhUsIb4hMHe
	 CPz0Nsm6QXtc/dbxYJ63/CpvwT0Bi1SK25O+N6ZAHd58INqWH9ONtNIm5gRlL4ZxtVj3f
	 o43ckniZdjvBliphwxGZkbrRbfmoOS/RoCzGemOzTVVJCle9wteOtBMoVu2dTEIuMzS1u
	 CrXTi1XgxVLLfVwHcHGg9bE6PP9UMFvgPwYPPFkE7cW2sYSQ/Rq7miM9nDZaTbkHCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346654;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=zRHGnzaftdr1DSXbNHMyWYmHnuKgzBnsvzyqz09rqtA=;
	b=Ue0g7m587oGL1x4iYawg9W8XI6ELcZwaBXo7cqoCZjuAGWaDJgtVtwxcV6Sr+hJXItXe
	 ycp1uWWYwJVPvXhoxn5PjbLkYPJXUKa3pp4S4g472op+VTeVjStNlQMAtoJALoZdjJcjc
	 hBEel0X9Ud4M2wBED5/FJuAYjlT4jzYTSWthyYrRrzFK5qc+pyISmVEtYZIpkSc6XXkhs
	 gocXNoyfaCmtZny8Ty90MdNWkU8EE+8NQmoaHH1SrgpOlF7hUxrkxb7Os+CV1VV6fr4wK
	 UzXnuAnLStH7Ww/7J39KLCTZPAER4pfqHFd+zqvLZ/U25/0NF4va3XxIj2E+I+e9ZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Wcw7TFwh;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0556606A6A7
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0556606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Wcw7TFwh
X-UUID: d5b90b64f89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=zRHGnzaftdr1DSXbNHMyWYmHnuKgzBnsvzyqz09rqtA=;
	b=Wcw7TFwhr5cnuQMC5g/WlYrNMZKuZmrog4i77quVWDuluq3Xpf7dvW0qml6AYY7VOVCQyc0P1ObRT9FvI9PTEuzn9WT7doaCIiPYWVyKOuDYmtZXMKz7JsrljtD2x6BsU2eXk8hscP4hoASnbHSH+SzLvOZd5v4DNi6+AskSWdU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ee8509db-eaf2-4cb5-a557-78ef4ca4f838,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a9ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d5b90b64f89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1456135059; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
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
Subject: [PATCH v2 14/22] wifi: mt76: mt7925: share the primary OMAC across MLO links
Date: Tue, 15 Dec 2026 22:57:03 +0800
Message-ID: <20261215145712.635341-15-emery.hsin@mediatek.com>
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

Previously every MLD link used OMAC 0, which can clash with another
interface. Make each link reuse the primary link OMAC instead; only a
3-link hybrid MLD gives every link its own OMAC so each band's own MAC
is programmed independently.

Fixes: 0cb349d742d1 ("wifi: mt76: mt7925: update mt7925_mac_link_bss_add for MLO")
Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c    | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 3611b7e23db2..5485777c2199 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -390,7 +390,7 @@ static void mt7925_mac_link_bss_unwind(struct mt792x_dev *dev,
 static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 				   struct ieee80211_bss_conf *link_conf,
 				   struct mt792x_link_sta *mlink,
-				   u8 link_idx)
+				   bool share_omac, u8 link_idx)
 {
 	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
 	struct ieee80211_vif *vif = link_conf->vif;
@@ -409,8 +409,11 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 		}
 	}
 
-	mconf->mt76.omac_idx = ieee80211_vif_is_mld(vif) ?
-			       0 : mconf->mt76.idx;
+	/* Links share the primary OMAC except in 3-link hybrid mode. */
+	if (share_omac)
+		mconf->mt76.omac_idx = mvif->bss_conf.mt76.idx;
+	else
+		mconf->mt76.omac_idx = mconf->mt76.idx;
 	mconf->mt76.band_idx = MT792x_BAND_AUTO;
 
 	mconf->absent = false;
@@ -506,7 +509,8 @@ mt7925_add_interface(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 	mvif->deflink_id = IEEE80211_LINK_UNSPECIFIED;
 	mvif->mlo_pm_state = MT792x_MLO_LINK_DISASSOC;
 
-	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink, 0);
+	ret = mt7925_mac_link_bss_add(dev, &vif->bss_conf, &mvif->sta.deflink,
+				      true, 0);
 	if (ret < 0) {
 		struct mt76_wcid *wcid = &mvif->sta.deflink.wcid;
 
@@ -2729,6 +2733,7 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 	unsigned long keep = old_links & ~rem;
 	struct ieee80211_bss_conf *link_conf;
 	unsigned int link_id;
+	bool share_omac;
 	u8 link_idx;
 	int err;
 
@@ -2784,6 +2789,7 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 			used_idx |= BIT(mconf->mt76.link_idx);
 	}
 
+	share_omac = !mt7925_mlo_is_3_links_hybrid(phy, new_links);
 	for_each_set_bit(link_id, &add, IEEE80211_MLD_MAX_NUM_LINKS) {
 		mconf = mconfs[link_id];
 		mlink = mlinks[link_id];
@@ -2795,7 +2801,8 @@ mt7925_change_vif_links(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		link_idx = ffz(used_idx);
 		used_idx |= BIT(link_idx);
 
-		err = mt7925_mac_link_bss_add(dev, link_conf, mlink, link_idx);
+		err = mt7925_mac_link_bss_add(dev, link_conf, mlink,
+					      share_omac, link_idx);
 		if (err < 0)
 			goto free;
 
-- 
2.45.2

