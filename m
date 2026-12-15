Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346657;
	b=fXsE79RtCqIxFREgK1Ev+kOYvdeSwaYMLrqgWSdCl6AHnfJEsBWtH+4detKa9RY1bzKx
	 jErY95zlZyGcMVcreMIwRcGYxK5y0KooHpaWsri0HUJrJ5KuQ713HYvuqShhooWTKYNW1
	 Dq/ZfRXu0XtJDtBS91/GzdAcxsiUg/a4F/NooGBXqhBNQtsbsEp2R3A8b1i0iuU/t+f0H
	 xNVFSLzisP9h47ua1WgyIXbK7rqwNEK3ttJmD+KGVlhjAy3rIWU49PT1FxJjP9od4GWYE
	 ZWgMPJ0h5Sn0F+NSn8X6aqubu6luUIaMVCiuyrNH6s7nWgKWaeqHau4MEPHgvO6ATeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346657;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=OZDHkiKez9dgldM/kBkBe77U1dDapCkRQ/PxDEmPnyc=;
	b=ewu81Rr5EmbksP09YN66xLtazeeugSnuLfJCBSlPJ/OQoJgz3wE2Z46Jb/vYmuqBGANb
	 u8NxktlnsVB/0JAzdsuFh7oqiu0F6IkXLI6siYlg/tcy8wSf7FCH7qSJs7Tococ74t9YN
	 TlN1G3lnS5+IZL3AwwLsZrds1mfgXjo2yKwqJpoLLtkZo1PStOwiycaLW12y0VPRD2Nsr
	 3vf1g9ixwwtcgpHAF8j7RfxP/Olq1RN3Mq/scanvmlzfjWmYISBbmtV6l5xetzLLvewxq
	 JvQrCmHYR8JrsCNQui1HV0LQhsBDPVrH0ycqj0Q6oMWgia23JkZASDzScFXu2h/5HKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jYahHwgT;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43B8A606A69F
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43B8A606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=jYahHwgT
X-UUID: d59020bef89711f1a7aecdb2598be72c-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=OZDHkiKez9dgldM/kBkBe77U1dDapCkRQ/PxDEmPnyc=;
	b=jYahHwgTjVYqEG67FqboyV3NdIUVQQe5hwl1vy6YPQqT541iW/ryG9DsmWx3tJUd1B5Ub+i03BWrKaV4XOXLyzaONZ2PGYx4YrDt03zYFMrEcdL6ja0UzI3UUFwjKNy/YN5zu0D9DUbbkDQOEdLjpB1UEw/S7ujglNsMBQoakuA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8f19f1e1-5059-4187-9de5-942365a0506b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9aef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d59020bef89711f1a7aecdb2598be72c-20261215
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1797638138; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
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
Subject: [PATCH v2 18/22] wifi: mt76: mt7925: send only the SEC TLV when the first key is set
Date: Tue, 15 Dec 2026 22:57:07 +0800
Message-ID: <20261215145712.635341-19-emery.hsin@mediatek.com>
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

mt7925_set_link_key() re-sends the whole BSS_INFO when the first key of
a link is set, only to update the cipher in the SEC TLV. The firmware
handles each BSS_INFO TLV on its own, so the other TLVs are sent again
for nothing and the firmware re-applies the settings of a BSS that is
already up. Add mt7925_mcu_add_bss_sec(), which sends only the SEC TLV,
and use it there.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7925/main.c  |  6 ++---
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 22 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   |  2 ++
 3 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index 6ca3fc196625..a0ece6e9c350 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -805,14 +805,12 @@ static int mt7925_set_link_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	struct mt792x_sta *msta = sta ? (struct mt792x_sta *)sta->drv_priv :
 				  &mvif->sta;
 	struct ieee80211_bss_conf *link_conf;
-	struct ieee80211_link_sta *link_sta;
 	int idx = key->keyidx, err = 0;
 	struct mt792x_bss_conf *mconf;
 	struct mt76_wcid *wcid;
 	u8 *wcid_keyidx;
 
 	link_conf = mt792x_vif_to_bss_conf(vif, link_id);
-	link_sta = sta ? mt792x_sta_to_link_sta(vif, sta, link_id) : NULL;
 	mconf = mt792x_vif_to_link(mvif, link_id);
 	wcid = &mlink->wcid;
 	wcid_keyidx = &wcid->hw_key_idx;
@@ -843,8 +841,8 @@ static int mt7925_set_link_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 		struct mt792x_phy *phy = mt792x_hw_phy(hw);
 
 		mconf->mt76.cipher = mt7925_mcu_get_cipher(key->cipher);
-		mt7925_mcu_add_bss_info(phy, mconf->mt76.ctx, link_conf,
-					link_sta, true);
+		/* only refresh the SEC (cipher) tag, not the whole BSS_INFO */
+		mt7925_mcu_add_bss_sec(phy, link_conf);
 	}
 
 	if (cmd == SET_KEY)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index 0d8857e2e4a5..78786e21dff7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -3676,6 +3676,28 @@ int mt7925_mcu_add_bss_info(struct mt792x_phy *phy,
 					   mlink->wcid.idx, enable);
 }
 
+/* Update only the SEC (cipher) tag of an active BSS, without re-pushing the
+ * whole BSS_INFO. The firmware processes BSS_INFO TLVs independently, so a
+ * SEC-only update leaves the rest untouched. Used by the set_key path.
+ */
+int mt7925_mcu_add_bss_sec(struct mt792x_phy *phy,
+			   struct ieee80211_bss_conf *link_conf)
+{
+	struct mt792x_bss_conf *mconf = mt792x_link_conf_to_mconf(link_conf);
+	struct mt792x_dev *dev = phy->dev;
+	struct sk_buff *skb;
+
+	skb = __mt7925_mcu_alloc_bss_req(&dev->mt76, &mconf->mt76,
+					 MT7925_BSS_UPDATE_MAX_SIZE);
+	if (IS_ERR(skb))
+		return PTR_ERR(skb);
+
+	mt7925_mcu_bss_sec_tlv(skb, link_conf);
+
+	return mt76_mcu_skb_send_msg(&dev->mt76, skb,
+				     MCU_UNI_CMD(BSS_INFO_UPDATE), true);
+}
+
 int mt7925_mcu_set_dbdc(struct mt76_phy *phy, bool enable)
 {
 	struct mt76_dev *mdev = phy->dev;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index 9d39a02ff093..d6d3cc3b0099 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -788,6 +788,8 @@ int mt7925_mcu_add_bss_info(struct mt792x_phy *phy,
 			    struct ieee80211_bss_conf *link_conf,
 			    struct ieee80211_link_sta *link_sta,
 			    int enable);
+int mt7925_mcu_add_bss_sec(struct mt792x_phy *phy,
+			   struct ieee80211_bss_conf *link_conf);
 int mt7925_mcu_add_bss_info_sta(struct mt792x_phy *phy,
 				struct ieee80211_chanctx_conf *ctx,
 				struct ieee80211_bss_conf *link_conf,
-- 
2.45.2

