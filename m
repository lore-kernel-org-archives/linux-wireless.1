Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346648;
	b=TW/bLHX0hk8XKagnACnEGMh9QYN59a7hTZ8jkUeGWWY7Ccg1IHfdq/RwFxhY25ZayhVR
	 b7dLDx8GHZg2cO4cx+9LgJ0t6amxKY+b6m4H2AwNeLXj1WUXfBzvMYGws39s1vWd/rT3j
	 qfC8tBsVQF8rG0u7QF6rCL9NxoPtpL8w3vAat5DOLem5+dfBGzMFWln40RtT3cJZvATuE
	 VuQqj2wgGQvM2YlbuZZgsjfUp7cX2bLExT2sz7ofeYC4Q7brz5NwPI704YVPmhHdIpqgQ
	 SkOIF634acIy5PYPFsJd/2GsUdUlza0luF894BHuwRJnHS2cz7gskCke2LKT53qaItQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346648;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=C3u2HV9Dci+NkesA4RkUMvGSsUFpGNGvpLavqmt3d/c=;
	b=fFX9I0zprb4BTiXyTsrKuGtOt/E3QxZzXFCai723qi+zKEZJ7G2J5HUSQxmBIVxiqiug
	 giXkDatCPpfbLbGsdb9gFZSHGh/6s8w+O/Kx4bFcuLYfRXrGWpfFf2L4IEk648cl76dkK
	 sxAefQ4wqoP/tot458qh3qK1mNyH5rkDCEHLm/2LtzKdHX4UkJf9uYjpeT6XDMeX28f3H
	 g/Fh9W1G2kWbBY1fA74aEitHavhCogoHRo+0AMDDGXUb9g3rF3SEfNsbFGOyORM55iTas
	 sIDiZzkNdS0avtMvjapGFsuHJRnDY2ZVA7NLdWi8cWtLErZjHRWKilys2zrhtWXMntw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=U6owTgP7;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86D8606A6A1
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86D8606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=U6owTgP7
X-UUID: d4c0893af89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=C3u2HV9Dci+NkesA4RkUMvGSsUFpGNGvpLavqmt3d/c=;
	b=U6owTgP77AUHZNYts7y1PgWk/GtjUYRxp09niPRM55YmH2ogg3HBTdoo7h8xI+PuacXxnpV85oqugqyBfZ+EjkkuTNxyi8K42HuwRd19DSu9s+kFWzUyLg/dPRvl4SBkbsXqwdCLEUkitzhyucgMjTZedq/z7fur6IftTUQfRSU=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:6c102b22-bd6e-4d27-b3b1-9d3d81ee4960,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:76ef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d4c0893af89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1483166757; Tue, 15 Dec 2026 22:57:21 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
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
Subject: [PATCH v2 03/22] wifi: mt76: mt792x: use named constants for the DBDC band
Date: Tue, 15 Dec 2026 22:56:52 +0800
Message-ID: <20261215145712.635341-4-emery.hsin@mediatek.com>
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

Replace the hard-coded 0xfe/0xff DBDC band values with a shared
mt792x_band_idx enum, covering the host band_idx and the mt7925/mt7921
ROC command band fields. No functional change.

This is a preparation patch before the MT7925 MLO hybrid/EMLSR work.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/mcu.c  |  4 ++--
 drivers/net/wireless/mediatek/mt76/mt7925/mac.c  |  4 ++--
 drivers/net/wireless/mediatek/mt76/mt7925/main.c |  4 ++--
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c  | 12 ++++++------
 drivers/net/wireless/mediatek/mt76/mt792x.h      | 12 ++++++++++++
 5 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
index 95685748e832..009f35e6a5f5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/mcu.c
@@ -903,7 +903,7 @@ int mt7921_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_vif *vif,
 			.maxinterval = cpu_to_le32(duration),
 			.bss_idx = vif->bss_conf.mt76.idx,
 			.control_channel = chan->hw_value,
-			.dbdcband = 0xff, /* auto */
+			.dbdcband = MT792x_BAND_AUTO,
 		},
 	};
 
@@ -970,7 +970,7 @@ int mt7921_mcu_abort_roc(struct mt792x_phy *phy, struct mt792x_vif *vif,
 			.len = cpu_to_le16(sizeof(struct roc_abort_tlv)),
 			.tokenid = token_id,
 			.bss_idx = vif->bss_conf.mt76.idx,
-			.dbdcband = 0xff, /* auto*/
+			.dbdcband = MT792x_BAND_AUTO,
 		},
 	};
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
index 2f3f1dcf0093..39128936d2f1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mac.c
@@ -912,8 +912,8 @@ mt7925_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
 	val = FIELD_PREP(MT_TXD1_WLAN_IDX, wcid->idx) |
 	      FIELD_PREP(MT_TXD1_OWN_MAC, omac_idx);
 
-	/* 0xff means BAND_AUTO to the firmware, and TGID cannot encode it */
-	if (band_idx && band_idx != 0xff)
+	/* TGID cannot encode MT792x_BAND_AUTO */
+	if (band_idx && band_idx != MT792x_BAND_AUTO)
 		val |= FIELD_PREP(MT_TXD1_TGID, band_idx);
 
 	txwi[1] = cpu_to_le32(val);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index e8e00793b87c..34a65f741059 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -410,7 +410,7 @@ static int mt7925_mac_link_bss_add(struct mt792x_dev *dev,
 
 	mconf->mt76.omac_idx = ieee80211_vif_is_mld(vif) ?
 			       0 : mconf->mt76.idx;
-	mconf->mt76.band_idx = 0xff;
+	mconf->mt76.band_idx = MT792x_BAND_AUTO;
 
 	mconf->absent = false;
 
@@ -2294,7 +2294,7 @@ mt7925_start_ap(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
 		if (!err)
 			roc_taken = true;
 		else if (!is_mt7927(&dev->mt76))
-			mconf->mt76.band_idx = 0xff;
+			mconf->mt76.band_idx = MT792x_BAND_AUTO;
 	}
 
 	err = mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index f0d2d4ff02ab..007007661296 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1829,10 +1829,10 @@ int mt7925_mcu_set_mlo_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf
 		req.roc[i].center_chan2 = 0;
 		req.roc[i].center_chan2_from_ap = 0;
 
-		/* STR : 0xfe indicates BAND_ALL with enabling DBDC
-		 * EMLSR : 0xff indicates (BAND_AUTO) without DBDC
-		 */
-		req.roc[i].dbdcband = type == MT7925_ROC_REQ_JOIN ? 0xfe : 0xff;
+		/* STR enables DBDC on all bands; otherwise let firmware pick */
+		req.roc[i].dbdcband = type == MT7925_ROC_REQ_JOIN ?
+				      MT792x_BAND_ALL :
+				      MT792x_BAND_AUTO;
 
 		if (chan->hw_value < center_ch)
 			req.roc[i].sco = 1; /* SCA */
@@ -1883,7 +1883,7 @@ int mt7925_mcu_set_roc(struct mt792x_phy *phy, struct mt792x_bss_conf *mconf,
 			.maxinterval = cpu_to_le32(duration),
 			.bss_idx = mconf->mt76.idx,
 			.control_channel = chan->hw_value,
-			.dbdcband = 0xff, /* auto */
+			.dbdcband = MT792x_BAND_AUTO,
 		},
 	};
 	struct cfg80211_chan_def chandef;
@@ -1951,7 +1951,7 @@ int mt7925_mcu_abort_roc(struct mt792x_phy *phy, u8 bss_idx, u8 token_id)
 			.len = cpu_to_le16(sizeof(struct roc_abort_tlv)),
 			.tokenid = token_id,
 			.bss_idx = bss_idx,
-			.dbdcband = 0xff, /* auto*/
+			.dbdcband = MT792x_BAND_AUTO,
 		},
 	};
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 52ace8932e87..6529b77e18b2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -34,6 +34,18 @@
 #define MT792x_FW_CAP_NAN	BIT(5)
 #define MT792x_FW_CAP_CNM	BIT(7)
 
+/* DBDC band index; 0xff lets firmware pick the band */
+enum mt792x_band_idx {
+	MT792x_BAND_0 = 0,
+	MT792x_BAND_1 = 1,
+	MT792x_BAND_2 = 2,
+	MT792x_BAND_3 = 3,
+	MT792x_BAND_LIT = 3,
+	MT792x_BAND_NUM,
+	MT792x_BAND_ALL = 0xfe,
+	MT792x_BAND_AUTO = 0xff,
+};
+
 /* Chip capability bit positions reported by firmware.
  * Use with BIT_ULL(): chip_cap & BIT_ULL(MT792x_CHIP_CAP_x).
  */
-- 
2.45.2

