Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.244.123.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346651;
	b=jFRQcNpuQ+zpZgH5zoK8ynSuP9XnQ6F0etf0J1UGm4jhX4WmpNThMR0tCBd6eM9Xf176
	 ALtqvDxwvnq2Iu9eF2L+pDLr8UekpL5PRCxuoJIfNMk07hMBZGiTiZLO8dtlq3MpvZw4c
	 nV+RMwYeBWIX9kZLsSrDRhnO35Jsp7hQng+D8w4zACxoOPqlfoVIk27oF/InySdgGZnHS
	 Je6fY9Gla2w/hi/tSeDCnYPvINy3sOp409/SAE4BlUZzN7uXbRzHNXCtjZEt6boSoht6R
	 tfn0T03E/VeVOuYlwVv3we2EVfWCj4bk+6lVXkeyBM/H1bipfY6i7qGZ7KmHKk0fofA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346651;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-MTK;
	bh=SKE+1wkai4lmfp+qoyOROBRBnhNWk9r5YVSPiuRfelg=;
	b=rlTSia8eO1qclp1LBtL+NPjIN00CP73EKev7wd5iN6bpaWEAIGOZ50cBgk95YU3czXn8
	 JzFw+RyY3ZpLrRLLmSWiRdqdSzAsn1OE1c/0Q6LNs+T5iWCY4JSZOxAHmrJxzzvb6M2KC
	 CXDJDu8/668JsuJ8Ch2yfYYeuw2jlJet6UKusXilZO5pfWSHnN2Jb8yqTP1tjTAm8UF26
	 vqPJRHAkrFiQ9GaJinDhLtNDCVl3iUoPsK0bVAahZg30/Yb3wM1j8uvrTRIcCCCzR3N0I
	 1kbsI5ca1I2sfar6pgvx/8MJHfmikJqLN8hZGMQvYcQKcB6XhJskQsDGXFdrUvO2bBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=WUtIxyo2;
	arc=none smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E611F606A332
	for <linux-wireless@vger.kernel.org>; Tue, 15 Dec 2026 14:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E611F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=WUtIxyo2
X-UUID: d54ff480f89711f1b9cf3d4034dccee2-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=SKE+1wkai4lmfp+qoyOROBRBnhNWk9r5YVSPiuRfelg=;
	b=WUtIxyo2OIPFKow3WG26KNnPc7+STyLQ/PLXYd8z4NkleFLhmwJtPKhb7iz1Oxlyke4wq6A5Fs7PDXUhQBLmB37skH/qLq6/4xeLs7ny4mJWylivk/lvoWN8x6kO9t+i8EeFQYRSN756K7Uw27PCLTp7jNLtuM/taZH3/mYAZ8U=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:50519acf-7ec1-412e-b86e-871cad82b2fa,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:699dd665-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d54ff480f89711f1b9cf3d4034dccee2-20261215
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1139041721; Tue, 15 Dec 2026 22:57:22 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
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
Subject: [PATCH v2 09/22] wifi: mt76: mt7925: parse the FW hybrid-MLO third-link band limit
Date: Tue, 15 Dec 2026 22:56:58 +0800
Message-ID: <20261215145712.635341-10-emery.hsin@mediatek.com>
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

The EML capability TLV also carries a bitmap of the bands the firmware
forbids as the third (virtual) hybrid-MLO link. Store it so the
multi-link setup can keep those bands off the firmware virtual link.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 5 ++++-
 drivers/net/wireless/mediatek/mt76/mt792x.h     | 8 ++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index b6c4a2b5485b..511bd769d5fb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1352,8 +1352,10 @@ mt7925_mcu_parse_phy_cap(struct mt792x_dev *dev, char *data, int len)
 static void
 mt7925_mcu_parse_eml_cap(struct mt792x_dev *dev, char *data, int len)
 {
+	/* The TLV also carries the third-link band limit for hybrid MLO at offset 3. */
 	struct mt7925_mcu_eml_cap {
-		u8 rsv[4];
+		u8 rsv[3];
+		u8 third_link_band_limit;
 		__le16 eml_cap;
 		u8 rsv2[6];
 	} __packed * cap;
@@ -1364,6 +1366,7 @@ mt7925_mcu_parse_eml_cap(struct mt792x_dev *dev, char *data, int len)
 	cap = (struct mt7925_mcu_eml_cap *)data;
 
 	dev->phy.eml_cap = le16_to_cpu(cap->eml_cap);
+	dev->phy.mlo_third_link_band_limit = cap->third_link_band_limit;
 }
 
 static int
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x.h b/drivers/net/wireless/mediatek/mt76/mt792x.h
index 8ba0db6b45de..ca27cd201607 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x.h
+++ b/drivers/net/wireless/mediatek/mt76/mt792x.h
@@ -310,6 +310,12 @@ struct mt792x_vif {
 	struct mt76_wcid nan_dw_wcid;
 };
 
+/* Bands the firmware forbids as the hybrid-MLO 3rd (virtual) link.
+ * 6 GHz is never restricted, so it has no bit here.
+ */
+#define MT792x_THIRD_LINK_LIMIT_2G	BIT(0)
+#define MT792x_THIRD_LINK_LIMIT_5G	BIT(1)
+
 struct mt792x_phy {
 	struct mt76_phy *mt76;
 	struct mt792x_dev *dev;
@@ -341,6 +347,8 @@ struct mt792x_phy {
 	void *clc[MT792x_CLC_MAX_NUM];
 	u64 chip_cap;
 	u16 eml_cap;
+	/* bands not allowed as the 3rd link */
+	u8 mlo_third_link_band_limit;
 
 	struct work_struct roc_work;
 	struct timer_list roc_timer;
-- 
2.45.2

