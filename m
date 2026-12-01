Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091262;
	b=OkrPXkotPl3OCsz/GBVaPa2f+Q4jBZMGRJwxa/BxF1bin/FEnY2Ts7GuTKjf+FefNgKV
	 zNiArCRI8CuFpPS1jf0FbJga6yVe49mhIvnsw6lXxemnDmGBn4/L+iuZ8w4FKU6fXWHdP
	 Necet1FLaVVg8idw+6o7xZKWc49J0fsVEbRfLbd2iA83SO/qrBMYJwqKBxKjbi6AUW5oD
	 4telJplpeBoVQluXPqRDxZ0l4yY4hCpHrdIsBd827wtet1NPsN+Kkg1XAmqooFPcQuSJk
	 +pI5wuBNvCo41PgPBw60/RGzJ6o1POT3qJH7KjLJnYwcmfDNUQNRans5ZJG6svAfeuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091262;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-MTK;
	bh=6nuxbKOLGH+keJsruFzRotBVDfpAD1EonrIT4NBMgSo=;
	b=DEb9MNGuhSHUF/uX4IIV3jqtjWq8E12Gc495Exy+cNr8UTcr8nwQuL1bWThkriudupJX
	 o6Rh7qaaXJjaHGdd4mZdd2IlHo+7VTN3Tum8gD2438RlsV+b3fl1Y5WUFRZ1++jk3c1sc
	 nfQlahxinjOab/G7vPWJdXGN2ViiUkvfvkn2XbgNezu3ZFlBcBMuf34k6qe/UBVvrKsOY
	 pnhL0zBzTBx+BK6RZGzcKouAX6MWQUQTSnc8JX5HQBv33SW31dz9wxnA0UBgFCBsXj/A/
	 CLaFeTno+TUTzpmynfi0sgpOEe63axniwRaXz8IunCHnjGEVGwvdoMxQVYBKNVLso+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Lv2FG7k0;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAA2606A31A
	for <linux-wireless@vger.kernel.org>; Tue,  1 Dec 2026 02:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CAA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Lv2FG7k0
X-UUID: e98c6e2ced2c11f1a7aecdb2598be72c-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=6nuxbKOLGH+keJsruFzRotBVDfpAD1EonrIT4NBMgSo=;
	b=Lv2FG7k0/qUihT6S8e21F71+ol3eyMoJ8YwGeFW4ES+qy7XUX3XSYk7D/BUjjUQVCOG7dtiU8UHMkknrZfpbXDwgAxjpDqi6BZlPCp/u3JUlgIwALgh6da8DDaWqo03eFHNCvNBMAj5EQjS2aZ7dLwGs6xAB/PAlWyZNkZgt3go=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:35f3da76-2727-45fc-82b8-6fe4c3ffd793,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:fcf7491a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e98c6e2ced2c11f1a7aecdb2598be72c-20261201
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1311890842; Tue, 01 Dec 2026 10:14:17 +0800
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:14:16 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 10:14:16 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH] wifi: mt76: mt7925: check the response skb in mt7925_mcu_get_temperature()
Date: Tue, 1 Dec 2026 10:14:15 +0800
Message-ID: <20261201021415.396911-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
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

From: Jared Huang <jared.huang@mediatek.com>

mt76_mcu_send_and_get_msg() can return 0 without setting the response
skb, as the mcu_send_msg path does not take one. A 0 return value thus
does not mean that skb is valid, and mt7925_mcu_get_temperature() would
read skb->len from an uninitialized pointer.

Initialize skb to NULL and return -EINVAL if no response skb is set.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index d89230fc9687..5cf09ceb9188 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1086,14 +1086,16 @@ int mt7925_mcu_get_temperature(struct mt792x_phy *phy)
 		__le32 temperature;
 	} __packed * evt;
 	struct mt792x_dev *dev = phy->dev;
+	struct sk_buff *skb = NULL;
 	int temperature, ret;
-	struct sk_buff *skb;
 
 	ret = mt76_mcu_send_and_get_msg(&dev->mt76,
 					MCU_WM_UNI_CMD_QUERY(THERMAL),
 					&req, sizeof(req), true, &skb);
 	if (ret)
 		return ret;
+	if (!skb)
+		return -EINVAL;
 	if (skb->len < 4 + sizeof(struct tlv) + sizeof(*evt)) {
 		dev_kfree_skb(skb);
 		return -EINVAL;
-- 
2.45.2

