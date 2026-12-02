Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199495;
	b=WOsethFXtFlBr0PC8ZVJEH6Hq79hoDwpiOf8erniSJV31JNX8gituxcZUaIWC44qLil4
	 QsrN+L9R2IMAYzZfXevlhmz/iTUy+SHOjMvYY0fyYCi0MPrJeEK225vcEViqqd1nw70mf
	 FjQb3VyDK1spArnTMkIKuEhp8PCiwWMjilmmn54l8F8fZO2blH6yAC4VHLoCgtOtD3rEv
	 VdlQ3agm5KemNLYDx0jnXt7G6sbQw4iAAWDq3RyRX384udTVI9x7IV+aBHKZ+KjgAJFHD
	 F2L0Bzy3v1lHJcqbY5+VTwOI7vRWXx4EMCUtcGzfSuTv93A71jveaF3nuEqfeq7HJ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199495;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=D/Xe0+mCA9jFe8QM0RFFzS5bAFct5fnZv2NRc3TyvtA=;
	b=PdkUmAnjGjoFKeuenISwnDNHFrJccy7y2NC1NfIXFCZLp/cZTRyjt9KmAVw0tmvzwW8j
	 VX2Q5faMXlbHzSdQ/JvlcfosQPMhqPP3QBsQcBIY1lxc1TCW7mVnE4mUyxZPsrnnhsUkz
	 N/RBY4q5fIt+pDhn0/U1SSvWSOn5WflfyjZ8v1WO7GUrt28tC1h8kNf48u7Yw/H2zcbYn
	 sXg/P3pF1K7KXKXKymtedyKxcxmdo5rrgus6P/kfWG7WeIVfxINjPoqu2NFgJ1AfN69Wj
	 WUsLrDF3DRTYCsuGA1tB+HNybJRqlUTVQA04W81Ep+RTGaf2VKL2QwO1QCXTRCopdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=O+z1m9cC;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22524606A323
	for <linux-wireless@vger.kernel.org>; Wed,  2 Dec 2026 08:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22524606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=O+z1m9cC
X-UUID: e82a510aee2811f1a7aecdb2598be72c-20261202
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=D/Xe0+mCA9jFe8QM0RFFzS5bAFct5fnZv2NRc3TyvtA=;
	b=O+z1m9cCY/EocPNuKuUNrzqZ09lnTzEnwHuOk0ljrfAj6EIGtfeD4EW93WrxYFp5xgQ/OghzjXb/wO+W5jrUPRymJ9mmiKzHuuw3kS+ALB+NRswkm7oldEPFnjfcxopjVN/yTYuMAW9TgfcSAmkLHdnCmLfoMM/RlK+Rsxk2oes=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:a6166347-499e-454c-8af8-42836b5efc1c,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:7a9e5a1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e82a510aee2811f1a7aecdb2598be72c-20261202
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <mtk10484@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1059046742; Wed, 02 Dec 2026 16:18:08 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS09N1.mediatek.inc (172.21.101.35) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 2 Dec 2026 16:18:07 +0800
Received: from mediatek.com (10.233.130.16) by mtkmbs13n1.mediatek.inc
 (172.21.101.73) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 2 Dec 2026 16:18:07 +0800
Received: by mediatek.com (Postfix, from userid 10010484)
	id 57C7B20268; Wed,  2 Dec 2026 16:18:07 +0800 (CST)
From: Anthony Liu <anthony.liu@mediatek.com>
To: <anthony.liu@mediatek.com>
CC: <Emery.Hsin@mediatek.com>, <Jb.Tsai@mediatek.com>,
	<Leon.Yen@mediatek.com>, <Litien.Chang@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <Ryder.Lee@mediatek.com>, <Sean.Wang@mediatek.com>,
	<kun.wu@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<lorenzo@kernel.org>, <nbd@nbd.name>
Subject: [PATCH v1 2/2] wifi: mt76: add boundary check to array accesses
Date: Wed, 2 Dec 2026 16:18:06 +0800
Message-ID: <20261202081806.1297416-2-anthony.liu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261202081806.1297416-1-anthony.liu@mediatek.com>
References: <20261202081806.1297416-1-anthony.liu@mediatek.com>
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

Add array boundary check to functions accessing Tx qeueus, MCU
queues, and ACPI data tables.

Signed-off-by: Anthony Liu <anthony.liu@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt76.h            | 6 ++++++
 drivers/net/wireless/mediatek/mt76/mt792x_acpi_sar.c | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 237057caf35e..f9c38a8c0722 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1397,6 +1397,9 @@ static inline int mt76_init_tx_queue(struct mt76_phy *phy, int qid, int idx,
 {
 	struct mt76_queue *q;
 
+	if (qid < 0 || qid >= ARRAY_SIZE(dev->q_tx))
+		return -EINVAL;
+
 	q = mt76_init_queue(phy->dev, qid, idx, n_desc, ring_base, wed, flags);
 	if (IS_ERR(q))
 		return PTR_ERR(q);
@@ -1411,6 +1414,9 @@ static inline int mt76_init_mcu_queue(struct mt76_dev *dev, int qid, int idx,
 {
 	struct mt76_queue *q;
 
+	if (qid < 0 || qid >= ARRAY_SIZE(dev->q_mcu))
+		return -EINVAL;
+
 	q = mt76_init_queue(dev, qid, idx, n_desc, ring_base, NULL, 0);
 	if (IS_ERR(q))
 		return PTR_ERR(q);
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_acpi_sar.c b/drivers/net/wireless/mediatek/mt76/mt792x_acpi_sar.c
index d8268ec56f98..459d5c86c095 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_acpi_sar.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_acpi_sar.c
@@ -432,6 +432,9 @@ mt792x_acpi_get_mtcl_map_v3(int row, int column, struct mt792x_asar_cl_v3 *cl)
 	u32 config = 0;
 	u8 mode_be = 0;
 
+	if (row < 0 || row >= ARRAY_SIZE(cl->clbe))
+		return 0;
+
 	mode_be = (cl->mode_be > 0x02) ? 0 : cl->mode_be;
 
 	if (cl->version > 2 && cl->clbe[row] & BIT(column))
@@ -446,6 +449,10 @@ mt792x_acpi_get_mtcl_map(int row, int column, struct mt792x_asar_cl *cl)
 	u32 config = 0;
 	u8 mode_6g, mode_5g9;
 
+	if (row < 0 || row >= ARRAY_SIZE(cl->cl6g) ||
+	    row >= ARRAY_SIZE(cl->cl5g9))
+		return 0;
+
 	mode_6g = (cl->mode_6g > 0x02) ? 0 : cl->mode_6g;
 	mode_5g9 = (cl->mode_5g9 > 0x01) ? 0 : cl->mode_5g9;
 
-- 
2.45.2

